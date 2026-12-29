class_name ArtBalaiWarga
extends RefCounted

const NeighborSmallTalk := preload("res://src/core/neighbor_small_talk.gd")
const I18n := preload("res://src/core/i18n.gd")

const SCENE := "res://assets/models/room_kampung_house.glb"
const WALK_RECT := Rect2(-2.1, -1.8, 4.2, 3.5)
const PLAYER_SPAWN := Vector3(0.0, 0.0, 0.35)
const STREET_PORTAL_POS := Vector3(-1.35, 0.0, 0.52)
const BOARD_PORTAL_POS := Vector3(-1.45, 0.0, 1.0)
const FUND_PORTAL_POS := Vector3(1.45, 0.0, 0.95)
const BOARD_VISUAL_POS := Vector3(-1.5, 0.0, 1.2)
const FUND_VISUAL_POS := Vector3(1.45, 0.0, 1.2)
const FUND_GOAL_RP := 250000
const DONATION_AMOUNTS := [5000, 10000, 25000]
const NOTICE_MOOD_GAIN := 6
const NOTICE_XP_GAIN := 8
const DONATION_MOOD_GAIN := 4

const TIERS := [
	{
		"tier": 1,
		"threshold_rp": 40000,
		"xp": 20,
		"label_id": "Tanaman Warga",
		"label_en": "Neighborhood Plants",
		"desc_id": "Pot sayur dan bunga menghiasi Balai Warga.",
		"desc_en": "Pots of greens and flowers brighten the community hall.",
	},
	{
		"tier": 2,
		"threshold_rp": 120000,
		"xp": 35,
		"label_id": "Pojok Baca",
		"label_en": "Reading Corner",
		"desc_id": "Rak buku dan lampu baca untuk warga segala usia.",
		"desc_en": "A bookshelf and reading lamp for neighbors of every age.",
	},
	{
		"tier": 3,
		"threshold_rp": 250000,
		"xp": 60,
		"label_id": "Renovasi Balai",
		"label_en": "Hall Renovation",
		"desc_id": "Lampu gantung, permadani, dan papan rasa syukur warga.",
		"desc_en": "Hanging lights, a woven rug and a grateful-neighbor plaque.",
	},
]

const NOTICES := [
	{
		"title_id": "Kerja Bakti Minggu Pagi",
		"title_en": "Sunday Morning Clean-Up",
		"body_id": "Warga RT 04 berkumpul pukul 07.00 untuk membersihkan selokan dan merapikan pos ronda. Bawa sapu dan semangat gotong royong.",
		"body_en": "RT 04 neighbors meet at 07.00 to clear the gutters and tidy the guard post. Bring a broom and plenty of gotong royong spirit.",
	},
	{
		"title_id": "Ronda Malam Blok B",
		"title_en": "Block B Night Watch",
		"body_id": "Jadwal ronda bergilir dimulai malam ini. Pastikan lampu teras menyala dan catat tamu setelah pukul 22.00.",
		"body_en": "The rotating night-watch roster starts tonight. Keep porch lights on and log visitors after 22.00.",
	},
	{
		"title_id": "Posyandu Balita & Lansia",
		"title_en": "Toddler & Elder Health Post",
		"body_id": "Pemeriksaan gratis di balai warga Kamis pukul 09.00. Bawa buku KIA atau kartu warga.",
		"body_en": "Free check-ups at the community hall on Thursday at 09.00. Bring your child health book or resident card.",
	},
	{
		"title_id": "Pasar Murah Hari Minggu",
		"title_en": "Sunday Morning Market",
		"body_id": "Sayur, telur, dan minyak dijual dengan harga warga di Pasar Pagi. Stok harian terbatas, datang lebih pagi.",
		"body_en": "Greens, eggs and cooking oil are sold at neighbor prices at Pasar Pagi. Daily stock is limited, so come early.",
	},
	{
		"title_id": "Bank Sampah RT 04",
		"title_en": "RT 04 Waste Bank",
		"body_id": "Setor botol bersih dan kardus ke pos ronda Sabtu pagi. Hasilnya menjadi kas kegiatan warga.",
		"body_en": "Drop clean bottles and cardboard at the guard post on Saturday morning. Proceeds go to the neighborhood activity fund.",
	},
	{
		"title_id": "Kelas Menjahit Warga",
		"title_en": "Neighborhood Sewing Class",
		"body_id": "Kelas menjahit gratis di balai warga Rabu sore. Jarum dan kain disediakan untuk pemula.",
		"body_en": "A free sewing class at the community hall on Wednesday afternoon. Needles and cloth are provided for beginners.",
	},
	{
		"title_id": "Peringatan Musim Hujan",
		"title_en": "Rainy Season Reminder",
		"body_id": "Periksa talang dan saluran air sebelum hujan. Warga yang melihat jalan licin bisa melapor ke Pak RT.",
		"body_en": "Check gutters and drains before the rain. Anyone who spots a slippery road can report it to Pak RT.",
	},
	{
		"title_id": "Dapur Berbagi",
		"title_en": "Sharing Kitchen",
		"body_id": "Dapur warga membagikan nasi bungkus untuk lansia Jumat siang. Relawan bisa mendaftar di papan warga.",
		"body_en": "The community kitchen hands out packed meals for elders on Friday afternoon. Volunteers can sign up at the community board.",
	},
]

const HALL_NPCS := [
	{
		"id": "pak_rt",
		"label_id": "Pak RT",
		"label_en": "Pak RT",
		"model_path": "res://assets/models/char_pak_rt.glb",
		"pos": Vector3(-0.35, 0.0, -0.95),
		"rot_y": 0.0,
		"anim": "Idle",
		"hall": true,
	},
	{
		"id": "ibu_melati",
		"label_id": "Ibu Melati",
		"label_en": "Ibu Melati",
		"model_path": "res://assets/models/char_ibu.glb",
		"pos": Vector3(0.25, 0.0, -0.4),
		"rot_y": 0.0,
		"anim": "Idle",
		"hall": true,
	},
]

const AMBIENT_LINES := {
	"pak_rt": [
		{"tag": "morning", "key": "hall_morning", "id": "Pagi, warga. Papan warga sudah diperbarui.", "en": "Morning, everyone. The community board is updated."},
		{"tag": "day", "key": "hall_day", "id": "Kalau ada usul untuk balai, tulis di papan atau bilang langsung.", "en": "If you have an idea for the hall, write it on the board or tell me directly."},
		{"tag": "evening", "key": "hall_evening", "id": "Sore ini enak ngobrol di balai sambil minum teh.", "en": "This evening is good for a chat in the hall over tea."},
		{"tag": "rain", "key": "hall_rain", "id": "Hujan begini, balai jadi tempat berteduh yang nyaman.", "en": "In rain like this, the hall is a comfortable place to shelter."},
		{"tag": "any", "key": "hall_any", "id": "Balai ini milik kita bersama. Rawat, ya.", "en": "This hall belongs to all of us. Let's take care of it."},
	],
	"ibu_melati": [
		{"tag": "morning", "key": "hall_morning", "id": "Aku sudah menyapu balai pagi ini. Silakan duduk.", "en": "I've swept the hall this morning. Please sit down."},
		{"tag": "day", "key": "hall_day", "id": "Kalau mau ikut gotong royong, tanya saja jadwalnya.", "en": "If you'd like to join the community work, just ask for the schedule."},
		{"tag": "evening", "key": "hall_evening", "id": "Balai lebih ramai sore hari. Kopi dan teh ada di meja.", "en": "The hall is livelier in the evening. Coffee and tea are on the table."},
		{"tag": "rain", "key": "hall_rain", "id": "Hujan turun; balai jadi tempat berteduh. Jangan basah-basahan.", "en": "It's raining; the hall is a dry place to wait. Don't get soaked."},
		{"tag": "any", "key": "hall_any", "id": "Iuran warga dipakai untuk keperluan balai, bukan untuk siapa-siapa.", "en": "The community fund goes to the hall, not to any one person."},
	],
}

const SEASONAL_AMBIENT := {
	"pak_rt": [
		{"tag": "ramadhan", "key": "hall_ramadhan", "id": "Jadwal kegiatan balai aku sesuaikan dengan waktu berbuka dan tarawih.", "en": "I adjust the hall schedule around iftar and evening prayers."},
		{"tag": "lebaran", "key": "hall_lebaran", "id": "Saat Lebaran, balai kita buka untuk silaturahmi warga.", "en": "At Lebaran, our hall is open for neighbors to visit."},
	],
	"ibu_melati": [
		{"tag": "ramadhan", "key": "hall_ramadhan", "id": "Sahur dan berbuka jadi lebih hangat kalau dimakan bersama di balai.", "en": "Sahur and iftar feel warmer when shared at the hall."},
		{"tag": "lebaran", "key": "hall_lebaran", "id": "Meja di balai sudah kami siapkan untuk tamu Lebaran.", "en": "We've set the hall tables for Lebaran visitors."},
	],
}

static func get_hall_npcs() -> Array:
	var out: Array = []
	for raw in HALL_NPCS:
		out.append((raw as Dictionary).duplicate(true))
	return out

static func get_hall_cfg() -> Dictionary:
	return {"walk_rect": WALK_RECT, "player_spawn": PLAYER_SPAWN, "street_scene": SCENE}

static func ambient_line(npc_id: String, day: int, minutes: int, weather: String = "cerah", season: String = "biasa", fund_rp: int = 0, seed: int = 0, avoid_key: String = "") -> Dictionary:
	if not AMBIENT_LINES.has(npc_id):
		return {}
	var phase := NeighborSmallTalk.phase_for_minutes(minutes)
	if phase == "night":
		phase = "evening"
	var active_tags: Array = [phase, "any"]
	if weather == "hujan":
		active_tags.append("rain")
	var candidates: Array = []
	for raw_line in AMBIENT_LINES.get(npc_id, []):
		var line: Dictionary = raw_line
		if active_tags.has(String(line.get("tag", "any"))):
			candidates.append(line)
	if season == "ramadhan" or season == "lebaran":
		for raw_season_line in SEASONAL_AMBIENT.get(npc_id, []):
			var season_line: Dictionary = raw_season_line
			if String(season_line.get("tag", "")) == season:
				candidates.append(season_line)
	if npc_id == "pak_rt":
		var notice := get_notice(day)
		candidates.append({
			"tag": "any",
			"key": "hall_notice",
			"id": "Papan warga hari ini: %s." % String(notice.get("title_id", "")),
			"en": "The community board today: %s." % String(notice.get("title_en", "")),
		})
	var clean_fund := clampi(fund_rp, 0, FUND_GOAL_RP)
	if clean_fund >= FUND_GOAL_RP:
		candidates.append({
			"tag": "any",
			"key": "hall_fund_done",
			"id": "Kas warga sudah lengkap. Terima kasih, warga!",
			"en": "The community fund is complete. Thank you, neighbors!",
		})
	else:
		var next_cfg := next_tier(clean_fund)
		if not next_cfg.is_empty():
			candidates.append({
				"tag": "any",
				"key": "hall_fund_next",
				"id": "Kas warga tinggal %s lagi untuk %s." % [I18n.format_balance(remaining_rp(clean_fund), "id"), String(next_cfg.get("label_id", ""))],
				"en": "The community fund needs %s more for %s." % [I18n.format_balance(remaining_rp(clean_fund), "id"), String(next_cfg.get("label_en", ""))],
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

static func get_notice(day: int) -> Dictionary:
	return NOTICES[posmod(maxi(1, day) - 1, NOTICES.size())]

static func tier_config(tier: int) -> Dictionary:
	for raw in TIERS:
		var cfg: Dictionary = raw
		if int(cfg["tier"]) == tier:
			return cfg
	return {}

static func level_for_fund(fund_rp: int) -> int:
	var level := 0
	var fund := clampi(fund_rp, 0, FUND_GOAL_RP)
	for raw in TIERS:
		var cfg: Dictionary = raw
		if fund >= int(cfg["threshold_rp"]):
			level = int(cfg["tier"])
	return level

static func next_tier(fund_rp: int) -> Dictionary:
	var fund := clampi(fund_rp, 0, FUND_GOAL_RP)
	for raw in TIERS:
		var cfg: Dictionary = raw
		if fund < int(cfg["threshold_rp"]):
			return cfg
	return {}

static func remaining_rp(fund_rp: int) -> int:
	return maxi(0, FUND_GOAL_RP - clampi(fund_rp, 0, FUND_GOAL_RP))

static func claim_notice(save: Dictionary, day: int) -> Dictionary:
	var clean_day := maxi(1, day)
	var last := int(save.get("community_notice_day", 0))
	if last >= clean_day:
		return {"ok": false, "reason": "already_read", "save": save}
	var nxt := save.duplicate(true)
	nxt["community_notice_day"] = clean_day
	nxt["xp"] = int(nxt.get("xp", 0)) + NOTICE_XP_GAIN
	var mood_before := int(nxt.get("mood", 65))
	nxt["mood"] = clampi(mood_before + NOTICE_MOOD_GAIN, 0, 100)
	return {
		"ok": true,
		"save": nxt,
		"day": clean_day,
		"xp_gain": NOTICE_XP_GAIN,
		"mood_before": mood_before,
		"mood_after": int(nxt["mood"]),
	}

static func donate(save: Dictionary, amount_rp: int, day: int) -> Dictionary:
	if not DONATION_AMOUNTS.has(amount_rp):
		return {"ok": false, "reason": "unknown_amount", "save": save}
	var clean_day := maxi(1, day)
	if int(save.get("community_donated_day", 0)) >= clean_day:
		return {"ok": false, "reason": "already_donated", "save": save}
	var fund_before := clampi(int(save.get("community_fund_rp", 0)), 0, FUND_GOAL_RP)
	if fund_before >= FUND_GOAL_RP:
		return {"ok": false, "reason": "fund_complete", "save": save}
	var remaining := FUND_GOAL_RP - fund_before
	if amount_rp > remaining:
		return {"ok": false, "reason": "amount_exceeds_remaining", "save": save}
	var balance := int(save.get("balance_rp", 0))
	if balance < amount_rp:
		return {"ok": false, "reason": "insufficient_funds", "save": save}
	var fund_after := fund_before + amount_rp
	var tier_before := level_for_fund(fund_before)
	var tier_after := level_for_fund(fund_after)
	var awarded_before := clampi(int(save.get("community_tier_awarded", 0)), 0, 3)
	var xp_gain := 0
	for raw in TIERS:
		var cfg: Dictionary = raw
		var tier := int(cfg["tier"])
		if tier > awarded_before and tier <= tier_after:
			xp_gain += int(cfg["xp"])
	var nxt := save.duplicate(true)
	nxt["balance_rp"] = balance - amount_rp
	nxt["community_fund_rp"] = fund_after
	nxt["community_donated_day"] = clean_day
	nxt["community_tier_awarded"] = maxi(awarded_before, tier_after)
	nxt["xp"] = int(nxt.get("xp", 0)) + xp_gain
	var mood_before := int(nxt.get("mood", 65))
	nxt["mood"] = clampi(mood_before + DONATION_MOOD_GAIN, 0, 100)
	return {
		"ok": true,
		"save": nxt,
		"day": clean_day,
		"amount_rp": amount_rp,
		"fund_before": fund_before,
		"fund_after": fund_after,
		"fund_complete": fund_after >= FUND_GOAL_RP,
		"tier_before": tier_before,
		"tier_after": tier_after,
		"tier_unlocked": tier_after > tier_before,
		"xp_gain": xp_gain,
		"mood_before": mood_before,
		"mood_after": int(nxt["mood"]),
	}
