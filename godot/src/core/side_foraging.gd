class_name ArtSideForaging
extends RefCounted

const SPOTS := {
	"rongsok": {
		"id": "rongsok",
		"label_id": "Pilah Rongsok Kardus & Botol",
		"label_en": "Sort Recyclables (Cardboard & Bottles)",
		"desc_id": "Kumpulkan kardus dan botol plastik di pojok gang untuk disetor ke tukang loak Madura.",
		"desc_en": "Gather scrap cardboard and bottles at the alley corner to sell to the junk dealer.",
		"energy_cost": 4,
		"time_mins": 10,
		"reward_rp": 12000,
		"reward_xp": 8,
		"mood_delta": 0,
		"energy_delta": 0,
	},
	"herbal": {
		"id": "herbal",
		"label_id": "Petik Tanaman Herbal & Pandan",
		"label_en": "Pick Fresh Herbs & Pandan Leaves",
		"desc_id": "Petik daun pandan dan jeruk purut dari pot teras kos untuk diseduh jadi teh herbal hangat.",
		"desc_en": "Pick fragrant pandan and kaffir lime leaves from porch pots to brew comforting herbal tea.",
		"energy_cost": 3,
		"time_mins": 5,
		"reward_rp": 0,
		"reward_xp": 6,
		"mood_delta": 14,
		"energy_delta": 10,
	},
}

static func can_gather(save: Dictionary, spot_id: String) -> Dictionary:
	if not SPOTS.has(spot_id):
		return {"ok": false, "reason": "invalid_spot"}
	var spot: Dictionary = SPOTS[spot_id]
	var cost: int = int(spot.get("energy_cost", 4))
	var cur_nrg: int = int(save.get("energy", 0))
	if cur_nrg < cost:
		return {"ok": false, "reason": "kurang_energi", "energy_needed": cost}
	var cur_day: int = int(save.get("day", 1))
	var gathered_map: Dictionary = save.get("daily_gathered_spots", {})
	if int(gathered_map.get(spot_id, 0)) == cur_day:
		return {"ok": false, "reason": "sudah_ambil", "day": cur_day}
	return {"ok": true, "spot": spot}

static func perform_gather(save: Dictionary, spot_id: String, locale: String = "id") -> Dictionary:
	var chk := can_gather(save, spot_id)
	if not bool(chk.get("ok", false)):
		return {"ok": false, "reason": chk.get("reason", "unknown"), "save": save}
	var spot: Dictionary = chk["spot"]
	var next := save.duplicate(true)
	var cur_day: int = int(save.get("day", 1))
	var gathered_map: Dictionary = next.get("daily_gathered_spots", {}).duplicate()
	gathered_map[spot_id] = cur_day
	next["daily_gathered_spots"] = gathered_map

	var cost: int = int(spot.get("energy_cost", 0))
	next["energy"] = clampi(int(next.get("energy", 0)) - cost, 0, 100)

	var cur_mins: int = int(next.get("game_minutes", 480)) + int(spot.get("time_mins", 10))
	next["game_minutes"] = cur_mins % 1440

	var rew_rp: int = int(spot.get("reward_rp", 0))
	if rew_rp > 0:
		next["balance_rp"] = int(next.get("balance_rp", 0)) + rew_rp

	var rew_xp: int = int(spot.get("reward_xp", 0))
	if rew_xp > 0:
		next["xp"] = int(next.get("xp", 0)) + rew_xp

	var m_delta: int = int(spot.get("mood_delta", 0))
	if m_delta != 0:
		next["mood"] = clampi(int(next.get("mood", 65)) + m_delta, 0, 100)

	var n_boost: int = int(spot.get("energy_delta", 0))
	if n_boost > 0:
		next["energy"] = clampi(int(next.get("energy", 0)) + n_boost, 0, 100)

	var is_en := (locale == "en")
	var title := String(spot["label_en"] if is_en else spot["label_id"])
	var log_desc := String(spot["desc_en"] if is_en else spot["desc_id"])

	return {
		"ok": true,
		"save": next,
		"title": title,
		"desc": log_desc,
		"delta_rp": rew_rp,
		"delta_xp": rew_xp,
		"mood_delta": m_delta,
		"energy_delta": n_boost,
	}
