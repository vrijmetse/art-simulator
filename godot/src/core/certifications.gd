class_name ArtCertifications
extends RefCounted

const CareerTiers := preload("res://src/core/career_tiers.gd")
const SKILL_THRESHOLDS := [0, 30, 80, 160, 280]

const CERTIFICATIONS := [
	{
		"id": "cert_housekeeping",
		"title_id": "Sertifikat Kebersihan Rumah",
		"title_en": "Household Cleaning Certificate",
		"desc_id": "Bukti kemampuan dasar menyapu dan merapikan rumah dengan standar higienis.",
		"desc_en": "Proof of core sweeping and tidying skill to a hygienic standard.",
		"requirements": [
			{"type": "skill", "skill": "sweeping", "level": 2, "label_id": "Menyapu Lv.2", "label_en": "Sweeping Lv.2"},
			{"type": "skill", "skill": "tidiness", "level": 2, "label_id": "Merapikan Lv.2", "label_en": "Tidying Lv.2"},
		],
		"reward_rp": 50000,
		"reward_xp": 30,
		"tip_bonus_pct": 0.03,
		"energy_bonus": 0,
	},
	{
		"id": "cert_kitchen",
		"title_id": "Sertifikat Dapur Sehat",
		"title_en": "Healthy Kitchen Certificate",
		"desc_id": "Dapur bersih, makanan aman, dan satu shift sempurna tanpa keluhan.",
		"desc_en": "A clean kitchen, safe food, and one complaint-free perfect shift.",
		"requirements": [
			{"type": "skill", "skill": "cooking", "level": 2, "label_id": "Memasak Lv.2", "label_en": "Cooking Lv.2"},
			{"type": "perfect_shifts", "level": 1, "label_id": "1 Shift Sempurna", "label_en": "1 Perfect Shift"},
		],
		"reward_rp": 75000,
		"reward_xp": 40,
		"tip_bonus_pct": 0.0,
		"energy_bonus": 5,
	},
	{
		"id": "cert_laundry",
		"title_id": "Sertifikat Perawatan Kain",
		"title_en": "Fabric Care Certificate",
		"desc_id": "Menguasai pencucian, setrika, dan lipatan rapi untuk kain keluarga.",
		"desc_en": "Master washing, pressing, and crisp folding for a household's fabrics.",
		"requirements": [
			{"type": "skill", "skill": "laundry", "level": 2, "label_id": "Mencuci & Menyetrika Lv.2", "label_en": "Laundry & Ironing Lv.2"},
			{"type": "perfect_shifts", "level": 2, "label_id": "2 Shift Sempurna", "label_en": "2 Perfect Shifts"},
		],
		"reward_rp": 100000,
		"reward_xp": 50,
		"tip_bonus_pct": 0.04,
		"energy_bonus": 0,
	},
	{
		"id": "cert_homekeeper",
		"title_id": "Sertifikat ART Profesional",
		"title_en": "Professional Housekeeper Certificate",
		"desc_id": "Semua keahlian inti mencapai Lv.3 dan delapan shift telah diselesaikan.",
		"desc_en": "All core skills at Lv.3 and eight completed shifts on the record.",
		"requirements": [
			{"type": "skill", "skill": "sweeping", "level": 3, "label_id": "Menyapu Lv.3", "label_en": "Sweeping Lv.3"},
			{"type": "skill", "skill": "tidiness", "level": 3, "label_id": "Merapikan Lv.3", "label_en": "Tidying Lv.3"},
			{"type": "skill", "skill": "cooking", "level": 3, "label_id": "Memasak Lv.3", "label_en": "Cooking Lv.3"},
			{"type": "skill", "skill": "laundry", "level": 3, "label_id": "Mencuci & Menyetrika Lv.3", "label_en": "Laundry & Ironing Lv.3"},
			{"type": "completed_shifts", "level": 8, "label_id": "8 Shift Selesai", "label_en": "8 Completed Shifts"},
		],
		"reward_rp": 250000,
		"reward_xp": 100,
		"tip_bonus_pct": 0.05,
		"energy_bonus": 10,
	},
	{
		"id": "cert_elite",
		"title_id": "Sertifikat ART Teladan",
		"title_en": "Master Housekeeper Certificate",
		"desc_id": "Keahlian Lv.4, Cluster Elite terbuka, dan lima shift sempurna.",
		"desc_en": "Lv.4 skills, Elite Cluster unlocked, and five perfect shifts.",
		"requirements": [
			{"type": "skill", "skill": "sweeping", "level": 4, "label_id": "Menyapu Lv.4", "label_en": "Sweeping Lv.4"},
			{"type": "skill", "skill": "tidiness", "level": 4, "label_id": "Merapikan Lv.4", "label_en": "Tidying Lv.4"},
			{"type": "skill", "skill": "cooking", "level": 4, "label_id": "Memasak Lv.4", "label_en": "Cooking Lv.4"},
			{"type": "skill", "skill": "laundry", "level": 4, "label_id": "Mencuci & Menyetrika Lv.4", "label_en": "Laundry & Ironing Lv.4"},
			{"type": "tier_access", "tier": "cluster_elite", "label_id": "Buka Cluster Elite", "label_en": "Unlock Elite Cluster"},
			{"type": "perfect_shifts", "level": 5, "label_id": "5 Shift Sempurna", "label_en": "5 Perfect Shifts"},
		],
		"reward_rp": 600000,
		"reward_xp": 200,
		"tip_bonus_pct": 0.08,
		"energy_bonus": 15,
	},
]

static func _skill_level(xp: int) -> int:
	var sxp := maxi(0, xp)
	var lvl := 1
	for i in range(SKILL_THRESHOLDS.size()):
		if sxp >= int(SKILL_THRESHOLDS[i]):
			lvl = i + 1
	return lvl

static func _requirement_met(save: Dictionary, req: Dictionary) -> bool:
	match String(req.get("type", "")):
		"skill":
			var sk: Dictionary = save.get("skill_xp", {})
			return _skill_level(int(sk.get(String(req.get("skill", "")), 0))) >= int(req.get("level", 2))
		"perfect_shifts":
			return int(save.get("perfect_shifts_count", 0)) >= int(req.get("level", 1))
		"completed_shifts":
			return int(save.get("completed_shifts", 0)) >= int(req.get("level", 1))
		"tier_access":
			return CareerTiers.can_access_tier(String(req.get("tier", "")), int(save.get("xp", 0)))
	return false

static func _requirements_met(save: Dictionary, cert: Dictionary) -> bool:
	for req in cert.get("requirements", []):
		if not _requirement_met(save, req):
			return false
	return true

static func get_all(save: Dictionary) -> Array:
	var claimed: Array = save.get("claimed_certifications", [])
	var out: Array = []
	for raw_cert in CERTIFICATIONS:
		var cert: Dictionary = raw_cert
		var requirements_out: Array = []
		for req in cert.get("requirements", []):
			requirements_out.append({
				"label_id": String(req.get("label_id", "")),
				"label_en": String(req.get("label_en", "")),
				"met": _requirement_met(save, req),
			})
		var cert_id := String(cert.get("id", ""))
		out.append({
			"id": cert_id,
			"title_id": String(cert.get("title_id", "")),
			"title_en": String(cert.get("title_en", "")),
			"desc_id": String(cert.get("desc_id", "")),
			"desc_en": String(cert.get("desc_en", "")),
			"claimed": cert_id in claimed,
			"can_claim": (not (cert_id in claimed)) and _requirements_met(save, cert),
			"requirements": requirements_out,
			"reward_rp": int(cert.get("reward_rp", 0)),
			"reward_xp": int(cert.get("reward_xp", 0)),
			"tip_bonus_pct": float(cert.get("tip_bonus_pct", 0.0)),
			"energy_bonus": int(cert.get("energy_bonus", 0)),
		})
	return out

static func claim(save: Dictionary, cert_id: String) -> Dictionary:
	var cert: Dictionary = {}
	for raw_cert in CERTIFICATIONS:
		if String(raw_cert.get("id", "")) == cert_id:
			cert = raw_cert
			break
	if cert.is_empty():
		return {"ok": false, "reason": "unknown_certification", "save": save}
	var claimed: Array = save.get("claimed_certifications", [])
	if cert_id in claimed:
		return {"ok": false, "reason": "already_claimed", "save": save}
	if not _requirements_met(save, cert):
		return {"ok": false, "reason": "requirements_not_met", "save": save}
	var nxt := save.duplicate(true)
	var reward_rp := int(cert.get("reward_rp", 0))
	var reward_xp := int(cert.get("reward_xp", 0))
	nxt["balance_rp"] = int(nxt.get("balance_rp", 0)) + reward_rp
	nxt["total_earnings_rp"] = int(nxt.get("total_earnings_rp", 0)) + reward_rp
	nxt["xp"] = int(nxt.get("xp", 0)) + reward_xp
	var nxt_claimed: Array = nxt.get("claimed_certifications", []).duplicate()
	nxt_claimed.append(cert_id)
	nxt["claimed_certifications"] = nxt_claimed
	return {
		"ok": true,
		"save": nxt,
		"certification_id": cert_id,
		"reward_rp": reward_rp,
		"reward_xp": reward_xp,
	}

static func get_energy_bonus(save: Dictionary) -> int:
	var total := 0
	var claimed: Array = save.get("claimed_certifications", [])
	for raw_cert in CERTIFICATIONS:
		if String(raw_cert.get("id", "")) in claimed:
			total += int(raw_cert.get("energy_bonus", 0))
	return total

static func get_tip_bonus_pct(save: Dictionary) -> float:
	var total := 0.0
	var claimed: Array = save.get("claimed_certifications", [])
	for raw_cert in CERTIFICATIONS:
		if String(raw_cert.get("id", "")) in claimed:
			total += float(raw_cert.get("tip_bonus_pct", 0.0))
	return total
