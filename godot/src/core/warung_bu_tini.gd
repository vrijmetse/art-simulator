class_name ArtWarungBuTini
extends RefCounted

const Progression := preload("res://src/core/progression.gd")
const NeighborSmallTalk := preload("res://src/core/neighbor_small_talk.gd")
const I18n := preload("res://src/core/i18n.gd")

const SCENE := "res://assets/models/room_kampung_house.glb"
const WALK_RECT := Rect2(-2.0, 0.2, 4.0, 1.55)
const PLAYER_SPAWN := Vector3(0.0, 0.0, 1.35)
const EXIT_PORTAL_POS := Vector3(1.55, 0.0, 1.55)
const STREET_PORTAL_POS := Vector3(1.75, 0.0, 0.52)
const BOARD_PORTAL_POS := Vector3(-1.0, 0.0, 0.65)
const EMERGENCY_LOAN_RP := 25000

# Packaged goods Bu Tini keeps on the shelf. They are the same household
# supplies sold by courier in the phone, but here they are handed over
# immediately, for cash or (for the rice pack) on the neighborhood ledger.
const CASH_OFFER_IDS := ["teh_kotak", "air_jahe", "sabun_mandi", "sampo"]
const KASBON_OFFER := {
	"id": "nasi_bungkus",
	"label_id": "Nasi Bungkus Bu Tini",
	"label_en": "Bu Tini's Rice Pack",
	"desc_id": "Nasi hangat dengan lauk rumahan. Ambil sekarang, bayar nanti lewat Buku Kasbon; satu bungkus sehari.",
	"desc_en": "Warm rice with a home-style side. Take it now and pay later through the ledger; one pack per day.",
	"cost_rp": 12000,
	"energy_gain": 20,
	"mood_gain": 8,
}

const WARUNG_NPCS := [
	{
		"id": "ibu_tini",
		"label_id": "Ibu Tini",
		"label_en": "Ibu Tini",
		"model_path": "res://assets/models/char_rina.glb",
		"pos": Vector3(-1.0, 0.0, -0.78),
		"rot_y": 0.0,
		"anim": "Idle",
		"warung": true,
	},
]

const AMBIENT_LINES := [
	{"tag": "morning", "key": "warung_morning", "id": "Pagi, Mbak! Rak warung baru ditata. Mau bawa apa pulang?", "en": "Morning! The shelves are freshly stocked. What are you taking home?"},
	{"tag": "day", "key": "warung_day", "id": "Siang begini, teh kotak dingin paling dicari.", "en": "On a warm afternoon, boxed tea goes fastest."},
	{"tag": "evening", "key": "warung_evening", "id": "Sore sudah; lampu warung siap. Mau bungkus nasi?", "en": "It's evening and the shop lights are on. Want a rice pack?"},
	{"tag": "rain", "key": "warung_rain", "id": "Hujan begini, jahe hangat laris. Jangan lupa berteduh dulu.", "en": "In rain like this, warm ginger sells fast. Come in and stay dry first."},
	{"tag": "any", "key": "warung_any_direct", "id": "Barang harian bisa dibeli langsung di sini, tidak perlu menunggu kurir.", "en": "Household goods are available right here; no courier wait."},
	{"tag": "any", "key": "warung_any_kasbon", "id": "Kalau uang lagi mepet, nasi bungkus bisa kasbon. Satu bungkus sehari.", "en": "If money is tight, you can take one rice pack on credit each day."},
	{"tag": "any", "key": "warung_any_book", "id": "Buku kasbon aku catat rapi. Bayar saat sudah ada rezeki.", "en": "I keep the credit book tidy. Pay when you have the money."},
	{"tag": "any", "key": "warung_any_open", "id": "Bu Tini buka dari pagi sampai malam. Mampir kalau butuh apa-apa.", "en": "Bu Tini's is open morning to night. Stop by if you need anything."},
]

const SEASONAL_AMBIENT := [
	{"tag": "ramadhan", "key": "warung_ramadhan", "id": "Jelang buka, kurma dan teh kotak sudah kusiapkan di depan.", "en": "Before iftar, dates and boxed tea are ready at the front."},
	{"tag": "lebaran", "key": "warung_lebaran", "id": "Warung buka lagi setelah Lebaran. Kue kering masih ada di toples.", "en": "The shop is open after Lebaran. There are still cookies in the jar."},
]

static func get_warung_npcs() -> Array:
	var out: Array = []
	for raw in WARUNG_NPCS:
		out.append((raw as Dictionary).duplicate(true))
	return out

static func get_warung_cfg() -> Dictionary:
	return {"walk_rect": WALK_RECT, "player_spawn": PLAYER_SPAWN, "street_scene": SCENE}

static func get_offer(item_id: String) -> Dictionary:
	if item_id == String(KASBON_OFFER["id"]):
		return (KASBON_OFFER as Dictionary).duplicate(true)
	if not (item_id in CASH_OFFER_IDS):
		return {}
	var raw: Variant = Progression.SUPPLY_SHOP_ITEMS.get(item_id, {})
	if typeof(raw) != TYPE_DICTIONARY:
		return {}
	var src: Dictionary = raw
	return {
		"id": item_id,
		"label_id": String(src.get("label_id", item_id)),
		"label_en": String(src.get("label_en", item_id)),
		"desc_id": String(src.get("desc_id", "")),
		"desc_en": String(src.get("desc_en", "")),
		"cost_rp": maxi(0, int(src.get("cost_rp", 0))),
		"energy_gain": maxi(0, int(src.get("energy_gain", 0))),
		"mood_gain": maxi(0, int(src.get("mood_gain", 0))),
	}

static func get_cash_offers() -> Array:
	var out: Array = []
	for raw_id in CASH_OFFER_IDS:
		var offer := get_offer(String(raw_id))
		if not offer.is_empty():
			out.append(offer)
	return out

static func _apply_effects(save: Dictionary, energy_gain: int, mood_gain: int) -> Dictionary:
	var nxt := save.duplicate(true)
	var max_e := Progression.get_max_energy(nxt)
	var energy_before := clampi(int(nxt.get("energy", max_e)), 0, max_e)
	var mood_before := clampi(int(nxt.get("mood", 65)), 0, 100)
	nxt["energy"] = clampi(energy_before + maxi(0, energy_gain), 0, max_e)
	nxt["mood"] = clampi(mood_before + maxi(0, mood_gain), 0, 100)
	return {
		"save": nxt,
		"energy_before": energy_before,
		"energy_after": int(nxt["energy"]),
		"mood_before": mood_before,
		"mood_after": int(nxt["mood"]),
	}

static func buy_cash(save: Dictionary, item_id: String) -> Dictionary:
	if not (item_id in CASH_OFFER_IDS):
		return {"ok": false, "reason": "unknown_item", "save": save}
	var offer := get_offer(item_id)
	if offer.is_empty():
		return {"ok": false, "reason": "unknown_item", "save": save}
	var cost := maxi(0, int(offer.get("cost_rp", 0)))
	var balance := maxi(0, int(save.get("balance_rp", 0)))
	if balance < cost:
		return {"ok": false, "reason": "insufficient_funds", "save": save}
	var nxt := save.duplicate(true)
	nxt["balance_rp"] = balance - cost
	var applied := _apply_effects(nxt, int(offer.get("energy_gain", 0)), int(offer.get("mood_gain", 0)))
	return {
		"ok": true,
		"save": applied["save"],
		"item": offer,
		"item_id": item_id,
		"cost_rp": cost,
		"energy_before": applied["energy_before"],
		"energy_after": applied["energy_after"],
		"mood_before": applied["mood_before"],
		"mood_after": applied["mood_after"],
	}

static func is_kasbon_claimed(save: Dictionary, day: int) -> bool:
	if day <= 0:
		return false
	return _safe_int(save.get("warung_kasbon_day", 0)) >= day

static func get_kasbon_status(save: Dictionary, day: int) -> Dictionary:
	var clean_day := maxi(0, day)
	var claimed := is_kasbon_claimed(save, clean_day) if clean_day > 0 else false
	var unpaid := Progression.get_unpaid_kasbon_total(save)
	var price := maxi(0, int(KASBON_OFFER.get("cost_rp", 0)))
	var cap_blocked := unpaid + price > Progression.MAX_KASBON_DEBT_RP
	return {
		"claimed": claimed,
		"cap_blocked": cap_blocked,
		"unpaid_rp": unpaid,
		"price_rp": price,
		"cap_rp": Progression.MAX_KASBON_DEBT_RP,
	}

static func take_kasbon(save: Dictionary, day: int) -> Dictionary:
	if day <= 0:
		return {"ok": false, "reason": "no_day", "save": save}
	var clean_day := maxi(1, day)
	if is_kasbon_claimed(save, clean_day):
		return {"ok": false, "reason": "already_claimed", "save": save}
	var price := maxi(0, int(KASBON_OFFER.get("cost_rp", 0)))
	var unpaid := Progression.get_unpaid_kasbon_total(save)
	if unpaid + price > Progression.MAX_KASBON_DEBT_RP:
		return {"ok": false, "reason": "debt_cap_exceeded", "save": save}
	var nxt := save.duplicate(true)
	var book: Array = nxt.get("debt_book", []).duplicate(true)
	var did := "wk_%d_%d" % [clean_day, book.size() + 1]
	book.append({
		"id": did,
		"who": "Warung Bu Tini",
		"amount_rp": price,
		"day": clean_day,
		"paid": false,
	})
	nxt["debt_book"] = book
	nxt["warung_kasbon_day"] = clean_day
	var applied := _apply_effects(nxt, int(KASBON_OFFER.get("energy_gain", 0)), int(KASBON_OFFER.get("mood_gain", 0)))
	nxt = applied["save"]
	return {
		"ok": true,
		"save": nxt,
		"event_id": String(KASBON_OFFER["id"]),
		"debt_id": did,
		"debt_added_rp": price,
		"unpaid_after_rp": unpaid + price,
		"energy_before": applied["energy_before"],
		"energy_after": applied["energy_after"],
		"mood_before": applied["mood_before"],
		"mood_after": applied["mood_after"],
	}

static func get_unpaid_debts(save: Dictionary) -> Array:
	var out: Array = []
	for raw in save.get("debt_book", []):
		if typeof(raw) == TYPE_DICTIONARY and not bool((raw as Dictionary).get("paid", false)):
			out.append((raw as Dictionary).duplicate(true))
	return out

static func ambient_line(day: int, minutes: int, weather: String = "cerah", season: String = "biasa", debt_rp: int = 0, seed: int = 0, avoid_key: String = "") -> Dictionary:
	var phase := NeighborSmallTalk.phase_for_minutes(minutes)
	if phase == "night":
		phase = "evening"
	var active_tags: Array = [phase, "any"]
	if weather == "hujan":
		active_tags.append("rain")
	var candidates: Array = []
	for raw_line in AMBIENT_LINES:
		var line: Dictionary = raw_line
		if active_tags.has(String(line.get("tag", "any"))):
			candidates.append(line)
	if season == "ramadhan" or season == "lebaran":
		for raw_season_line in SEASONAL_AMBIENT:
			var season_line: Dictionary = raw_season_line
			if String(season_line.get("tag", "")) == season:
				candidates.append(season_line)
	if debt_rp > 0:
		candidates.append({
			"tag": "any",
			"key": "warung_debt",
			"id": "Kasbonmu masih %s. Santai, bayar waktu sudah ada." % I18n.format_balance(debt_rp, "id"),
			"en": "You still owe %s. Take your time and pay when you can." % I18n.format_balance(debt_rp, "id"),
		})
	if candidates.is_empty():
		return {}
	if candidates.size() > 1 and avoid_key != "":
		var filtered: Array = []
		for raw_candidate in candidates:
			var candidate_line: Dictionary = raw_candidate
			if String(candidate_line.get("key", "")) != avoid_key:
				filtered.append(raw_candidate)
		if not filtered.is_empty():
			candidates = filtered
	return candidates[posmod(seed, candidates.size())]

static func _safe_int(raw: Variant) -> int:
	if typeof(raw) == TYPE_INT or typeof(raw) == TYPE_FLOAT:
		return maxi(0, int(raw))
	return 0
