class_name ArtSeasonalEvents
extends RefCounted

const LifeRhythm := preload("res://src/core/life_rhythm.gd")
const I18n := preload("res://src/core/i18n.gd")

# Hall-hosted community moments that sit on top of the normal board and fund.
# They use the shared season calendar, never transfer money into Kas Warga,
# and are limited to one claim per day.
const EVENTS := {
	"iftar": {
		"id": "iftar",
		"season": "ramadhan",
		"kicker_id": "AGENDA RAMADHAN",
		"kicker_en": "RAMADHAN CALENDAR",
		"title_id": "Buka Puasa Bersama",
		"title_en": "Community Iftar",
		"body_id": "Balai Warga menggelar buka bersama. Patungan Rp 5.000 untuk lauk dan takjil, lalu makan dan ngobrol dengan tetangga.",
		"body_en": "The hall is hosting a shared iftar. Chip in Rp 5.000 for the meal and takjil, then eat and catch up with neighbors.",
		"cost_rp": 5000,
		"xp": 10,
		"mood": 6,
	},
	"lebaran_open_house": {
		"id": "lebaran_open_house",
		"season": "lebaran",
		"kicker_id": "AGENDA LEBARAN",
		"kicker_en": "LEBARAN CALENDAR",
		"title_id": "Silaturahmi Lebaran",
		"title_en": "Lebaran Open House",
		"body_id": "Pintu Balai Warga terbuka untuk silaturahmi Lebaran. Mampir, sapa tetangga, dan cicipi kue di meja warga.",
		"body_en": "The community hall opens its doors for Lebaran visits. Drop by, greet your neighbors and try the cakes on the shared table.",
		"cost_rp": 0,
		"xp": 12,
		"mood": 10,
	},
}

const RAMADHAN_DAYS := [10, 11, 12, 13, 14, 15]
const LEBARAN_DAYS := [16]

static func get_event(day: int) -> Dictionary:
	if day <= 0:
		return {}
	match LifeRhythm.get_season(day):
		"ramadhan":
			if day in RAMADHAN_DAYS:
				return (EVENTS["iftar"] as Dictionary).duplicate(true)
		"lebaran":
			if day in LEBARAN_DAYS:
				return (EVENTS["lebaran_open_house"] as Dictionary).duplicate(true)
	return {}

static func get_event_by_id(event_id: String) -> Dictionary:
	if not EVENTS.has(event_id):
		return {}
	return (EVENTS[event_id] as Dictionary).duplicate(true)

static func is_claimed(save: Dictionary, day: int) -> bool:
	if day <= 0:
		return false
	return _safe_day(save.get("seasonal_event_day", 0)) >= day

static func claim(save: Dictionary, day: int) -> Dictionary:
	if day <= 0:
		return {"ok": false, "reason": "no_event", "save": save}
	var event := get_event(day)
	if event.is_empty():
		return {"ok": false, "reason": "no_event", "save": save}
	if is_claimed(save, day):
		return {"ok": false, "reason": "already_claimed", "save": save}
	var cost := maxi(0, int(event.get("cost_rp", 0)))
	var balance := maxi(0, int(save.get("balance_rp", 0)))
	if balance < cost:
		return {"ok": false, "reason": "insufficient_funds", "save": save}
	var nxt := save.duplicate(true)
	var mood_before := clampi(int(nxt.get("mood", 65)), 0, 100)
	nxt["balance_rp"] = balance - cost
	var mood_after := clampi(mood_before + int(event.get("mood", 0)), 0, 100)
	var xp_gain := maxi(0, int(event.get("xp", 0)))
	nxt["mood"] = mood_after
	nxt["xp"] = int(nxt.get("xp", 0)) + xp_gain
	nxt["seasonal_event_day"] = day
	return {
		"ok": true,
		"save": nxt,
		"event": event,
		"event_id": String(event.get("id", "")),
		"cost_rp": cost,
		"xp_gain": xp_gain,
		"mood_before": mood_before,
		"mood_after": mood_after,
	}

static func _safe_day(raw: Variant) -> int:
	if typeof(raw) == TYPE_INT or typeof(raw) == TYPE_FLOAT:
		return maxi(0, int(raw))
	return 0

static func cost_text(cost_rp: int) -> String:
	return I18n.format_balance(maxi(0, cost_rp), "id")
