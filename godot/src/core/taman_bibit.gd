class_name ArtTamanBibit
extends RefCounted

const SCENE := "res://assets/models/kampung_street.glb"
const WALK_RECT := Rect2(-5.2, 0.95, 10.4, 0.85)
const PLAYER_SPAWN := Vector3(0.0, 0.0, 1.45)
const EXIT_PORTAL_POS := Vector3(-4.65, 0.0, 1.55)
const BOARD_PORTAL_POS := Vector3(0.0, 0.0, 1.05)
const BED_Z := 0.4

const BEDS := [
	{
		"index": 0,
		"crop_id": "kangkung",
		"label_id": "Kangkung",
		"label_en": "Water Spinach",
		"seed_cost_rp": 1000,
		"water_need": 2,
		"harvest_rp": 5000,
		"xp": 8,
		"mood_gain": 3,
		"color": "#4C8B4A",
		"bed_x": -2.7,
	},
	{
		"index": 1,
		"crop_id": "cabai",
		"label_id": "Cabai",
		"label_en": "Chili Peppers",
		"seed_cost_rp": 1500,
		"water_need": 3,
		"harvest_rp": 8000,
		"xp": 12,
		"mood_gain": 4,
		"color": "#C84B3C",
		"bed_x": -0.9,
	},
	{
		"index": 2,
		"crop_id": "tomat",
		"label_id": "Tomat",
		"label_en": "Tomatoes",
		"seed_cost_rp": 1500,
		"water_need": 3,
		"harvest_rp": 7500,
		"xp": 11,
		"mood_gain": 4,
		"color": "#D95C3A",
		"bed_x": 0.9,
	},
	{
		"index": 3,
		"crop_id": "jahe",
		"label_id": "Jahe",
		"label_en": "Ginger",
		"seed_cost_rp": 2000,
		"water_need": 3,
		"harvest_rp": 9000,
		"xp": 12,
		"mood_gain": 4,
		"color": "#D9B05A",
		"bed_x": 2.7,
	},
]

static func empty_plot() -> Dictionary:
	return {"crop_id": "", "water": 0, "watered_day": 0}

static func get_bed(index: int) -> Dictionary:
	if index < 0 or index >= BEDS.size():
		return {}
	return BEDS[index]

static func get_garden_cfg() -> Dictionary:
	return {"walk_rect": WALK_RECT, "player_spawn": PLAYER_SPAWN, "street_scene": SCENE}

static func get_plots(save: Dictionary) -> Array:
	var out: Array = []
	var raw_plots: Variant = save.get("garden_plots", [])
	for i in range(BEDS.size()):
		var bed: Dictionary = BEDS[i]
		var clean := empty_plot()
		if raw_plots is Array and i < (raw_plots as Array).size() and typeof((raw_plots as Array)[i]) == TYPE_DICTIONARY:
			var raw_plot: Dictionary = (raw_plots as Array)[i]
			if String(raw_plot.get("crop_id", "")) == String(bed["crop_id"]):
				clean["crop_id"] = String(bed["crop_id"])
				clean["water"] = clampi(int(raw_plot.get("water", 0)), 0, int(bed["water_need"]))
				clean["watered_day"] = maxi(0, int(raw_plot.get("watered_day", 0)))
		out.append(clean)
	return out

static func plot_state(save: Dictionary, index: int, day: int) -> Dictionary:
	if index < 0 or index >= BEDS.size():
		return {}
	var bed: Dictionary = BEDS[index]
	var plots := get_plots(save)
	var plot: Dictionary = plots[index]
	var planted := String(plot.get("crop_id", "")) == String(bed["crop_id"])
	var water := int(plot.get("water", 0)) if planted else 0
	var need := int(bed["water_need"])
	var watered_day := int(plot.get("watered_day", 0)) if planted else 0
	var action := "plant"
	if planted and water >= need:
		action = "harvest"
	elif planted and watered_day >= maxi(1, day):
		action = "already_watered"
	elif planted:
		action = "water"
	return {
		"index": index,
		"crop_id": String(plot.get("crop_id", "")),
		"planted": planted,
		"water": water,
		"water_need": need,
		"watered_day": watered_day,
		"watered_today": planted and watered_day >= maxi(1, day),
		"ready": planted and water >= need,
		"action": action,
		"bed": bed,
	}

static func tend(save: Dictionary, index: int, day: int) -> Dictionary:
	if index < 0 or index >= BEDS.size():
		return {"ok": false, "reason": "invalid_plot", "save": save}
	var bed: Dictionary = BEDS[index]
	var plots := get_plots(save)
	var plot: Dictionary = plots[index]
	var clean_day := maxi(1, day)
	var nxt := save.duplicate(true)
	if String(plot.get("crop_id", "")) == "":
		var seed_cost := int(bed["seed_cost_rp"])
		var balance := int(nxt.get("balance_rp", 0))
		if balance < seed_cost:
			return {"ok": false, "reason": "insufficient_funds", "save": save}
		nxt["balance_rp"] = balance - seed_cost
		plot["crop_id"] = String(bed["crop_id"])
		plot["water"] = 0
		plot["watered_day"] = clean_day
		plots[index] = plot
		nxt["garden_plots"] = plots
		return {
			"ok": true,
			"action": "planted",
			"save": nxt,
			"index": index,
			"crop_id": String(bed["crop_id"]),
			"cost_rp": seed_cost,
			"water": 0,
			"water_need": int(bed["water_need"]),
			"ready": false,
		}
	var water := int(plot.get("water", 0))
	var water_need := int(bed["water_need"])
	if water >= water_need:
		var reward := int(bed["harvest_rp"])
		var xp_gain := int(bed["xp"])
		var mood_before := int(nxt.get("mood", 65))
		plot["crop_id"] = ""
		plot["water"] = 0
		plot["watered_day"] = 0
		plots[index] = plot
		nxt["garden_plots"] = plots
		nxt["balance_rp"] = int(nxt.get("balance_rp", 0)) + reward
		nxt["xp"] = int(nxt.get("xp", 0)) + xp_gain
		nxt["mood"] = clampi(mood_before + int(bed["mood_gain"]), 0, 100)
		return {
			"ok": true,
			"action": "harvested",
			"save": nxt,
			"index": index,
			"crop_id": String(bed["crop_id"]),
			"reward_rp": reward,
			"xp_gain": xp_gain,
			"mood_before": mood_before,
			"mood_after": int(nxt["mood"]),
			"water": 0,
			"water_need": water_need,
			"ready": false,
		}
	if int(plot.get("watered_day", 0)) >= clean_day:
		return {"ok": false, "reason": "already_watered", "save": save}
	water += 1
	plot["water"] = water
	plot["watered_day"] = clean_day
	plots[index] = plot
	nxt["garden_plots"] = plots
	return {
		"ok": true,
		"action": "watered",
		"save": nxt,
		"index": index,
		"crop_id": String(bed["crop_id"]),
		"water": water,
		"water_need": water_need,
		"ready": water >= water_need,
	}
