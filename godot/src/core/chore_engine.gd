class_name ArtChoreEngine
extends RefCounted

const CHORES := {
	"sweep_floor": {
		"id": "sweep_floor",
		"skill": "sweeping",
		"base_duration": 4.0,
		"energy": 12,
		"base_pay": 8000,
		"xp": 12,
		"label_id": "Menyapu Lantai",
		"label_en": "Sweep Floor",
	},
	"make_bed": {
		"id": "make_bed",
		"skill": "tidiness",
		"base_duration": 3.5,
		"energy": 10,
		"base_pay": 7000,
		"xp": 10,
		"label_id": "Rapikan Tempat Tidur",
		"label_en": "Make the Bed",
	},
	"wash_dishes": {
		"id": "wash_dishes",
		"skill": "cooking",
		"base_duration": 4.5,
		"energy": 14,
		"base_pay": 10000,
		"xp": 15,
		"label_id": "Cuci Piring",
		"label_en": "Wash Dishes",
	},
	"cook_rice": {
		"id": "cook_rice",
		"skill": "cooking",
		"base_duration": 5.0,
		"energy": 15,
		"base_pay": 12000,
		"xp": 18,
		"label_id": "Masak Nasi & Lauk",
		"label_en": "Cook Rice & Meal",
	},
	"iron_laundry": {
		"id": "iron_laundry",
		"skill": "laundry",
		"base_duration": 5.5,
		"energy": 16,
		"base_pay": 13000,
		"xp": 20,
		"label_id": "Setrika & Lipat Baju",
		"label_en": "Iron & Fold Clothes",
	},
	"water_plants": {
		"id": "water_plants",
		"skill": "tidiness",
		"base_duration": 3.0,
		"energy": 8,
		"base_pay": 6000,
		"xp": 9,
		"label_id": "Siram Tanaman",
		"label_en": "Water Plants",
	},
}

const TIER_CHORE_SETS := {
	"kamar_kos": ["make_bed", "sweep_floor", "water_plants"],
	"kampung": ["make_bed", "sweep_floor", "wash_dishes", "water_plants"],
	"perumahan_36": ["make_bed", "sweep_floor", "wash_dishes", "cook_rice", "water_plants"],
	"perumahan_45": ["make_bed", "sweep_floor", "wash_dishes", "cook_rice", "iron_laundry"],
	"cluster_elite": ["make_bed", "sweep_floor", "wash_dishes", "cook_rice", "iron_laundry", "water_plants"],
}

const CHORE_TOOLS := {
	"sweep_floor": "broom",
	"make_bed": "duster",
	"wash_dishes": "sponge",
	"cook_rice": "spatula",
	"iron_laundry": "iron",
	"water_plants": "watering_can",
}

const CHORE_MINI_LOOPS := {
	"sweep_floor": "rhythm",
	"wash_dishes": "scrub",
	"cook_rice": "scrub",
	"iron_laundry": "align",
	"make_bed": "align",
	"water_plants": "align",
}

static func get_mini_loop_type(chore_id: String) -> String:
	return String(CHORE_MINI_LOOPS.get(chore_id, "rhythm"))

static func evaluate_mini_loop_hit(chore_id: String, state: Dictionary, input_val: float) -> Dictionary:
	var loop_type := get_mini_loop_type(chore_id)
	var perfect := false
	var bonus_rp := 0
	var boost_sec := 0.85
	var label_id := ""
	var label_en := ""
	var foley := ""

	match loop_type:
		"rhythm":
			perfect = input_val >= 0.38 and input_val <= 0.62
			boost_sec = 1.35 if perfect else 0.70
			bonus_rp = 800 if perfect else 0
			label_id = "Pas! +Sapu Bersih" if perfect else "Sapu"
			label_en = "Sweet! +Clean Sweep" if perfect else "Sweep"
			foley = "sweep"
		"scrub":
			perfect = input_val >= 0.30 and input_val <= 0.75
			boost_sec = 1.25 if perfect else 0.75
			bonus_rp = 750 if perfect else 0
			label_id = "Busa Kinclong!" if chore_id == "wash_dishes" else "Api Pas!"
			label_en = "Sparkling Clean!" if chore_id == "wash_dishes" else "Perfect Heat!"
			foley = "dish" if chore_id == "wash_dishes" else "sizzle"
		"align":
			perfect = input_val >= 0.35 and input_val <= 0.80
			boost_sec = 1.20 if perfect else 0.70
			bonus_rp = 700 if perfect else 0
			label_id = "Rapi Sekali!" if chore_id == "iron_laundry" else ("Kasur Empuk!" if chore_id == "make_bed" else "Segar!")
			label_en = "Crisp & Neat!" if chore_id == "iron_laundry" else ("Neat & Fluffy!" if chore_id == "make_bed" else "Fresh!")
			foley = "cloth"
		_:
			boost_sec = 0.85

	return {
		"loop_type": loop_type,
		"perfect": perfect,
		"boost_seconds": boost_sec,
		"bonus_rp": mini(bonus_rp, 1500),
		"label_id": label_id,
		"label_en": label_en,
		"foley": foley,
	}

const TAP_BOOST_SECONDS := 0.65
const MAX_TAP_BOOSTS_PER_CHORE := 3
const TAP_BOOST_BONUS_RP := 1500

static func evaluate_tap_boost(chore_id: String, progress_ratio: float) -> Dictionary:
	var has_sweet := chore_id in ["cook_rice", "wash_dishes"]
	var in_sweet := has_sweet and progress_ratio >= 0.45 and progress_ratio <= 0.75
	return {
		"has_sweet_spot": has_sweet,
		"perfect": in_sweet,
		"mult": 1.8 if in_sweet else 1.0,
		"bonus_rp": 2500 if in_sweet else 0,
	}

static func create_shift(tier_id: String, profile: Dictionary, max_energy: int, initial_energy: int = -1) -> Dictionary:
	var clamped_max := maxi(10, max_energy)
	var start_e := clamped_max if initial_energy < 0 else clampi(initial_energy, 0, clamped_max)
	var raw_ids: Array = TIER_CHORE_SETS.get(tier_id, TIER_CHORE_SETS["kamar_kos"])
	var assigned: Array = raw_ids.duplicate()
	return {
		"tier_id": tier_id,
		"profile_id": String(profile.get("id", "ibu_kos_melati")),
		"assigned_ids": assigned,
		"completed_ids": [],
		"energy": start_e,
		"max_energy": clamped_max,
		"earned_rp": 0,
		"xp_earned": 0,
		"skill_xp_earned": {},
		"settled": false,
	}

static func effective_duration(chore_id: String, skill_level: int, mood: int = 60) -> float:
	if not CHORES.has(chore_id):
		return 4.0
	var lvl := maxi(1, skill_level)
	var base_dur := float(CHORES[chore_id]["base_duration"])
	var skill_mult := maxf(0.55, 1.0 - float(lvl - 1) * 0.10)
	var mood_mult := 1.0
	if mood >= 80:
		mood_mult = 0.85
	elif mood <= 25:
		mood_mult = 1.15
	return base_dur * skill_mult * mood_mult

static func complete_chore(shift: Dictionary, chore_id: String, pay_multiplier: float, skill_level: int) -> Dictionary:
	if not CHORES.has(chore_id):
		return {"ok": false, "reason": "unknown_chore", "shift": shift}
	var assigned: Array = shift.get("assigned_ids", [])
	if not (chore_id in assigned):
		return {"ok": false, "reason": "not_assigned", "shift": shift}
	var completed: Array = shift.get("completed_ids", [])
	if chore_id in completed:
		return {"ok": false, "reason": "already_done", "shift": shift}

	var chore: Dictionary = CHORES[chore_id]
	var e_cost := int(chore["energy"])
	var cur_energy := int(shift.get("energy", 0))
	if cur_energy < e_cost:
		return {"ok": false, "reason": "low_energy", "shift": shift}

	var lvl := maxi(1, skill_level)
	var mult := maxf(0.1, pay_multiplier)
	var pay_rp := int(round(float(chore["base_pay"]) * mult * (1.0 + float(lvl - 1) * 0.08)))
	var xp_gain := int(chore["xp"])
	var skill_key := String(chore["skill"])

	var nxt := shift.duplicate(true)
	var nxt_done: Array = nxt.get("completed_ids", [])
	nxt_done.append(chore_id)
	nxt["completed_ids"] = nxt_done
	nxt["energy"] = cur_energy - e_cost
	nxt["earned_rp"] = int(nxt.get("earned_rp", 0)) + pay_rp
	nxt["xp_earned"] = int(nxt.get("xp_earned", 0)) + xp_gain

	var sk: Dictionary = nxt.get("skill_xp_earned", {})
	sk[skill_key] = int(sk.get(skill_key, 0)) + xp_gain
	nxt["skill_xp_earned"] = sk

	return {
		"ok": true,
		"reason": "",
		"payout_rp": pay_rp,
		"xp_gain": xp_gain,
		"shift": nxt,
	}

static func is_shift_complete(shift: Dictionary) -> bool:
	var assigned: Array = shift.get("assigned_ids", [])
	var completed: Array = shift.get("completed_ids", [])
	if assigned.is_empty():
		return false
	for cid in assigned:
		if not (cid in completed):
			return false
	return true

static func compute_room_cleanliness(shift: Dictionary, active_chore_id: String = "", active_ratio: float = 0.0) -> int:
	var assigned: Array = shift.get("assigned_ids", [])
	if assigned.is_empty():
		return 0
	var completed: Array = shift.get("completed_ids", [])
	var total := float(assigned.size())
	var units := float(completed.size())
	if active_chore_id != "" and (active_chore_id in assigned) and not (active_chore_id in completed):
		units += clampf(active_ratio, 0.0, 1.0)
	return clampi(int(round((units / total) * 100.0)), 0, 100)

static func rest_recover(shift: Dictionary, gain: int) -> Dictionary:
	var nxt := shift.duplicate(true)
	var max_e := maxi(10, int(nxt.get("max_energy", 100)))
	nxt["energy"] = clampi(int(nxt.get("energy", 0)) + maxi(0, gain), 0, max_e)
	return nxt

static func get_checklist_items(shift: Dictionary, locale: String = "id") -> Array:
	var assigned: Array = shift.get("assigned_ids", [])
	var completed: Array = shift.get("completed_ids", [])
	var out: Array = []
	for raw_cid in assigned:
		var cid := String(raw_cid)
		if not CHORES.has(cid):
			continue
		var cfg: Dictionary = CHORES[cid]
		var lbl := String(cfg["label_en"] if locale == "en" else cfg["label_id"])
		out.append({"id": cid, "label": lbl, "done": cid in completed})
	return out
