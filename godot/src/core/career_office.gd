class_name ArtCareerOffice
extends RefCounted

const CareerTiers := preload("res://src/core/career_tiers.gd")
const Certifications := preload("res://src/core/certifications.gd")

const SCENE := "res://assets/models/room_kampung_house.glb"
const WALK_RECT := Rect2(-4.6, 0.95, 9.2, 0.9)
const PLAYER_SPAWN := Vector3(0.0, 0.0, 1.5)
const EXIT_PORTAL_POS := Vector3(-4.25, 0.0, 1.55)
const BOARD_PORTAL_POS := Vector3(0.0, 0.0, 1.05)
const STREET_PORTAL_POS := Vector3(-2.55, 0.0, 0.52)
const CONSULT_XP := 4
const CONSULT_MOOD := 3

const TIPS := [
	{
		"id": "Mulai shift dengan sarapan hangat dan air putih. Tenaga kecil yang rutin menjaga langkah sepanjang hari.",
		"en": "Start a shift with a warm breakfast and water. Small, steady fuel keeps your steps sure all day.",
	},
	{
		"id": "Catat pengeluaran harian sebelum belanja. Sisa kecil yang rapi lebih menenangkan daripada besar yang bocor.",
		"en": "Track daily spending before shopping. Neat small savings soothe more than big ones that leak away.",
	},
	{
		"id": "Minta satu umpan balik setelah shift, lalu pilih satu hal kecil untuk diperbaiki besok.",
		"en": "Ask for one piece of feedback after a shift, then pick one small thing to improve tomorrow.",
	},
	{
		"id": "Sertifikat membuka pintu, tetapi kebiasaan rapi dan jujur yang membangun kepercayaan majikan.",
		"en": "Certificates open doors, but tidy, honest habits are what build an employer's trust.",
	},
	{
		"id": "Sisihkan waktu istirahat. ART yang segar bekerja lebih teliti dan pulang dengan hati lebih utuh.",
		"en": "Make room for rest. A rested homekeeper works more carefully and comes home more whole.",
	},
	{
		"id": "Simpan uang kiriman terpisah dari uang harian agar rencana keluarga tidak terganggu.",
		"en": "Keep remittance money separate from daily cash so family plans stay steady.",
	},
	{
		"id": "Tanyakan jam kerja dan tugas sebelum menerima shift. Kesepakatan yang jelas menjaga kedua belah pihak.",
		"en": "Ask about hours and duties before accepting a shift. Clear agreements protect both sides.",
	},
]

static func get_office_cfg() -> Dictionary:
	return {"walk_rect": WALK_RECT, "player_spawn": PLAYER_SPAWN, "street_scene": SCENE}

static func tip_for_day(day: int) -> Dictionary:
	return TIPS[posmod(maxi(1, day) - 1, TIPS.size())]

static func consulted_today(save: Dictionary, day: int) -> bool:
	return int(save.get("career_office_day", 0)) >= maxi(1, day)

static func consult(save: Dictionary, day: int) -> Dictionary:
	var clean_day := maxi(1, day)
	if consulted_today(save, clean_day):
		return {"ok": false, "reason": "already_consulted", "save": save}
	var nxt := save.duplicate(true)
	var xp_before := int(nxt.get("xp", 0))
	var mood_before := int(nxt.get("mood", 65))
	nxt["xp"] = xp_before + CONSULT_XP
	nxt["mood"] = clampi(mood_before + CONSULT_MOOD, 0, 100)
	nxt["career_office_day"] = clean_day
	return {
		"ok": true,
		"save": nxt,
		"xp_before": xp_before,
		"xp_gain": CONSULT_XP,
		"xp": int(nxt["xp"]),
		"mood_before": mood_before,
		"mood_gain": int(nxt["mood"]) - mood_before,
		"mood_after": int(nxt["mood"]),
		"tip": tip_for_day(clean_day),
	}

static func get_career_summary(save: Dictionary) -> Dictionary:
	var xp := int(save.get("xp", 0))
	var tier: Dictionary = CareerTiers.get_active_tier(xp)
	var next_tier: Dictionary = {}
	var tiers: Array = CareerTiers.get_all_tiers()
	for i in range(tiers.size()):
		if String((tiers[i] as Dictionary).get("id", "")) == String(tier.get("id", "")):
			if i + 1 < tiers.size():
				next_tier = tiers[i + 1]
			break
	var certs: Array = Certifications.get_all(save)
	var claimed := 0
	var next_cert: Dictionary = {}
	var next_met := 0
	for raw_cert in certs:
		var cert: Dictionary = raw_cert
		if bool(cert.get("claimed", false)):
			claimed += 1
			continue
		if next_cert.is_empty():
			next_cert = cert
			for raw_req in cert.get("requirements", []):
				if bool((raw_req as Dictionary).get("met", false)):
					next_met += 1
	var next_total := (next_cert.get("requirements", []) as Array).size()
	return {
		"xp": xp,
		"tier": tier,
		"next_tier": next_tier,
		"xp_to_next": maxi(0, int(next_tier.get("min_xp", xp)) - xp) if not next_tier.is_empty() else 0,
		"certifications_claimed": claimed,
		"certifications_total": certs.size(),
		"next_certification": next_cert,
		"next_certification_met": next_met,
		"next_certification_total": next_total,
		"next_certification_ready": not next_cert.is_empty() and bool(next_cert.get("can_claim", false)),
	}
