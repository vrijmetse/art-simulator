class_name ArtPosyandu
extends RefCounted

# Posyandu Melati is ART's ninth walkable area: the neighbourhood health post
# where toddlers are weighed each month. Its daily activity asks the player to
# compare each child's weight this month with last month and record the trend.
# The data is illustrative, original and deterministic so the game stays
# offline and testable; it is not medical advice.

const SCENE := "res://assets/models/room_kampung_house.glb"
const WALK_RECT := Rect2(-4.6, 0.95, 9.2, 0.9)
const PLAYER_SPAWN := Vector3(0.0, 0.0, 1.5)
const EXIT_PORTAL_POS := Vector3(-4.25, 0.0, 1.55)
const BOARD_PORTAL_POS := Vector3(0.0, 0.0, 1.05)
const STREET_PORTAL_POS := Vector3(-0.4, 0.0, 0.52)

const TRENDS := ["up", "same", "down"]
const CHILDREN_PER_DAY := 3
const RECORDS_PER_VISIT := 3
const MAX_RECORDS := 99999

const XP_ALL_CORRECT := 4
const MOOD_ALL_CORRECT := 3
const XP_TWO_CORRECT := 2
const MOOD_TWO_CORRECT := 2
const XP_PARTICIPATION := 1
const MOOD_PARTICIPATION := 1

# Ten rotating days, three children per day, each record kept as integer grams
# so the comparison is exact. trend is derived in records_for_day().
const DAILY_RECORDS := [
	[
		{"child_id": "posy_rafi", "name": "Rafi", "age_months": 14, "weight_prev_g": 9100, "weight_now_g": 9420},
		{"child_id": "posy_salsa", "name": "Salsa", "age_months": 8, "weight_prev_g": 7350, "weight_now_g": 7350},
		{"child_id": "posy_arya", "name": "Arya", "age_months": 20, "weight_prev_g": 10800, "weight_now_g": 10550},
	],
	[
		{"child_id": "posy_nabila", "name": "Nabila", "age_months": 10, "weight_prev_g": 8100, "weight_now_g": 8360},
		{"child_id": "posy_dimas", "name": "Dimas", "age_months": 16, "weight_prev_g": 9800, "weight_now_g": 9650},
		{"child_id": "posy_kirana", "name": "Kirana", "age_months": 12, "weight_prev_g": 8700, "weight_now_g": 8920},
	],
	[
		{"child_id": "posy_bayu", "name": "Bayu", "age_months": 22, "weight_prev_g": 11200, "weight_now_g": 11200},
		{"child_id": "posy_laras", "name": "Laras", "age_months": 9, "weight_prev_g": 7800, "weight_now_g": 8050},
		{"child_id": "posy_farhan", "name": "Farhan", "age_months": 18, "weight_prev_g": 10200, "weight_now_g": 10050},
	],
	[
		{"child_id": "posy_anisa", "name": "Anisa", "age_months": 13, "weight_prev_g": 9100, "weight_now_g": 9340},
		{"child_id": "posy_raka", "name": "Raka", "age_months": 24, "weight_prev_g": 12100, "weight_now_g": 11900},
		{"child_id": "posy_mutiara", "name": "Mutiara", "age_months": 7, "weight_prev_g": 7100, "weight_now_g": 7280},
	],
	[
		{"child_id": "posy_zaki", "name": "Zaki", "age_months": 15, "weight_prev_g": 9550, "weight_now_g": 9550},
		{"child_id": "posy_puput", "name": "Puput", "age_months": 11, "weight_prev_g": 8400, "weight_now_g": 8620},
		{"child_id": "posy_ilham", "name": "Ilham", "age_months": 19, "weight_prev_g": 10600, "weight_now_g": 10400},
	],
	[
		{"child_id": "posy_citra", "name": "Citra", "age_months": 8, "weight_prev_g": 7600, "weight_now_g": 7920},
		{"child_id": "posy_yoga", "name": "Yoga", "age_months": 21, "weight_prev_g": 11300, "weight_now_g": 11300},
		{"child_id": "posy_wulan", "name": "Wulan", "age_months": 17, "weight_prev_g": 9900, "weight_now_g": 10080},
	],
	[
		{"child_id": "posy_rizky", "name": "Rizky", "age_months": 12, "weight_prev_g": 8800, "weight_now_g": 8550},
		{"child_id": "posy_sinta", "name": "Sinta", "age_months": 14, "weight_prev_g": 9200, "weight_now_g": 9460},
		{"child_id": "posy_aldo", "name": "Aldo", "age_months": 9, "weight_prev_g": 8000, "weight_now_g": 8000},
	],
	[
		{"child_id": "posy_maya", "name": "Maya", "age_months": 20, "weight_prev_g": 10900, "weight_now_g": 11200},
		{"child_id": "posy_fikri", "name": "Fikri", "age_months": 16, "weight_prev_g": 10000, "weight_now_g": 9800},
		{"child_id": "posy_naura", "name": "Naura", "age_months": 10, "weight_prev_g": 8300, "weight_now_g": 8520},
	],
	[
		{"child_id": "posy_galih", "name": "Galih", "age_months": 24, "weight_prev_g": 12200, "weight_now_g": 12200},
		{"child_id": "posy_tiara", "name": "Tiara", "age_months": 11, "weight_prev_g": 8600, "weight_now_g": 8820},
		{"child_id": "posy_reza", "name": "Reza", "age_months": 18, "weight_prev_g": 10500, "weight_now_g": 10300},
	],
	[
		{"child_id": "posy_alya", "name": "Alya", "age_months": 7, "weight_prev_g": 7200, "weight_now_g": 7460},
		{"child_id": "posy_bintang", "name": "Bintang", "age_months": 15, "weight_prev_g": 9700, "weight_now_g": 9500},
		{"child_id": "posy_dinda", "name": "Dinda", "age_months": 13, "weight_prev_g": 9000, "weight_now_g": 9250},
	],
]

const TIPS := [
	{
		"id": "Bawa buku KIA dan catat berat badan setiap bulan agar perubahan tumbuh kembang mudah dilihat.",
		"en": "Bring the child health book and record weight each month so growth changes are easy to see.",
	},
	{
		"id": "Timbang pada waktu yang kira-kira sama agar hasil bulan ini dan bulan lalu bisa dibandingkan.",
		"en": "Weigh at roughly the same time so this month's result and last month's can be compared.",
	},
	{
		"id": "Pengukuran yang tenang lebih akurat: tunggu anak siap, catat angkanya, lalu peluk dan beri pujian.",
		"en": "A calm measurement is more accurate: wait until the child is ready, note the number, then hug and praise them.",
	},
	{
		"id": "Naik, tetap atau turun adalah catatan untuk dibicarakan dengan kader; catatan rutin membantu melihat pola lebih awal.",
		"en": "Up, same or down is a note to discuss with the health volunteer; regular records help patterns show early.",
	},
	{
		"id": "Cuci tangan sebelum dan sesudah menimbang, lalu rapikan mainan agar anak berikutnya merasa aman.",
		"en": "Wash hands before and after weighing, then tidy the toys so the next child feels safe.",
	},
]

static func get_posyandu_cfg() -> Dictionary:
	return {"walk_rect": WALK_RECT, "player_spawn": PLAYER_SPAWN, "street_scene": SCENE}

static func tip_for_day(day: int) -> Dictionary:
	return TIPS[posmod(maxi(1, day) - 1, TIPS.size())]

static func _trend_for(previous_g: int, now_g: int) -> String:
	if now_g > previous_g:
		return "up"
	if now_g < previous_g:
		return "down"
	return "same"

static func records_for_day(day: int) -> Array:
	var raw: Array = DAILY_RECORDS[posmod(maxi(1, day) - 1, DAILY_RECORDS.size())]
	var out: Array = []
	for source in raw:
		var rec: Dictionary = (source as Dictionary).duplicate(true)
		rec["trend"] = _trend_for(int(rec.get("weight_prev_g", 0)), int(rec.get("weight_now_g", 0)))
		out.append(rec)
	return out

static func record_count() -> int:
	var total := 0
	for day_records in DAILY_RECORDS:
		total += (day_records as Array).size()
	return total

static func trend_label(trend_key: String, locale: String) -> String:
	var en := locale == "en"
	match trend_key:
		"up":
			return "Up" if en else "Naik"
		"same":
			return "Same" if en else "Tetap"
		"down":
			return "Down" if en else "Turun"
		_:
			return "Choose" if en else "Pilih"

static func recorded_today(save: Dictionary, day: int) -> bool:
	return int(save.get("posyandu_day", 0)) >= maxi(1, day)

static func get_growth_summary(save: Dictionary) -> Dictionary:
	return {
		"records_total": clampi(int(save.get("posyandu_records", 0)), 0, MAX_RECORDS),
		"last_day": maxi(0, int(save.get("posyandu_day", 0))),
		"day_records": CHILDREN_PER_DAY,
	}

static func _reward_for(correct: int, total: int) -> Dictionary:
	if correct >= total:
		return {"xp": XP_ALL_CORRECT, "mood": MOOD_ALL_CORRECT}
	if correct >= total - 1:
		return {"xp": XP_TWO_CORRECT, "mood": MOOD_TWO_CORRECT}
	return {"xp": XP_PARTICIPATION, "mood": MOOD_PARTICIPATION}

static func record(save: Dictionary, day: int, answers: Array) -> Dictionary:
	var clean_day := maxi(1, day)
	if recorded_today(save, clean_day):
		return {"ok": false, "reason": "already_recorded", "save": save}
	var records: Array = records_for_day(clean_day)
	if answers.size() != records.size():
		return {"ok": false, "reason": "incomplete", "save": save}
	var results: Array = []
	var correct := 0
	for i in range(records.size()):
		var rec: Dictionary = records[i]
		var expected := String(rec.get("trend", ""))
		var given := String(answers[i])
		var right := given == expected
		if right:
			correct += 1
		results.append({
			"child_id": String(rec.get("child_id", "")),
			"name": String(rec.get("name", "")),
			"expected": expected,
			"given": given,
			"correct": right,
		})
	var reward: Dictionary = _reward_for(correct, records.size())
	var nxt: Dictionary = save.duplicate(true)
	var xp_before := int(nxt.get("xp", 0))
	var mood_before := int(nxt.get("mood", 65))
	var mood_after := clampi(mood_before + int(reward.get("mood", 0)), 0, 100)
	nxt["xp"] = xp_before + int(reward.get("xp", 0))
	nxt["mood"] = mood_after
	nxt["posyandu_day"] = clean_day
	nxt["posyandu_records"] = clampi(int(nxt.get("posyandu_records", 0)) + records.size(), 0, MAX_RECORDS)
	return {
		"ok": true,
		"save": nxt,
		"results": results,
		"correct": correct,
		"total": records.size(),
		"xp_before": xp_before,
		"xp_gain": int(reward.get("xp", 0)),
		"xp": int(nxt["xp"]),
		"mood_before": mood_before,
		"mood_gain": mood_after - mood_before,
		"mood_after": mood_after,
		"records_total": int(nxt["posyandu_records"]),
		"tip": tip_for_day(clean_day),
	}
