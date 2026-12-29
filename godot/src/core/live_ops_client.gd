class_name ArtLiveOpsClient
extends Node

# Original client for the ART reference live-ops service. It never blocks game
# startup: every operation is an opt-in async call from UI code. Tokens are
# stored in user://live_ops.cfg for convenience on a trusted device.

const DEFAULT_BASE_URL := "http://127.0.0.1:8787"
const CONFIG_PATH := "user://live_ops.cfg"
const REQUEST_TIMEOUT_S := 14.0
const ANALYTICS_QUEUE_LIMIT := 60
const ANALYTICS_MAX_BATCH := 60
const ANALYTICS_FLUSH_THRESHOLD := 8
const DEFAULT_REMOTE_CONFIG := {
	"schema": 1,
	"min_supported_version": "0.1.0",
	"maintenance": false,
	"ads": {
		"rewarded_energy_daily": 1,
		"rewarded_shift_bonus_daily": 1,
		"interstitial_cooldown_s": 180,
		"ad_free_daily_bonus_rp": 5000,
	},
	"leaderboard": {"max_entries": 50},
	"promo_banner": "",
}

var base_url := DEFAULT_BASE_URL
var token := ""
var user: Dictionary = {}
var installation_id := ""
var analytics_consent := false
var last_revision := 0
var analytics_queue: Array = []
var remote_config: Dictionary = {}
var remote_config_loaded := false
var last_leaderboard: Array = []
var _http: HTTPRequest
var _busy := false

func _ready() -> void:
	remote_config = _default_remote_config()
	_http = HTTPRequest.new()
	_http.name = "LiveOpsHttp"
	_http.timeout = REQUEST_TIMEOUT_S
	add_child(_http)
	var env_url := OS.get_environment("ART_LIVEOPS_URL").strip_edges()
	if not env_url.is_empty():
		base_url = env_url
	_load_local()

func _default_remote_config() -> Dictionary:
	return DEFAULT_REMOTE_CONFIG.duplicate(true)

func _sanitize_remote_config(raw: Variant) -> Dictionary:
	var cfg := _default_remote_config()
	if not (raw is Dictionary):
		return cfg
	var src: Dictionary = raw
	cfg["schema"] = clampi(int(src.get("schema", 1)), 1, 1000)
	cfg["min_supported_version"] = String(src.get("min_supported_version", "0.1.0")).left(24)
	cfg["maintenance"] = bool(src.get("maintenance", false))
	cfg["promo_banner"] = String(src.get("promo_banner", "")).left(160)
	var lb: Variant = src.get("leaderboard", {})
	if lb is Dictionary:
		var lb_cfg: Dictionary = lb
		(cfg["leaderboard"] as Dictionary)["max_entries"] = clampi(int(lb_cfg.get("max_entries", 50)), 1, 100)
	var ads: Variant = src.get("ads", {})
	if ads is Dictionary:
		var ads_cfg: Dictionary = ads
		var dst_ads: Dictionary = cfg["ads"]
		dst_ads["rewarded_energy_daily"] = clampi(int(ads_cfg.get("rewarded_energy_daily", 1)), 0, 10)
		dst_ads["rewarded_shift_bonus_daily"] = clampi(int(ads_cfg.get("rewarded_shift_bonus_daily", 1)), 0, 10)
		dst_ads["interstitial_cooldown_s"] = clampi(int(ads_cfg.get("interstitial_cooldown_s", 180)), 0, 3600)
		dst_ads["ad_free_daily_bonus_rp"] = clampi(int(ads_cfg.get("ad_free_daily_bonus_rp", 5000)), 0, 1000000)
	return cfg

func _load_local() -> void:
	var cfg := ConfigFile.new()
	var err := cfg.load(CONFIG_PATH)
	if err == OK:
		base_url = String(cfg.get_value("server", "base_url", base_url))
		token = String(cfg.get_value("session", "token", token))
		var saved_user: Variant = cfg.get_value("session", "user", user)
		if saved_user is Dictionary:
			user = saved_user
		analytics_consent = bool(cfg.get_value("privacy", "anonymous_consent", analytics_consent))
		installation_id = String(cfg.get_value("device", "installation_id", installation_id))
		last_revision = int(cfg.get_value("server", "last_revision", last_revision))
		var saved_config: Variant = cfg.get_value("server", "remote_config", {})
		if saved_config is Dictionary and not (saved_config as Dictionary).is_empty():
			remote_config = _sanitize_remote_config(saved_config)
			remote_config_loaded = bool(cfg.get_value("server", "remote_config_loaded", true))
		var saved_queue: Variant = cfg.get_value("analytics", "queue", [])
		if saved_queue is Array:
			for raw_event in saved_queue:
				if raw_event is Dictionary and not String((raw_event as Dictionary).get("name", "")).is_empty():
					analytics_queue.append((raw_event as Dictionary).duplicate(true))
			if analytics_queue.size() > ANALYTICS_QUEUE_LIMIT:
				analytics_queue = analytics_queue.slice(analytics_queue.size() - ANALYTICS_QUEUE_LIMIT)
	if base_url.strip_edges().is_empty():
		base_url = DEFAULT_BASE_URL
	base_url = _normalize_url(base_url)
	if installation_id.is_empty():
		var crypto := Crypto.new()
		installation_id = crypto.generate_random_bytes(16).hex_encode()
	_save_local()

func _save_local() -> void:
	var cfg := ConfigFile.new()
	cfg.set_value("server", "base_url", base_url)
	cfg.set_value("server", "last_revision", last_revision)
	cfg.set_value("server", "remote_config", remote_config)
	cfg.set_value("server", "remote_config_loaded", remote_config_loaded)
	cfg.set_value("session", "token", token)
	cfg.set_value("session", "user", user)
	cfg.set_value("privacy", "anonymous_consent", analytics_consent)
	cfg.set_value("device", "installation_id", installation_id)
	cfg.set_value("analytics", "queue", analytics_queue)
	cfg.save(CONFIG_PATH)

func _normalize_url(url: String) -> String:
	var clean := url.strip_edges()
	while clean.ends_with("/"):
		clean = clean.left(clean.length() - 1)
	if not clean.begins_with("http://") and not clean.begins_with("https://"):
		clean = "http://" + clean
	return clean

func is_authenticated() -> bool:
	return not token.is_empty() and not user.is_empty()

func configure(url: String) -> void:
	base_url = _normalize_url(url)
	_save_local()

func _accept_auth(data: Dictionary) -> void:
	# Events queued before an account switch must never be attributed to the new user.
	analytics_queue = []
	last_leaderboard = []
	token = String(data.get("token", token))
	user = data.get("user", user) as Dictionary
	_save_local()

func _clear_auth() -> void:
	token = ""
	user = {}
	analytics_queue = []
	last_leaderboard = []
	_save_local()

func _request(method: String, path: String, body: Variant = null, require_auth: bool = true) -> Dictionary:
	if _http == null:
		return _error("client_not_ready")
	if _busy:
		return _error("busy")
	if require_auth and token.is_empty():
		return _error("not_signed_in")
	if not (base_url.begins_with("http://") or base_url.begins_with("https://")):
		return _error("invalid_server_url")
	var headers := PackedStringArray(["Accept: application/json", "Content-Type: application/json"])
	if not token.is_empty():
		headers.append("Authorization: Bearer " + token)
	var payload := ""
	if body != null:
		payload = JSON.stringify(body)
	var http_method := HTTPClient.METHOD_GET
	match method:
		"POST":
			http_method = HTTPClient.METHOD_POST
		"PUT":
			http_method = HTTPClient.METHOD_PUT
		"DELETE":
			http_method = HTTPClient.METHOD_DELETE
		_:
			http_method = HTTPClient.METHOD_GET
	_busy = true
	var err := _http.request(base_url + path, headers, http_method, payload)
	if err != OK:
		_busy = false
		return _error("network")
	var res: Array = await _http.request_completed
	_busy = false
	var result := int(res[0])
	var code := int(res[1])
	var raw: PackedByteArray = res[3]
	var parsed: Variant = JSON.parse_string(raw.get_string_from_utf8())
	var data: Dictionary = parsed if parsed is Dictionary else {"ok": false, "error": "invalid_response"}
	if result != HTTPRequest.RESULT_SUCCESS:
		if code == 401 and not token.is_empty():
			_clear_auth()
		return {
			"ok": false,
			"status": code,
			"error": "network",
			"message": String(data.get("message", "Network request failed.")),
			"data": data,
		}
	var ok := code >= 200 and code < 300 and bool(data.get("ok", true))
	if code == 401 and not token.is_empty():
		_clear_auth()
	return {
		"ok": ok,
		"status": code,
		"error": String(data.get("error", "" if ok else "http_error")),
		"message": String(data.get("message", "")),
		"data": data,
	}

func _error(code: String) -> Dictionary:
	return {"ok": false, "status": 0, "error": code, "message": code, "data": {}}

func register(email: String, display_name: String, password: String) -> Dictionary:
	var res := await _request("POST", "/v1/auth/register", {
		"email": email,
		"display_name": display_name,
		"password": password,
	}, false)
	if bool(res.get("ok", false)):
		_accept_auth(res.get("data", {}))
	return res

func login(email: String, password: String) -> Dictionary:
	var res := await _request("POST", "/v1/auth/login", {"email": email, "password": password}, false)
	if bool(res.get("ok", false)):
		_accept_auth(res.get("data", {}))
	return res

func logout() -> Dictionary:
	var res := await _request("POST", "/v1/auth/logout", {}, not token.is_empty())
	_clear_auth()
	return res

func refresh_me() -> Dictionary:
	var res := await _request("GET", "/v1/me")
	if bool(res.get("ok", false)):
		user = (res.get("data", {}) as Dictionary).get("user", {}) as Dictionary
		_save_local()
	return res

func set_analytics_consent(enabled: bool) -> Dictionary:
	var res := await _request("POST", "/v1/consent", {"analytics": enabled})
	if bool(res.get("ok", false)):
		if is_authenticated():
			user["analytics_consent"] = enabled
		else:
			analytics_consent = enabled
		if not enabled:
			analytics_queue = []
		_save_local()
	return res

func fetch_save() -> Dictionary:
	var res := await _request("GET", "/v1/cloud-save")
	if bool(res.get("ok", false)):
		var data: Dictionary = res.get("data", {})
		last_revision = int(data.get("revision", 0)) if bool(data.get("exists", false)) else 0
	return res

func upload_save(payload: String, base_revision: int = -1, client_updated_at: String = "") -> Dictionary:
	var rev := base_revision if base_revision >= 0 else last_revision
	var res := await _request("POST", "/v1/cloud-save", {
		"payload": payload,
		"base_revision": rev,
		"client_updated_at": client_updated_at,
	})
	if bool(res.get("ok", false)):
		last_revision = int((res.get("data", {}) as Dictionary).get("revision", last_revision))
	return res

func leaderboard_max_entries() -> int:
	var lb: Variant = remote_config.get("leaderboard", {})
	if lb is Dictionary:
		return clampi(int((lb as Dictionary).get("max_entries", 50)), 1, 100)
	return 50

func promo_banner() -> String:
	return String(remote_config.get("promo_banner", "")).left(160)

func service_in_maintenance() -> bool:
	return bool(remote_config.get("maintenance", false))

func fetch_leaderboard(limit: int = -1) -> Dictionary:
	var request_limit := limit if limit > 0 else leaderboard_max_entries()
	request_limit = clampi(request_limit, 1, 100)
	var res := await _request("GET", "/v1/leaderboard?limit=%d" % request_limit, null, false)
	if bool(res.get("ok", false)):
		var entries: Variant = (res.get("data", {}) as Dictionary).get("entries", [])
		last_leaderboard = entries if entries is Array else []
	return res

func fetch_config() -> Dictionary:
	var res := await _request("GET", "/v1/config", null, false)
	if bool(res.get("ok", false)):
		remote_config = _sanitize_remote_config((res.get("data", {}) as Dictionary).get("config", {}))
		remote_config_loaded = true
		_save_local()
	return res

func fetch_entitlements() -> Dictionary:
	return await _request("GET", "/v1/entitlements")

func verify_purchase(platform: String, product_id: String, purchase_token: String) -> Dictionary:
	return await _request("POST", "/v1/purchase/verify", {
		"platform": platform,
		"product_id": product_id,
		"purchase_token": purchase_token,
	})

func export_account() -> Dictionary:
	return await _request("GET", "/v1/me/export")

func delete_account(password: String) -> Dictionary:
	var res := await _request("DELETE", "/v1/account", {
		"password": password,
		"installation_id": installation_id,
	})
	if bool(res.get("ok", false)):
		_clear_auth()
	return res

func send_analytics(events: Array) -> Dictionary:
	return await _request("POST", "/v1/analytics/batch", {
		"installation_id": installation_id,
		"consent": analytics_enabled(),
		"events": events,
	}, false)

func analytics_enabled() -> bool:
	if not is_authenticated():
		return analytics_consent
	return bool(user.get("analytics_consent", false))

func queue_analytics_event(event_name: String, properties: Dictionary = {}) -> bool:
	if not analytics_enabled():
		return false
	var clean_name := event_name.strip_edges().left(64)
	if clean_name.is_empty():
		return false
	if analytics_queue.size() >= ANALYTICS_QUEUE_LIMIT:
		analytics_queue.pop_front()
	analytics_queue.append({
		"name": clean_name,
		"properties": properties.duplicate(true),
		"client_ts": Time.get_datetime_string_from_system(true) + "Z",
	})
	_save_local()
	return true

func analytics_queue_size() -> int:
	return analytics_queue.size()

func analytics_flush_due() -> bool:
	return analytics_queue_size() >= ANALYTICS_FLUSH_THRESHOLD

func clear_analytics_queue() -> void:
	analytics_queue = []
	_save_local()

func flush_analytics() -> Dictionary:
	if not analytics_enabled():
		return _error("consent_required")
	if analytics_queue.is_empty():
		return {"ok": true, "status": 200, "error": "", "message": "", "data": {"ok": true, "accepted": 0}}
	var batch: Array = analytics_queue.slice(0, mini(analytics_queue.size(), ANALYTICS_MAX_BATCH))
	var res := await send_analytics(batch)
	if not bool(res.get("ok", false)):
		return res
	var accepted := int((res.get("data", {}) as Dictionary).get("accepted", 0))
	var prune_count := mini(maxi(0, accepted), batch.size())
	if prune_count > 0 and analytics_queue.size() >= prune_count:
		# Only remove the exact events that were accepted, never another session's events.
		var prefix_matches := true
		for i in range(prune_count):
			if JSON.stringify(analytics_queue[i]) != JSON.stringify(batch[i]):
				prefix_matches = false
				break
		if prefix_matches:
			analytics_queue = analytics_queue.slice(prune_count)
			_save_local()
	return res
