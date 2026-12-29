extends SceneTree

const LiveOpsClient := preload("res://src/core/live_ops_client.gd")

var _failed := 0
var _passed := 0

func _check(ok: bool, label: String) -> void:
	if ok:
		_passed += 1
	else:
		_failed += 1
		push_error("LIVE OPS CLIENT FAIL: " + label)

func _initialize() -> void:
	var url := ""
	for arg in OS.get_cmdline_user_args():
		if arg.begins_with("--url="):
			url = arg.substr("--url=".length())
	if url.is_empty():
		push_error("LIVE OPS CLIENT FAIL: --url= is required")
		quit(2)
		return

	var client := LiveOpsClient.new()
	root.add_child(client)
	await process_frame
	client.configure(url)
	_check(client.base_url == url, "client stores the configured server address")
	var config_res: Dictionary = await client.fetch_config()
	_check(
		bool(config_res.get("ok", false)) and client.remote_config_loaded
		and client.leaderboard_max_entries() == 50 and not client.service_in_maintenance(),
		"client consumes bounded public remote config"
	)

	var suffix := "%d-%d" % [OS.get_process_id(), Time.get_ticks_msec()]
	var email := "qa-client-%s@example.test" % suffix
	var password := "sari-cloud-qa-123"
	var registration: Dictionary = await client.register(email, "QA Cloud", password)
	_check(bool(registration.get("ok", false)), "registration succeeds through the Godot HTTP client")
	_check(client.is_authenticated() and client.token != "", "client has a persisted bearer session")
	_check(not client.queue_analytics_event("qa_blocked_before_consent"), "analytics queue rejects events before consent")

	var payload := JSON.stringify({
		"player_name": "QA Cloud",
		"xp": 321,
		"completed_shifts": 4,
		"active_tier_id": "perumahan_36",
		"balance_rp": 123456,
	})
	var uploaded: Dictionary = await client.upload_save(payload, 0, "2026-12-28T08:00:00Z")
	_check(bool(uploaded.get("ok", false)) and int((uploaded.get("data", {}) as Dictionary).get("revision", 0)) == 1, "client uploads a cloud save at revision 1")
	var stale: Dictionary = await client.upload_save(payload, 0)
	_check(not bool(stale.get("ok", true)) and int(stale.get("status", 0)) == 409 and String(stale.get("error", "")) == "conflict", "stale upload is rejected with a conflict")
	var fetched: Dictionary = await client.fetch_save()
	var fed: Dictionary = fetched.get("data", {})
	_check(bool(fed.get("exists", false)) and String(fed.get("payload", "")) == payload and int(fed.get("revision", 0)) == 1, "client fetches its own cloud save")

	var leaderboard: Dictionary = await client.fetch_leaderboard()
	var entries: Array = (leaderboard.get("data", {}) as Dictionary).get("entries", [])
	var found_name := false
	for entry in entries:
		if String(entry.get("display_name", "")) == "QA Cloud" and int(entry.get("xp", 0)) == 321:
			found_name = true
	_check(found_name, "public leaderboard exposes the uploaded progress")
	_check(client.last_leaderboard.size() == entries.size() and entries.size() >= 1, "client retains the fetched online leaderboard for UI")

	var consent: Dictionary = await client.set_analytics_consent(true)
	_check(bool(consent.get("ok", false)) and bool(client.user.get("analytics_consent", false)), "client saves analytics consent")
	_check(client.queue_analytics_event("qa_consent_revoked"), "analytics queue accepts events after consent")
	var consent_off: Dictionary = await client.set_analytics_consent(false)
	_check(
		bool(consent_off.get("ok", false)) and client.analytics_queue_size() == 0
		and not client.queue_analytics_event("qa_blocked"),
		"revoking consent clears queued events and closes the queue"
	)
	var consent_on: Dictionary = await client.set_analytics_consent(true)
	_check(bool(consent_on.get("ok", false)), "analytics consent can be re-enabled")
	_check(client.queue_analytics_event("qa_shift_completed", {"payout_rp": 12345}) and client.queue_analytics_event("qa_practice_completed", {"skill": "cooking"}), "gameplay analytics events enter the consent-gated queue")
	_check(client.analytics_queue_size() == 2 and not client.analytics_flush_due(), "queued events wait for the batch threshold")
	var reloaded := LiveOpsClient.new()
	root.add_child(reloaded)
	await process_frame
	_check(reloaded.is_authenticated() and reloaded.analytics_queue_size() == 2, "session and pending analytics survive a client restart")
	var analytics: Dictionary = await reloaded.flush_analytics()
	_check(
		bool(analytics.get("ok", false)) and int((analytics.get("data", {}) as Dictionary).get("accepted", 0)) == 2
		and reloaded.analytics_queue_size() == 0 and client.analytics_queue_size() == 2,
		"flush sends the persisted queue once and leaves the stale in-memory copy untouched"
	)
	client.clear_analytics_queue()
	root.remove_child(reloaded)
	reloaded.queue_free()

	var purchase: Dictionary = await client.verify_purchase("sandbox", "art_ad_free", "sandbox-purchase-0000000000000099")
	_check(bool(purchase.get("ok", false)) and "ad_free" in (purchase.get("data", {}) as Dictionary).get("entitlements", []), "sandbox purchase grants the ad-free entitlement")
	var entitlements: Dictionary = await client.fetch_entitlements()
	_check(bool(entitlements.get("ok", false)) and "ad_free" in (entitlements.get("data", {}) as Dictionary).get("entitlements", []), "client fetches verified entitlements")
	var exported: Dictionary = await client.export_account()
	_check(bool(exported.get("ok", false)) and int((exported.get("data", {}) as Dictionary).get("analytics_event_count", 0)) >= 2, "account export includes privacy data")

	var logged_out: Dictionary = await client.logout()
	_check(bool(logged_out.get("ok", false)) and not client.is_authenticated(), "logout clears the local session")
	var logged_in: Dictionary = await client.login(email, password)
	_check(bool(logged_in.get("ok", false)) and client.is_authenticated(), "login restores the session")
	var deleted: Dictionary = await client.delete_account(password)
	_check(bool(deleted.get("ok", false)) and not client.is_authenticated(), "account deletion succeeds and clears the token")
	var after_delete: Dictionary = await client.login(email, password)
	_check(not bool(after_delete.get("ok", true)), "deleted account can no longer sign in")

	print("LIVE_OPS_CLIENT_SMOKE PASS: %d passed, %d failed" % [_passed, _failed])
	quit(0 if _failed == 0 else 1)
