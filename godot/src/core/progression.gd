class_name ArtProgression
extends RefCounted

const CareerTiers := preload("res://src/core/career_tiers.gd")
const MajikanProfiles := preload("res://src/core/majikan_profiles.gd")
const MajikanCall := preload("res://src/core/majikan_call.gd")
const WishlistStory := preload("res://src/core/wishlist_story.gd")
const ChoreEngine := preload("res://src/core/chore_engine.gd")
const Certifications := preload("res://src/core/certifications.gd")

const SKILL_KEYS := ["sweeping", "tidiness", "cooking", "laundry"]
const SKILL_THRESHOLDS := [0, 30, 80, 160, 280]

const KOS_UPGRADES := {
	"kipas_angin": {
		"id": "kipas_angin",
		"cost_rp": 45000,
		"energy_bonus": 10,
		"mood_bonus": 4,
		"tip_bonus_pct": 0.0,
		"label_id": "Kipas Angin Baru (+10 Energi)",
		"label_en": "New Standing Fan (+10 Energy)",
	},
	"rak_sepatu": {
		"id": "rak_sepatu",
		"cost_rp": 65000,
		"energy_bonus": 0,
		"mood_bonus": 4,
		"tip_bonus_pct": 0.05,
		"label_id": "Rak Sepatu Rapi (+5% Tip)",
		"label_en": "Tidy Shoe Rack (+5% Tips)",
	},
	"kasur_empuk": {
		"id": "kasur_empuk",
		"cost_rp": 120000,
		"energy_bonus": 15,
		"mood_bonus": 8,
		"tip_bonus_pct": 0.0,
		"label_id": "Kasur Busa Empuk (+15 Energi)",
		"label_en": "Plush Foam Mattress (+15 Energy)",
	},
	"magic_com_pro": {
		"id": "magic_com_pro",
		"cost_rp": 150000,
		"energy_bonus": 12,
		"mood_bonus": 5,
		"tip_bonus_pct": 0.04,
		"label_id": "Magic Com Hemat (+12 Energi)",
		"label_en": "Eco Rice Cooker (+12 Energy)",
	},
	"ac_hemat": {
		"id": "ac_hemat",
		"cost_rp": 350000,
		"energy_bonus": 25,
		"mood_bonus": 12,
		"tip_bonus_pct": 0.08,
		"label_id": "AC Kamar (+25 Energi)",
		"label_en": "Room AC (+25 Energy)",
	},
	"gembok_ganda": {
		"id": "gembok_ganda",
		"cost_rp": 85000,
		"energy_bonus": 0,
		"mood_bonus": 5,
		"tip_bonus_pct": 0.0,
		"counter_event_id": "dilemma_kos_intruder",
		"label_id": "Gembok & Kunci Ganda Kokoh",
		"label_en": "Heavy Padlock & Double Lock",
	},
	"tandon_air": {
		"id": "tandon_air",
		"cost_rp": 185000,
		"energy_bonus": 10,
		"mood_bonus": 5,
		"tip_bonus_pct": 0.0,
		"counter_event_id": "dilemma_air_mati",
		"label_id": "Tandon Air Cadangan (Toren)",
		"label_en": "Backup Water Storage Tank",
	},
	"genset_mini": {
		"id": "genset_mini",
		"cost_rp": 295000,
		"energy_bonus": 15,
		"mood_bonus": 8,
		"tip_bonus_pct": 0.05,
		"counter_event_id": "dilemma_mati_listrik",
		"label_id": "Genset & Aki Mini Darurat",
		"label_en": "Mini Generator & Backup Battery",
	},
	"rak_bumbu": {
		"id": "rak_bumbu",
		"cost_rp": 55000,
		"energy_bonus": 5,
		"mood_bonus": 3,
		"tip_bonus_pct": 0.03,
		"label_id": "Rak Bumbu Rapi (+5 Energi)",
		"label_en": "Tidy Spice Rack (+5 Energy)",
	},
	"setrika_uap": {
		"id": "setrika_uap",
		"cost_rp": 130000,
		"energy_bonus": 6,
		"mood_bonus": 4,
		"tip_bonus_pct": 0.04,
		"label_id": "Setrika Uap Anti Kusut (+6 Energi)",
		"label_en": "Steam Iron (+6 Energy)",
	},
	"pompa_air_mini": {
		"id": "pompa_air_mini",
		"cost_rp": 210000,
		"energy_bonus": 8,
		"mood_bonus": 5,
		"tip_bonus_pct": 0.0,
		"label_id": "Pompa Air Otomatis (+8 Energi)",
		"label_en": "Automatic Water Pump (+8 Energy)",
	},
	"vacuum_genggam": {
		"id": "vacuum_genggam",
		"cost_rp": 450000,
		"energy_bonus": 10,
		"mood_bonus": 6,
		"tip_bonus_pct": 0.04,
		"label_id": "Vacuum Genggam Nirkabel (+10 Energi)",
		"label_en": "Cordless Hand Vacuum (+10 Energy)",
	},
	"dapur_modular": {
		"id": "dapur_modular",
		"cost_rp": 500000,
		"energy_bonus": 12,
		"mood_bonus": 8,
		"tip_bonus_pct": 0.05,
		"label_id": "Dapur Modular Rapi (+12 Energi)",
		"label_en": "Modular Kitchen (+12 Energy)",
	},
	"mesin_cuci_mini": {
		"id": "mesin_cuci_mini",
		"cost_rp": 650000,
		"energy_bonus": 15,
		"mood_bonus": 10,
		"tip_bonus_pct": 0.06,
		"label_id": "Mesin Cuci Mini Hemat (+15 Energi)",
		"label_en": "Compact Washing Machine (+15 Energy)",
	},
	"kursi_pijat": {
		"id": "kursi_pijat",
		"cost_rp": 800000,
		"energy_bonus": 18,
		"mood_bonus": 15,
		"tip_bonus_pct": 0.0,
		"label_id": "Kursi Pijat Listrik (+18 Energi)",
		"label_en": "Electric Massage Chair (+18 Energy)",
	},
}

static func level_from_xp(xp: int) -> int:
	return 1 + int(floor(sqrt(float(maxi(0, xp)) / 40.0)))

static func get_xp_progress(xp: int) -> Dictionary:
	var cur := maxi(0, xp)
	var lv := level_from_xp(cur)
	var floor_xp := 40 * (lv - 1) * (lv - 1)
	var next_xp := 40 * lv * lv
	var in_lv := maxi(0, cur - floor_xp)
	var needed := maxi(1, next_xp - floor_xp)
	return {
		"level": lv,
		"current_xp": cur,
		"floor_xp": floor_xp,
		"next_xp": next_xp,
		"xp_in_level": in_lv,
		"xp_needed": needed,
		"ratio": clampf(float(in_lv) / float(needed), 0.0, 1.0),
	}

static func get_xp_unlocks(prev_xp: int, new_xp: int, locale: String = "id") -> Array:
	var out: Array = []
	var prev_lv := level_from_xp(prev_xp)
	var new_lv := level_from_xp(new_xp)
	if new_lv > prev_lv:
		var total_pct := int(round(get_level_tip_bonus(new_xp) * 100.0))
		out.append(("Contract Bonus +%d%% (+4%%/Lv)" % total_pct) if locale == "en" else ("Bonus Gaji Kontrak +%d%% (+4%%/Lv)" % total_pct))
	for t in CareerTiers.TIERS:
		var tid := String(t["id"])
		if CareerTiers.can_access_tier(tid, new_xp) and not CareerTiers.can_access_tier(tid, prev_xp):
			var h_name := String(t.get("house_type_en", t["house_type"]) if locale == "en" else t["house_type"])
			out.append(("New District Unlocked: %s" % h_name) if locale == "en" else ("Distrik Baru Terbuka: %s" % h_name))
	for o in CareerTiers.OUTFIT_TIERS:
		var oid := String(o["id"])
		if CareerTiers.can_equip_outfit(oid, new_xp) and not CareerTiers.can_equip_outfit(oid, prev_xp):
			var o_name := String(o.get("label_en", o["label_id"]) if locale == "en" else o["label_id"])
			out.append(("New Uniform Unlocked: %s" % o_name) if locale == "en" else ("Seragam Baru Terbuka: %s" % o_name))
	return out

static func get_room_upgrade_title(_tier: Dictionary = {}, locale: String = "id") -> String:
	return "Upgrade Room" if locale == "en" else "Upgrade Kamar"

static func trust_to_star_count(trust: int) -> int:
	return clampi(int(round(float(trust) / 20.0)), 0, 5)

static func trust_to_stars(trust: int) -> String:
	var filled := trust_to_star_count(trust)
	return "★".repeat(filled) + "☆".repeat(5 - filled)

static func format_shift_clock(day: int, elapsed_s: float, locale: String = "id") -> String:
	var days_id := ["SENIN", "SELASA", "RABU", "KAMIS", "JUMAT", "SABTU", "MINGGU"]
	var days_en := ["MON", "TUE", "WED", "THU", "FRI", "SAT", "SUN"]
	var d_idx := posmod(maxi(1, day) - 1, 7)
	var day_name: String = days_en[d_idx] if locale == "en" else days_id[d_idx]
	var total_mins := 7 * 60 + 30 + int(floor(maxf(0.0, elapsed_s) * 0.5))
	var hh := (total_mins / 60) % 24
	var mm := total_mins % 60
	var day_prefix := "DAY" if locale == "en" else "HARI"
	return "%02d.%02d  %s, %s %d" % [hh, mm, day_name, day_prefix, maxi(1, day)]

static func skill_level_from_xp(skill_xp: int) -> int:
	var sxp := maxi(0, skill_xp)
	var lvl := 1
	for i in range(SKILL_THRESHOLDS.size()):
		if sxp >= int(SKILL_THRESHOLDS[i]):
			lvl = i + 1
	return lvl

static func create_player_save() -> Dictionary:
	return {
		"version": 1,
		"day": 1,
		"balance_rp": 0,
		"xp": 0,
		"locale": "id",
		"onboarding_done": false,
		"player_name": "Mbak Sari",
		"starter_style": "cepol",
		"skin_hex": "#CA8E5E",
		"last_rent_day": 0,
		"pending_rent_rp": 0,
		"mood": 65,
		"chatted_dates": {},
		"active_tier_id": "kamar_kos",
		"active_profile_id": "ibu_kos_melati",
		"equipped_outfit_id": "starter_kasual",
		"outfit_color_hex": "#4E7D63",
		"unlocked_kos_upgrades": [],
		"skill_xp": {
			"sweeping": 0,
			"tidiness": 0,
			"cooking": 0,
			"laundry": 0,
		},
		"practice_log": {},
		"completed_shifts": 0,
		"fired_count": 0,
		"total_earnings_rp": 0,
		"gfx_quality": "high",
		"ui_scale": "100",
		"weather_fx": true,
		"muted": false,
		"bgm_enabled": true,
		"reduce_motion": false,
		"read_aloud": false,
		"unlocked_wishlist": [],
		"unlocked_investments": [],
		"unlocked_clues": [],
		"resolved_dilemmas": [],
		"unlocked_decor": [],
		"kos_decor_layout": {},
		"hired_agency_arts": [],
		"seen_chapters": [],
		"chapter_choices": {},
		"claimed_certifications": [],
		"tutorial_step": 0,
		"login_streak": 0,
		"last_login_date": "",
		"streak_claimed_date": "",
		"board_day": 1,
		"board_cycles": 0,
		"board_claimed_date": "",
		"board_track": "",
		"board_marks": "",
		"daily_missions": {},
		"unlocked_badges": [],
		"shift_boost_count": 0,
		"perfect_shifts_count": 0,
		"five_star_streak": 0,
		"unlocked_challenges": [],
		"rt_chat_reacted_day": 0,
		"completed_neighbor_quests": [],
		"neighbor_quest_dates": {},
		"employer_reviews": [],
		"weekly_reports": [],
		"calls_answered_count": 0,
		"energy": 100,
		"worked_since_sleep": false,
		"game_minutes": 360,
		"prayer_reminders": true,
		"prayed_day": 1,
		"prayed_today": [],
		"thr_claimed_cycle": -1,
		"takjil_claimed_day": 0,
		"remittance_sent_rp": 0,
		"remittance_deadline_day": 10,
		"remittance_completed_day": 0,
		"letters_seen_count": 0,
		"letters_replied": {},
		"courier_orders": [],
		"debt_book": [],
		"warung_kasbon_day": 0,
		"career_office_day": 0,
		"posyandu_day": 0,
		"posyandu_records": 0,
		"market_day": 0,
		"market_purchases": {},
		"garden_plots": [
			{"crop_id": "", "water": 0, "watered_day": 0},
			{"crop_id": "", "water": 0, "watered_day": 0},
			{"crop_id": "", "water": 0, "watered_day": 0},
			{"crop_id": "", "water": 0, "watered_day": 0},
		],
		"community_fund_rp": 0,
		"community_donated_day": 0,
		"community_notice_day": 0,
		"community_tier_awarded": 0,
		"seasonal_event_day": 0,
		"kasbon_xp_day": 0,
		"cycle_shifts_worked": 0,
		"rest_only_streak": 0,
		"guide_seen": false,
		"daily_log": [],
		"citizen_affinity": {},
		"daily_gathered_spots": {},
		"last_incident_day": 0,
		"resolved_street_incidents": [],
	}

static func resolve_player_model_path(save: Dictionary) -> String:
	var oid := String(save.get("equipped_outfit_id", "starter_kasual"))
	var style := String(save.get("starter_style", "cepol"))
	if oid == "starter_kasual":
		return "res://assets/models/char_art_hijab.glb" if style == "hijab" else "res://assets/models/char_art.glb"
	for o in CareerTiers.OUTFIT_TIERS:
		if o["id"] == oid:
			return String(o["model_path"])
	return "res://assets/models/char_art.glb"

static func complete_onboarding(save: Dictionary, raw_name: String, starter_style: String, skin_hex: String, outfit_color_hex: String) -> Dictionary:
	var clean_name := raw_name.strip_edges().left(24)
	if clean_name.is_empty():
		clean_name = "Mbak Sari"
	var clean_style := "hijab" if starter_style == "hijab" else "cepol"
	var clean_skin := skin_hex if Color.html_is_valid(skin_hex) else "#CA8E5E"
	var clean_col := outfit_color_hex if Color.html_is_valid(outfit_color_hex) else "#4E7D63"
	var nxt := save.duplicate(true)
	nxt["onboarding_done"] = true
	nxt["player_name"] = clean_name
	nxt["starter_style"] = clean_style
	nxt["skin_hex"] = clean_skin
	nxt["outfit_color_hex"] = clean_col
	return {"ok": true, "save": nxt}

static func should_collect_weekly_rent(save: Dictionary, tier: Dictionary) -> bool:
	if bool(tier.get("live_in_room_provided", false)):
		return false
	var day := int(save.get("day", 1))
	var last_rent := int(save.get("last_rent_day", 0))
	if int(save.get("pending_rent_rp", 0)) > 0:
		return (day - last_rent) >= 3
	return day >= 7 and (day - last_rent) >= 7

static func pay_weekly_rent(save: Dictionary, pay_now: bool, rent_rp: int = 120000) -> Dictionary:
	var nxt := save.duplicate(true)
	var day := int(nxt.get("day", 1))
	var bal := int(nxt.get("balance_rp", 0))
	var pending := int(nxt.get("pending_rent_rp", 0))
	var due_rp := pending if pending > 0 else rent_rp
	if pay_now:
		if bal < due_rp:
			return {"ok": false, "reason": "insufficient_funds", "due_rp": due_rp, "save": save}
		nxt["balance_rp"] = bal - due_rp
		nxt["pending_rent_rp"] = 0
		nxt["last_rent_day"] = day
		return {"ok": true, "paid": due_rp, "save": nxt}
	var capped_due := mini(150000, due_rp + 15000)
	var actual_fee := maxi(0, capped_due - due_rp)
	nxt["pending_rent_rp"] = capped_due
	nxt["last_rent_day"] = day
	return {"ok": true, "paid": 0, "late_fee_rp": actual_fee, "due_rp": capped_due, "save": nxt}

static func get_max_energy(save: Dictionary) -> int:
	var total := 100
	var ups: Array = save.get("unlocked_kos_upgrades", [])
	for uid in ups:
		if KOS_UPGRADES.has(uid):
			total += int(KOS_UPGRADES[uid]["energy_bonus"])
	total += Certifications.get_energy_bonus(save)
	return total

static func get_mood_bonus(save: Dictionary) -> int:
	var bonus := 0
	var ups: Array = save.get("unlocked_kos_upgrades", [])
	for uid in ups:
		if KOS_UPGRADES.has(uid):
			bonus += int(KOS_UPGRADES[uid].get("mood_bonus", 0))
	bonus += WishlistStory.get_wishlist_mood_bonus(save)
	return bonus

static func get_shift_starting_mood(save: Dictionary) -> int:
	return clampi(int(save.get("mood", 60)) + get_mood_bonus(save), 35, 100)

static func get_level_tip_bonus(xp: int) -> float:
	return minf(0.32, float(maxi(0, level_from_xp(xp) - 1)) * 0.04)

static func get_max_boosts_for_save(save: Dictionary) -> int:
	var sk: Dictionary = save.get("skill_xp", {})
	return 4 if skill_level_from_xp(int(sk.get("sweeping", 0))) >= 3 else ChoreEngine.MAX_TAP_BOOSTS_PER_CHORE

static func get_boost_seconds_for_save(save: Dictionary) -> float:
	var sk: Dictionary = save.get("skill_xp", {})
	return 0.85 if skill_level_from_xp(int(sk.get("tidiness", 0))) >= 3 else ChoreEngine.TAP_BOOST_SECONDS

static func get_tip_bonus_multiplier(save: Dictionary) -> float:
	var bonus := 1.0 + get_level_tip_bonus(int(save.get("xp", 0)))
	var sk: Dictionary = save.get("skill_xp", {})
	if skill_level_from_xp(int(sk.get("laundry", 0))) >= 3:
		bonus += 0.10
	var ups: Array = save.get("unlocked_kos_upgrades", [])
	for uid in ups:
		if KOS_UPGRADES.has(uid):
			bonus += float(KOS_UPGRADES[uid]["tip_bonus_pct"])
	bonus += Certifications.get_tip_bonus_pct(save)
	return bonus

static func buy_kos_upgrade(save: Dictionary, upgrade_id: String) -> Dictionary:
	if not KOS_UPGRADES.has(upgrade_id):
		return {"ok": false, "reason": "unknown_upgrade", "save": save}
	var ups: Array = save.get("unlocked_kos_upgrades", [])
	if upgrade_id in ups:
		return {"ok": false, "reason": "already_owned", "save": save}
	var cost := int(KOS_UPGRADES[upgrade_id]["cost_rp"])
	var bal := int(save.get("balance_rp", 0))
	if bal < cost:
		return {"ok": false, "reason": "insufficient_funds", "save": save}
	var nxt := save.duplicate(true)
	nxt["balance_rp"] = bal - cost
	var nxt_ups: Array = nxt.get("unlocked_kos_upgrades", [])
	nxt_ups.append(upgrade_id)
	nxt["unlocked_kos_upgrades"] = nxt_ups
	return {"ok": true, "reason": "", "save": nxt}

static func equip_outfit(save: Dictionary, outfit_id: String, color_hex: String) -> Dictionary:
	var xp := int(save.get("xp", 0))
	if not CareerTiers.can_equip_outfit(outfit_id, xp):
		return {"ok": false, "reason": "outfit_locked", "save": save}
	if not Color.html_is_valid(color_hex):
		return {"ok": false, "reason": "invalid_color", "save": save}
	var nxt := save.duplicate(true)
	nxt["equipped_outfit_id"] = outfit_id
	nxt["outfit_color_hex"] = color_hex
	return {"ok": true, "reason": "", "save": nxt}

static func select_job_tier(save: Dictionary, tier_id: String, enforce_challenges: bool = false) -> Dictionary:
	var xp := int(save.get("xp", 0))
	if enforce_challenges:
		if not CareerTiers.can_promote_to_tier(tier_id, save):
			return {"ok": false, "reason": "challenge_or_tier_locked", "save": save}
	else:
		if not CareerTiers.can_access_tier(tier_id, xp):
			return {"ok": false, "reason": "tier_locked", "save": save}
	var profiles := MajikanProfiles.get_profiles_for_tier(tier_id)
	var prof_id := String(profiles[0]["id"]) if not profiles.is_empty() else "ibu_kos_melati"
	var nxt := save.duplicate(true)
	nxt["active_tier_id"] = tier_id
	nxt["active_profile_id"] = prof_id
	return {"ok": true, "reason": "", "save": nxt}

static func select_employer_profile(save: Dictionary, profile_id: String) -> Dictionary:
	var profile := MajikanProfiles.get_profile(profile_id)
	if profile.is_empty():
		return {"ok": false, "reason": "unknown_profile", "save": save}
	var tier_id := String(profile.get("tier_id", ""))
	if tier_id != String(save.get("active_tier_id", "kamar_kos")):
		return {"ok": false, "reason": "wrong_tier", "save": save}
	if not CareerTiers.can_access_tier(tier_id, int(save.get("xp", 0))):
		return {"ok": false, "reason": "tier_locked", "save": save}
	var nxt := save.duplicate(true)
	nxt["active_profile_id"] = String(profile.get("id", profile_id))
	return {"ok": true, "reason": "", "save": nxt}

static func evaluate_shift_quality_challenges(save_dict: Dictionary, shift_result: Dictionary) -> Dictionary:
	var updated := save_dict.duplicate(true)
	var aborted := bool(shift_result.get("aborted", false))
	var fired := bool(shift_result.get("fired", false))
	var penalties := int(shift_result.get("penalties_rp", 0))
	var mood := int(shift_result.get("final_mood", 65))

	if not aborted and not fired:
		if penalties == 0:
			updated["perfect_shifts_count"] = int(updated.get("perfect_shifts_count", 0)) + 1
		var stars := trust_to_star_count(mood)
		if stars >= 5:
			updated["five_star_streak"] = int(updated.get("five_star_streak", 0)) + 1
		else:
			updated["five_star_streak"] = 0
	elif fired:
		updated["five_star_streak"] = 0

	var unlocked_chs: Array = updated.get("unlocked_challenges", []).duplicate()
	for t in CareerTiers.TIERS:
		var ch_id := String(t.get("challenge_id", "none"))
		if ch_id != "none" and not (ch_id in unlocked_chs):
			if CareerTiers.is_challenge_met(t["id"], updated):
				unlocked_chs.append(ch_id)
	updated["unlocked_challenges"] = unlocked_chs
	return updated

static func settle_shift(save: Dictionary, shift: Dictionary, call_state: Dictionary) -> Dictionary:
	if bool(shift.get("settled", false)):
		return {"ok": false, "reason": "already_settled", "save": save, "shift": shift, "payout_rp": 0, "xp_gained": 0}

	var is_fired := bool(call_state.get("fired", false))
	var done_count: int = (shift.get("completed_ids", []) as Array).size()
	var total_count := maxi(1, (shift.get("assigned_ids", []) as Array).size())

	# 0-chore instant-exit guard (only treated as free abort when not fired!)
	if done_count == 0 and not is_fired:
		var aborted_shift := shift.duplicate(true)
		aborted_shift["settled"] = true
		return {
			"ok": true,
			"aborted": true,
			"reason": "no_chores_done",
			"payout_rp": 0,
			"xp_gained": 0,
			"fired": false,
			"save": save.duplicate(true),
			"shift": aborted_shift,
		}

	var chore_rp := maxi(0, int(shift.get("earned_rp", 0)))
	var raw_contract := 0 if is_fired else MajikanCall.final_payout_rp(call_state)
	var completion_ratio := clampf(float(done_count) / float(total_count), 0.0, 1.0)
	var prorated_contract := int(round(float(raw_contract) * completion_ratio))
	var tip_mult := 1.0 if is_fired else get_tip_bonus_multiplier(save)
	var shift_mood := int(call_state.get("mood", 60))
	if not is_fired and shift_mood >= 80:
		tip_mult += 0.15
	var adjusted_contract := int(round(float(prorated_contract) * tip_mult))
	var total_payout := 0 if is_fired else maxi(0, chore_rp + adjusted_contract)

	var raw_xp := maxi(0, int(shift.get("xp_earned", 0)))
	var xp_gained := 0 if is_fired else raw_xp

	var tier := CareerTiers.get_tier(String(save.get("active_tier_id", "kamar_kos")))
	var cur_day := maxi(1, int(save.get("day", 1)))
	var cycle_day := ((cur_day - 1) % 30) + 1
	var is_ramadhan := (cycle_day >= 10 and cycle_day <= 15)
	var sk_pre: Dictionary = save.get("skill_xp", {})
	var cook_free_meal := skill_level_from_xp(int(sk_pre.get("cooking", 0))) >= 3
	var meal_cost := 0
	if not is_fired and not is_ramadhan and not cook_free_meal and not bool(tier.get("live_in_room_provided", false)) and cur_day >= 3 and (int(save.get("balance_rp", 0)) + total_payout) >= 15000:
		meal_cost = 8000

	var nxt_save := save.duplicate(true)
	nxt_save["balance_rp"] = maxi(0, int(nxt_save.get("balance_rp", 0)) + total_payout - meal_cost)
	nxt_save["total_earnings_rp"] = int(nxt_save.get("total_earnings_rp", 0)) + total_payout
	nxt_save["xp"] = int(nxt_save.get("xp", 0)) + xp_gained
	nxt_save["day"] = cur_day + 1
	nxt_save["completed_shifts"] = int(nxt_save.get("completed_shifts", 0)) + (0 if is_fired else 1)
	if not is_fired:
		nxt_save["cycle_shifts_worked"] = int(nxt_save.get("cycle_shifts_worked", 0)) + 1
		nxt_save["rest_only_streak"] = 0
	nxt_save["fired_count"] = int(nxt_save.get("fired_count", 0)) + (1 if is_fired else 0)
	nxt_save["mood"] = clampi(maxi(25, shift_mood - 15) if is_fired else maxi(45, shift_mood), 25, 100)
	var max_e := get_max_energy(nxt_save)
	nxt_save["energy"] = clampi(int(shift.get("energy", max_e)), 0, max_e)
	nxt_save["worked_since_sleep"] = true
	nxt_save["game_minutes"] = clampi(int(nxt_save.get("game_minutes", 360)) + 240, 270, 1320)

	var sk: Dictionary = nxt_save.get("skill_xp", {})
	var earned_sk: Dictionary = shift.get("skill_xp_earned", {})
	for k in SKILL_KEYS:
		var gain := 0 if is_fired else int(earned_sk.get(k, 0))
		sk[k] = int(sk.get(k, 0)) + gain
	nxt_save["skill_xp"] = sk

	var nxt_shift := shift.duplicate(true)
	nxt_shift["settled"] = true

	return {
		"ok": true,
		"aborted": false,
		"reason": "",
		"payout_rp": total_payout,
		"meal_cost_rp": meal_cost,
		"xp_gained": xp_gained,
		"fired": is_fired,
		"save": nxt_save,
		"shift": nxt_shift,
	}

const SUPPLY_SHOP_ITEMS := {
	"kopi_tubruk": {
		"id": "kopi_tubruk",
		"cost_rp": 12000,
		"energy_gain": 22,
		"mood_gain": 8,
		"label_id": "Kopi Tubruk Hangat",
		"label_en": "Hot Village Coffee",
		"desc_id": "+22 Energi, +8% Semangat saat paket tiba.",
		"desc_en": "+22 Energy, +8% Mood on delivery.",
	},
	"vitamin_energi": {
		"id": "vitamin_energi",
		"cost_rp": 22000,
		"energy_gain": 40,
		"mood_gain": 12,
		"label_id": "Jamu & Vitamin Stamina",
		"label_en": "Herbal Stamina Pack",
		"desc_id": "+40 Energi, +12% Semangat untuk shift padat.",
		"desc_en": "+40 Energy, +12% Mood for busy shifts.",
	},
	"detergen_wangi": {
		"id": "detergen_wangi",
		"cost_rp": 18000,
		"energy_gain": 10,
		"mood_gain": 15,
		"label_id": "Pewangi & Detergen Premium",
		"label_en": "Floral Laundry Kit",
		"desc_id": "+15% Semangat & +10 Energi setelah kerja.",
		"desc_en": "+15% Mood & +10 Energy after chores.",
	},
	"paket_sembako": {
		"id": "paket_sembako",
		"cost_rp": 35000,
		"energy_gain": 55,
		"mood_gain": 20,
		"label_id": "Paket Makan & Lauk Kos",
		"label_en": "Meal & Pantry Box",
		"desc_id": "+55 Energi & +20% Semangat penuh nutrisi.",
		"desc_en": "+55 Energy & +20% Mood full meal pack.",
	},
	"teh_hangat": {
		"id": "teh_hangat",
		"cost_rp": 6000,
		"energy_gain": 12,
		"mood_gain": 6,
		"label_id": "Teh Melati Hangat",
		"label_en": "Warm Jasmine Tea",
		"desc_id": "Secangkir teh hangat untuk menenangkan pikiran.",
		"desc_en": "A warm cup of tea to settle the mind.",
	},
	"roti_bakar": {
		"id": "roti_bakar",
		"cost_rp": 9000,
		"energy_gain": 16,
		"mood_gain": 6,
		"label_id": "Roti Bakar Margarin",
		"label_en": "Buttered Toast",
		"desc_id": "Roti bakar hangat dengan wangi margarin.",
		"desc_en": "Warm toast with the scent of margarine.",
	},
	"pisang": {
		"id": "pisang",
		"cost_rp": 7500,
		"energy_gain": 15,
		"mood_gain": 5,
		"label_id": "Sisir Pisang",
		"label_en": "Bunch of Bananas",
		"desc_id": "Pisang matang untuk bekal cepat.",
		"desc_en": "Ripe bananas for a quick snack.",
	},
	"telur_rebus": {
		"id": "telur_rebus",
		"cost_rp": 10000,
		"energy_gain": 20,
		"mood_gain": 6,
		"label_id": "Telur Rebus",
		"label_en": "Boiled Eggs",
		"desc_id": "Telur rebus sederhana, mengenyangkan.",
		"desc_en": "Simple, filling boiled eggs.",
	},
	"nasi_ayam": {
		"id": "nasi_ayam",
		"cost_rp": 26000,
		"energy_gain": 46,
		"mood_gain": 14,
		"label_id": "Nasi Ayam Kampung",
		"label_en": "Free-Range Chicken Rice",
		"desc_id": "Nasi hangat dengan ayam kampung dan sambal.",
		"desc_en": "Warm rice with free-range chicken and sambal.",
	},
	"soto_kampung": {
		"id": "soto_kampung",
		"cost_rp": 24000,
		"energy_gain": 40,
		"mood_gain": 12,
		"label_id": "Soto Kampung",
		"label_en": "Village Soto",
		"desc_id": "Kuah soto gurih untuk hari yang panjang.",
		"desc_en": "A savory soto broth for a long day.",
	},
	"es_kelapa": {
		"id": "es_kelapa",
		"cost_rp": 13000,
		"energy_gain": 18,
		"mood_gain": 12,
		"label_id": "Es Kelapa Muda",
		"label_en": "Young Coconut Cooler",
		"desc_id": "Segar dan manis alami.",
		"desc_en": "Fresh, with natural sweetness.",
	},
	"kopi_susu_botol": {
		"id": "kopi_susu_botol",
		"cost_rp": 11000,
		"energy_gain": 21,
		"mood_gain": 8,
		"label_id": "Kopi Susu Botol",
		"label_en": "Bottled Milk Coffee",
		"desc_id": "Kopi susu dingin untuk menambah semangat.",
		"desc_en": "Chilled milk coffee to lift your spirits.",
	},
	"teh_kotak": {
		"id": "teh_kotak",
		"cost_rp": 8000,
		"energy_gain": 15,
		"mood_gain": 6,
		"label_id": "Teh Kotak",
		"label_en": "Boxed Tea",
		"desc_id": "Teh manis praktis untuk dibawa bekerja.",
		"desc_en": "A handy sweet tea for work.",
	},
	"air_jahe": {
		"id": "air_jahe",
		"cost_rp": 9000,
		"energy_gain": 17,
		"mood_gain": 8,
		"label_id": "Air Jahe Hangat",
		"label_en": "Warm Ginger Drink",
		"desc_id": "Jahe hangat yang menghangatkan badan.",
		"desc_en": "Warm ginger that chases away the chill.",
	},
	"bubur_kacang": {
		"id": "bubur_kacang",
		"cost_rp": 12000,
		"energy_gain": 24,
		"mood_gain": 9,
		"label_id": "Bubur Kacang Hijau",
		"label_en": "Mung Bean Porridge",
		"desc_id": "Manis, lembut, dan mengenyangkan.",
		"desc_en": "Sweet, soft and filling.",
	},
	"buah_potong": {
		"id": "buah_potong",
		"cost_rp": 16000,
		"energy_gain": 20,
		"mood_gain": 12,
		"label_id": "Buah Potong Segar",
		"label_en": "Fresh Cut Fruit",
		"desc_id": "Potongan buah segar untuk tubuh yang lelah.",
		"desc_en": "Fresh fruit for a tired body.",
	},
	"suplemen_vitamin": {
		"id": "suplemen_vitamin",
		"cost_rp": 27000,
		"energy_gain": 35,
		"mood_gain": 16,
		"label_id": "Paket Vitamin Harian",
		"label_en": "Daily Vitamin Pack",
		"desc_id": "Vitamin lengkap untuk minggu yang padat.",
		"desc_en": "Complete vitamins for a busy week.",
	},
	"jamu_kunyit": {
		"id": "jamu_kunyit",
		"cost_rp": 14000,
		"energy_gain": 16,
		"mood_gain": 12,
		"label_id": "Jamu Kunyit Asam",
		"label_en": "Turmeric Tamarind Tonic",
		"desc_id": "Jamu segar khas kampung.",
		"desc_en": "A fresh village-style herbal tonic.",
	},
	"sabun_mandi": {
		"id": "sabun_mandi",
		"cost_rp": 14000,
		"energy_gain": 0,
		"mood_gain": 12,
		"label_id": "Sabun Mandi Wangi",
		"label_en": "Fragrant Body Wash",
		"desc_id": "Mandi air hangat dan sabun wangi memulihkan tenaga.",
		"desc_en": "A warm shower and fragrant soap restore your energy.",
	},
	"sampo": {
		"id": "sampo",
		"cost_rp": 16000,
		"energy_gain": 0,
		"mood_gain": 14,
		"label_id": "Sampo Daun Mint",
		"label_en": "Mint Leaf Shampoo",
		"desc_id": "Rambut bersih, kepala terasa ringan.",
		"desc_en": "Clean hair and a lighter, refreshed head.",
	},
	"pasta_gigi": {
		"id": "pasta_gigi",
		"cost_rp": 12000,
		"energy_gain": 0,
		"mood_gain": 10,
		"label_id": "Pasta Gigi Herbal",
		"label_en": "Herbal Toothpaste",
		"desc_id": "Senyum segar di awal dan akhir hari.",
		"desc_en": "A fresh smile to start and end the day.",
	},
	"pewangi_ruangan": {
		"id": "pewangi_ruangan",
		"cost_rp": 15000,
		"energy_gain": 0,
		"mood_gain": 15,
		"label_id": "Pewangi Ruangan",
		"label_en": "Room Freshener",
		"desc_id": "Wangi melati untuk kamar yang nyaman.",
		"desc_en": "Jasmine scent for a comfortable room.",
	},
	"pembersih_kaca": {
		"id": "pembersih_kaca",
		"cost_rp": 17000,
		"energy_gain": 0,
		"mood_gain": 16,
		"label_id": "Pembersih Kaca",
		"label_en": "Glass Cleaner",
		"desc_id": "Jendela bening membuat kamar terasa lapang.",
		"desc_en": "Clear windows make the room feel lighter.",
	},
	"bantal_baru": {
		"id": "bantal_baru",
		"cost_rp": 45000,
		"energy_gain": 0,
		"mood_gain": 28,
		"label_id": "Bantal Baru",
		"label_en": "New Pillow",
		"desc_id": "Tidur lebih nyenyak setelah seharian bekerja.",
		"desc_en": "Sleep more soundly after a long working day.",
	},
	"lampu_meja": {
		"id": "lampu_meja",
		"cost_rp": 50000,
		"energy_gain": 0,
		"mood_gain": 24,
		"label_id": "Lampu Meja Hangat",
		"label_en": "Warm Desk Lamp",
		"desc_id": "Cahaya lembut untuk malam yang tenang.",
		"desc_en": "Soft light for a quiet evening.",
	},
}

const MAX_KASBON_DEBT_RP := 100000

static func preview_balance_after(save: Dictionary, cost_rp: int) -> Dictionary:
	var bal := int(save.get("balance_rp", 0))
	var cost := maxi(0, cost_rp)
	return {
		"can_afford": bal >= cost,
		"balance_before": bal,
		"cost_rp": cost,
		"balance_after": bal - cost,
	}

static func checkout_supply_cart(save: Dictionary, cart: Dictionary) -> Dictionary:
	if cart.is_empty():
		return {"ok": false, "reason": "empty_cart", "save": save}
	var total_cost := 0
	var items_summary: Array = []
	var total_qty := 0
	for raw_k in cart.keys():
		var item_id := String(raw_k)
		if not SUPPLY_SHOP_ITEMS.has(item_id):
			return {"ok": false, "reason": "unknown_item", "save": save}
		var raw_q: Variant = cart[raw_k]
		if typeof(raw_q) != TYPE_INT and typeof(raw_q) != TYPE_FLOAT:
			return {"ok": false, "reason": "invalid_qty", "save": save}
		var qty := int(raw_q)
		if qty <= 0 or qty > 20:
			return {"ok": false, "reason": "invalid_qty", "save": save}
		var item: Dictionary = SUPPLY_SHOP_ITEMS[item_id]
		total_cost += int(item["cost_rp"]) * qty
		total_qty += qty
		items_summary.append({"id": item_id, "qty": qty})
	if total_qty <= 0 or total_cost <= 0:
		return {"ok": false, "reason": "empty_cart", "save": save}
	var bal := int(save.get("balance_rp", 0))
	if bal < total_cost:
		return {"ok": false, "reason": "insufficient_funds", "save": save}
	var nxt := save.duplicate(true)
	nxt["balance_rp"] = bal - total_cost
	var orders: Array = nxt.get("courier_orders", []).duplicate(true)
	var first_id := String(items_summary[0]["id"])
	var first_item: Dictionary = SUPPLY_SHOP_ITEMS[first_id]
	var oid := "ord_%d_%d" % [int(nxt.get("day", 1)), orders.size() + 1 + int(nxt.get("game_minutes", 360))]
	orders.append({
		"id": oid,
		"items": items_summary,
		"remaining_s": 16.0,
		"total_cost_rp": total_cost,
		"label_id": String(first_item["label_id"]) if items_summary.size() == 1 else ("Paket Belanja (%d item)" % total_qty),
		"label_en": String(first_item["label_en"]) if items_summary.size() == 1 else ("Supply Pack (%d items)" % total_qty),
	})
	nxt["courier_orders"] = orders
	return {"ok": true, "order_id": oid, "total_cost_rp": total_cost, "save": nxt}

static func tick_courier_orders(save: Dictionary, dt: float) -> Dictionary:
	var orders: Array = save.get("courier_orders", [])
	if orders.is_empty():
		return save
	var nxt := save.duplicate(true)
	var nxt_orders: Array = nxt.get("courier_orders", [])
	for o in nxt_orders:
		if typeof(o) == TYPE_DICTIONARY:
			o["remaining_s"] = maxf(0.0, float(o.get("remaining_s", 0.0)) - maxf(0.0, dt))
	nxt["courier_orders"] = nxt_orders
	return nxt

static func claim_courier_delivery(save: Dictionary, order_id: String) -> Dictionary:
	var orders: Array = save.get("courier_orders", [])
	var idx := -1
	for i in range(orders.size()):
		if typeof(orders[i]) == TYPE_DICTIONARY and String(orders[i].get("id", "")) == order_id:
			idx = i
			break
	if idx < 0:
		return {"ok": false, "reason": "order_not_found", "save": save}
	var ord: Dictionary = orders[idx]
	if float(ord.get("remaining_s", 0.0)) > 0.01:
		return {"ok": false, "reason": "in_transit", "save": save}
	var nxt := save.duplicate(true)
	var nxt_orders: Array = nxt.get("courier_orders", []).duplicate(true)
	nxt_orders.remove_at(idx)
	nxt["courier_orders"] = nxt_orders
	var e_gain := 0
	var m_gain := 0
	for entry in ord.get("items", []):
		if typeof(entry) == TYPE_DICTIONARY:
			var it_id := String(entry.get("id", ""))
			var qty := maxi(1, int(entry.get("qty", 1)))
			if SUPPLY_SHOP_ITEMS.has(it_id):
				e_gain += int(SUPPLY_SHOP_ITEMS[it_id]["energy_gain"]) * qty
				m_gain += int(SUPPLY_SHOP_ITEMS[it_id]["mood_gain"]) * qty
	var max_e := get_max_energy(nxt)
	nxt["energy"] = clampi(int(nxt.get("energy", max_e)) + e_gain, 0, max_e)
	nxt["mood"] = clampi(int(nxt.get("mood", 65)) + m_gain, 0, 100)
	return {"ok": true, "energy_gain": e_gain, "mood_gain": m_gain, "save": nxt}

static func get_unpaid_kasbon_total(save: Dictionary) -> int:
	var tot := 0
	for row in save.get("debt_book", []):
		if typeof(row) == TYPE_DICTIONARY and not bool(row.get("paid", false)):
			tot += maxi(0, int(row.get("amount_rp", 0)))
	return tot

static func record_kasbon(save: Dictionary, who: String, amount_rp: int) -> Dictionary:
	if amount_rp <= 0:
		return {"ok": false, "reason": "invalid_amount", "save": save}
	var cur_unpaid := get_unpaid_kasbon_total(save)
	if cur_unpaid + amount_rp > MAX_KASBON_DEBT_RP:
		return {"ok": false, "reason": "debt_cap_exceeded", "save": save}
	var clean_who := who.strip_edges().left(32)
	if clean_who.is_empty():
		clean_who = "Warung Bu Tini"
	var nxt := save.duplicate(true)
	var book: Array = nxt.get("debt_book", []).duplicate(true)
	var did := "kb_%d_%d" % [int(nxt.get("day", 1)), book.size() + 1]
	book.append({
		"id": did,
		"who": clean_who,
		"amount_rp": amount_rp,
		"day": int(nxt.get("day", 1)),
		"paid": false,
	})
	nxt["debt_book"] = book
	nxt["balance_rp"] = int(nxt.get("balance_rp", 0)) + amount_rp
	return {"ok": true, "debt_id": did, "save": nxt}

static func pay_kasbon(save: Dictionary, debt_id: String) -> Dictionary:
	var book: Array = save.get("debt_book", [])
	var idx := -1
	for i in range(book.size()):
		if typeof(book[i]) == TYPE_DICTIONARY and String(book[i].get("id", "")) == debt_id:
			idx = i
			break
	if idx < 0:
		return {"ok": false, "reason": "not_found", "save": save}
	var row: Dictionary = book[idx]
	if bool(row.get("paid", false)):
		return {"ok": false, "reason": "already_paid", "save": save}
	var amt := maxi(0, int(row.get("amount_rp", 0)))
	var bal := int(save.get("balance_rp", 0))
	if bal < amt:
		return {"ok": false, "reason": "insufficient_funds", "save": save}
	var nxt := save.duplicate(true)
	var nxt_book: Array = nxt.get("debt_book", []).duplicate(true)
	nxt_book[idx]["paid"] = true
	nxt["debt_book"] = nxt_book
	nxt["balance_rp"] = bal - amt
	var cur_day := maxi(1, int(nxt.get("day", 1)))
	var xp_gain := 0
	if int(nxt.get("kasbon_xp_day", 0)) < cur_day:
		xp_gain = 8
		nxt["kasbon_xp_day"] = cur_day
		nxt["xp"] = int(nxt.get("xp", 0)) + xp_gain
	return {"ok": true, "amount_rp": amt, "xp_gained": xp_gain, "save": nxt}

static func get_spotlight_tutorial_steps(locale: String = "id") -> Array:
	var en := (locale == "en")
	return [
		{
			"step": 0,
			"target": "shift",
			"title": "Start Shift" if en else "Mulai Shift",
			"text": "Tap Start Shift (or step outside) to help an employer's home and earn daily pay!" if en else "Ketuk Mulai Shift (atau keluar kamar) untuk bantu rumah majikan dan terima gaji harian!",
		},
		{
			"step": 1,
			"target": "tasks",
			"title": "Tasks & Progress" if en else "Daftar Tugas",
			"text": "This is your Task List: tap to expand chores, rewards, and tips while working." if en else "Ini daftar Tugasmu: ketuk untuk melihat rincian pekerjaan dan bonus hadiahnya.",
		},
		{
			"step": 2,
			"target": "phone",
			"title": "Sari's Phone (HP)" if en else "HP Sari",
			"text": "Open your Phone for Bank Desaku transfers, Supply Shop, and Messages." if en else "Buka HP untuk kirim uang di Bank Desaku, belanja perlengkapan, dan cek pesan.",
		},
		{
			"step": 3,
			"target": "upgrade",
			"title": "Upgrade Room" if en else "Upgrade Kamar",
			"text": "Upgrade your kos room to boost max Energy, Mood, and daily tips!" if en else "Upgrade kamar kos untuk menambah Energi maksimal, Semangat, dan tip harian!",
		},
	]

static func get_phone_layout_mode(viewport_size: Vector2) -> String:
	if viewport_size.y <= 500.0 and viewport_size.x > viewport_size.y:
		return "landscape"
	return "portrait"

const COLOR_LABELS := {
	"#4E7D63": {"id": "Hijau Batik", "en": "Batik Sage"},
	"#C9855E": {"id": "Koral Hangat", "en": "Warm Coral"},
	"#5A6D8C": {"id": "Biru Denim", "en": "Denim Blue"},
	"#D6C5A9": {"id": "Krem Katun", "en": "Cotton Cream"},
	"#8C4A5E": {"id": "Marun", "en": "Maroon"},
	"#237A75": {"id": "Toska Rapi", "en": "Neat Teal"},
	"#3E6B89": {"id": "Biru Langit", "en": "Sky Slate"},
	"#7B4F6D": {"id": "Ungu Plum", "en": "Plum"},
	"#A86444": {"id": "Cokelat Bata", "en": "Terracotta"},
	"#1E3442": {"id": "Dongker Elite", "en": "Elite Navy"},
	"#59382C": {"id": "Cokelat Kopi", "en": "Espresso"},
	"#2C4A3B": {"id": "Hijau Zamrud", "en": "Forest Emerald"},
	"#4A3E63": {"id": "Ungu Royal", "en": "Royal Indigo"},
}

static func get_color_label(hex: String, locale: String = "id") -> String:
	var key := hex.strip_edges().to_upper()
	if COLOR_LABELS.has(key):
		var d: Dictionary = COLOR_LABELS[key]
		return String(d.get("en" if locale == "en" else "id", key))
	return "Warna Khusus" if locale != "en" else "Custom Color"
