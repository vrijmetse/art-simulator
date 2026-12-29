class_name ArtSaveStore
extends RefCounted

const CareerTiers := preload("res://src/core/career_tiers.gd")
const Progression := preload("res://src/core/progression.gd")
const SettingsStore := preload("res://src/core/settings_store.gd")
const WishlistStory := preload("res://src/core/wishlist_story.gd")
const Retention := preload("res://src/core/retention.gd")
const HouseholdClues := preload("res://src/core/household_clues.gd")
const HouseholdDilemmas := preload("res://src/core/household_dilemmas.gd")
const KosDecor := preload("res://src/core/kos_decor.gd")
const AgencyOps := preload("res://src/core/agency_ops.gd")
const HomeActivities := preload("res://src/core/home_activities.gd")
const Certifications := preload("res://src/core/certifications.gd")
const VillageLetters := preload("res://src/core/village_letters.gd")

const DEFAULT_PATH := "user://save_v1.json"
const SLOT_COUNT := 3

static func get_slot_path(slot: int) -> String:
	var s := clampi(slot, 1, SLOT_COUNT)
	if s == 1:
		return DEFAULT_PATH
	return "user://save_slot_%d.json" % s

static func _safe_int(val: Variant, fallback: int, min_val: int = 0) -> int:
	var t := typeof(val)
	if t == TYPE_INT:
		return maxi(min_val, int(val))
	if t == TYPE_FLOAT:
		var f := float(val)
		if is_finite(f):
			return maxi(min_val, int(f))
	if t == TYPE_STRING:
		var s := String(val).strip_edges()
		if s.is_valid_int():
			return maxi(min_val, s.to_int())
	return fallback

static func sanitize(raw: Variant) -> Dictionary:
	var clean := Progression.create_player_save()
	if typeof(raw) != TYPE_DICTIONARY:
		return clean
	var d: Dictionary = raw

	clean["day"] = _safe_int(d.get("day", 1), 1, 1)
	clean["balance_rp"] = _safe_int(d.get("balance_rp", 0), 0, 0)
	clean["xp"] = _safe_int(d.get("xp", 0), 0, 0)
	clean["completed_shifts"] = _safe_int(d.get("completed_shifts", 0), 0, 0)
	clean["fired_count"] = _safe_int(d.get("fired_count", 0), 0, 0)
	clean["total_earnings_rp"] = _safe_int(d.get("total_earnings_rp", 0), 0, 0)

	var loc := String(d.get("locale", "id"))
	clean["locale"] = "en" if loc == "en" else "id"

	clean["onboarding_done"] = bool(d.get("onboarding_done", false))
	var raw_name := String(d.get("player_name", "Mbak Sari")).strip_edges().left(24)
	clean["player_name"] = "Mbak Sari" if raw_name.is_empty() else raw_name
	var raw_style := String(d.get("starter_style", "cepol"))
	clean["starter_style"] = "hijab" if raw_style == "hijab" else "cepol"
	var raw_skin := String(d.get("skin_hex", "#CA8E5E"))
	if raw_skin == "#B87A4B" or raw_skin == "#C68B59":
		raw_skin = "#CA8E5E"
	elif raw_skin == "#D49E72":
		raw_skin = "#EBB894"
	elif raw_skin == "#8F5733":
		raw_skin = "#A86C42"
	clean["skin_hex"] = raw_skin if Color.html_is_valid(raw_skin) else "#CA8E5E"
	clean["last_rent_day"] = _safe_int(d.get("last_rent_day", 0), 0, 0)
	clean["pending_rent_rp"] = _safe_int(d.get("pending_rent_rp", 0), 0, 0)
	clean["mood"] = clampi(_safe_int(d.get("mood", 65), 65, 0), 0, 100)
	var clean_chatted := {}
	var raw_chatted: Variant = d.get("chatted_dates", {})
	if typeof(raw_chatted) == TYPE_DICTIONARY:
		for raw_ck in (raw_chatted as Dictionary).keys():
			var ck := String(raw_ck)
			var cv: Variant = (raw_chatted as Dictionary)[raw_ck]
			if typeof(cv) == TYPE_STRING and not ck.is_empty():
				clean_chatted[ck] = String(cv).left(32)
	clean["chatted_dates"] = clean_chatted

	var xp := int(clean["xp"])
	var req_tier := String(d.get("active_tier_id", "kamar_kos"))
	if CareerTiers.can_access_tier(req_tier, xp):
		var sel := Progression.select_job_tier(clean, req_tier)
		clean = sel["save"]
	else:
		var fallback_tier := CareerTiers.get_active_tier(0)
		clean["active_tier_id"] = String(fallback_tier["id"])

	var req_outfit := String(d.get("equipped_outfit_id", "starter_kasual"))
	if CareerTiers.can_equip_outfit(req_outfit, xp):
		clean["equipped_outfit_id"] = req_outfit
	else:
		clean["equipped_outfit_id"] = "starter_kasual"

	var req_color := String(d.get("outfit_color_hex", "#4E7D63"))
	clean["outfit_color_hex"] = req_color if Color.html_is_valid(req_color) else "#4E7D63"

	var valid_ups: Array = []
	var raw_ups: Variant = d.get("unlocked_kos_upgrades", [])
	if typeof(raw_ups) == TYPE_ARRAY:
		for uid in raw_ups:
			var s_uid := String(uid)
			if Progression.KOS_UPGRADES.has(s_uid) and not (s_uid in valid_ups):
				valid_ups.append(s_uid)
	clean["unlocked_kos_upgrades"] = valid_ups

	var clean_sk: Dictionary = clean["skill_xp"]
	var raw_sk: Variant = d.get("skill_xp", {})
	if typeof(raw_sk) == TYPE_DICTIONARY:
		for k in Progression.SKILL_KEYS:
			clean_sk[k] = _safe_int(raw_sk.get(k, 0), 0, 0)
	clean["skill_xp"] = clean_sk
	var clean_practice_ids: Array = []
	var clean_practice_date := ""
	var raw_practice: Variant = d.get("practice_log", {})
	if typeof(raw_practice) == TYPE_DICTIONARY:
		var practice_d: Dictionary = raw_practice
		clean_practice_date = String(practice_d.get("date", "")).left(10)
		var raw_practice_ids: Variant = practice_d.get("ids", [])
		if typeof(raw_practice_ids) == TYPE_ARRAY:
			for raw_pid in raw_practice_ids:
				var pid := String(raw_pid)
				if HomeActivities.ACTIVITIES.has(pid) and not (pid in clean_practice_ids):
					clean_practice_ids.append(pid)
	if clean_practice_ids.is_empty():
		clean["practice_log"] = {}
	else:
		clean["practice_log"] = {"date": clean_practice_date, "ids": clean_practice_ids}

	clean["gfx_quality"] = SettingsStore.sanitize_gfx_quality(d.get("gfx_quality", "high"))
	clean["ui_scale"] = SettingsStore.sanitize_ui_scale(d.get("ui_scale", "100"))
	clean["weather_fx"] = bool(d.get("weather_fx", true))
	clean["muted"] = bool(d.get("muted", false))
	clean["bgm_enabled"] = bool(d.get("bgm_enabled", true))
	clean["reduce_motion"] = bool(d.get("reduce_motion", false))
	clean["read_aloud"] = bool(d.get("read_aloud", false))

	var valid_wish: Array = []
	var raw_wish: Variant = d.get("unlocked_wishlist", [])
	if typeof(raw_wish) == TYPE_ARRAY:
		for wid in raw_wish:
			var s_wid := String(wid)
			if WishlistStory.WISHLIST_ITEMS.has(s_wid) and not (s_wid in valid_wish):
				valid_wish.append(s_wid)
	clean["unlocked_wishlist"] = valid_wish

	var valid_inv: Array = []
	var raw_inv: Variant = d.get("unlocked_investments", [])
	if typeof(raw_inv) == TYPE_ARRAY:
		for iid in raw_inv:
			var s_iid := String(iid)
			if WishlistStory.FUTURE_INVESTMENTS.has(s_iid) and not (s_iid in valid_inv):
				valid_inv.append(s_iid)
	clean["unlocked_investments"] = valid_inv

	var valid_clues: Array = []
	var raw_clues: Variant = d.get("unlocked_clues", [])
	if typeof(raw_clues) == TYPE_ARRAY:
		for clid in raw_clues:
			var s_clid := String(clid)
			if HouseholdClues.CLUES.has(s_clid) and not (s_clid in valid_clues):
				valid_clues.append(s_clid)
	clean["unlocked_clues"] = valid_clues

	var valid_dil: Array = []
	var raw_dil: Variant = d.get("resolved_dilemmas", [])
	if typeof(raw_dil) == TYPE_ARRAY:
		for did in raw_dil:
			var s_did := String(did)
			if HouseholdDilemmas.DILEMMAS.has(s_did) and not (s_did in valid_dil):
				valid_dil.append(s_did)
	clean["resolved_dilemmas"] = valid_dil

	var valid_dec: Array = []
	var raw_dec: Variant = d.get("unlocked_decor", [])
	if typeof(raw_dec) == TYPE_ARRAY:
		for did in raw_dec:
			var s_did := String(did)
			if KosDecor.DECOR_ITEMS.has(s_did) and not (s_did in valid_dec):
				valid_dec.append(s_did)
	clean["unlocked_decor"] = valid_dec

	var valid_lay := {}
	var raw_lay: Variant = d.get("kos_decor_layout", {})
	if typeof(raw_lay) == TYPE_DICTIONARY:
		for did in valid_dec:
			var entry_v: Variant = (raw_lay as Dictionary).get(did, {})
			if typeof(entry_v) == TYPE_DICTIONARY:
				var sl := clampi(_safe_int((entry_v as Dictionary).get("slot", 0), 0, 0), 0, KosDecor.SLOTS.size() - 1)
				var rd := posmod(_safe_int((entry_v as Dictionary).get("rot_deg", 0), 0, 0), 360)
				valid_lay[did] = {"slot": sl, "rot_deg": rd}
	clean["kos_decor_layout"] = valid_lay

	var valid_ag: Array = []
	var raw_ag: Variant = d.get("hired_agency_arts", [])
	if typeof(raw_ag) == TYPE_ARRAY:
		for aid in raw_ag:
			var s_aid := String(aid)
			if AgencyOps.ROOKIE_POOL.has(s_aid) and not (s_aid in valid_ag):
				valid_ag.append(s_aid)
	clean["hired_agency_arts"] = valid_ag

	var valid_ch_ids := {}
	for ch in WishlistStory.get_all_story_chapters():
		valid_ch_ids[String(ch["id"])] = true
	valid_ch_ids[String(WishlistStory.STORY_EPILOGUE["id"])] = true
	var valid_seen: Array = []
	var raw_seen: Variant = d.get("seen_chapters", [])
	if typeof(raw_seen) == TYPE_ARRAY:
		for ch_id in raw_seen:
			var s_ch := String(ch_id)
			if valid_ch_ids.has(s_ch) and not (s_ch in valid_seen):
				valid_seen.append(s_ch)
	clean["seen_chapters"] = valid_seen
	var valid_choice_ids := {}
	for ch in WishlistStory.get_all_story_chapters():
		var ch_id := String(ch["id"])
		var ch_ids := {}
		for choice in WishlistStory.get_chapter_choices(ch_id):
			ch_ids[String(choice["id"])] = true
		valid_choice_ids[ch_id] = ch_ids
	var clean_choices := {}
	var raw_choices: Variant = d.get("chapter_choices", {})
	if typeof(raw_choices) == TYPE_DICTIONARY:
		for raw_ch_id in (raw_choices as Dictionary).keys():
			var ch_id := String(raw_ch_id)
			if not valid_choice_ids.has(ch_id):
				continue
			var choice_id := String((raw_choices as Dictionary)[raw_ch_id])
			if (valid_choice_ids[ch_id] as Dictionary).has(choice_id):
				clean_choices[ch_id] = choice_id
	clean["chapter_choices"] = clean_choices
	var clean_certs: Array = []
	var raw_certs: Variant = d.get("claimed_certifications", [])
	if typeof(raw_certs) == TYPE_ARRAY:
		for raw_cert in raw_certs:
			var cert_id := String(raw_cert)
			var valid_cert := false
			for cert in Certifications.CERTIFICATIONS:
				if String(cert.get("id", "")) == cert_id:
					valid_cert = true
					break
			if valid_cert and not (cert_id in clean_certs):
				clean_certs.append(cert_id)
	clean["claimed_certifications"] = clean_certs

	if d.has("tutorial_step"):
		clean["tutorial_step"] = clampi(_safe_int(d.get("tutorial_step", 0), 0, 0), 0, 4)
	elif int(clean["completed_shifts"]) > 0:
		clean["tutorial_step"] = 4
	else:
		clean["tutorial_step"] = 0

	clean["login_streak"] = clampi(_safe_int(d.get("login_streak", 0), 0, 0), 0, 7)
	clean["last_login_date"] = String(d.get("last_login_date", "")).left(16)
	clean["streak_claimed_date"] = String(d.get("streak_claimed_date", "")).left(16)
	clean["board_day"] = clampi(_safe_int(d.get("board_day", 1), 1, 0), 1, 30)
	clean["board_cycles"] = maxi(0, _safe_int(d.get("board_cycles", 0), 0, 0))
	clean["board_claimed_date"] = String(d.get("board_claimed_date", "")).left(16)
	var raw_board_track := String(d.get("board_track", ""))
	clean["board_track"] = raw_board_track if (raw_board_track == "hemat" or raw_board_track == "tenang") else ""
	var raw_board_marks := String(d.get("board_marks", ""))
	var clean_board_marks := ""
	for mark_i in range(mini(raw_board_marks.length(), 30)):
		var mark_ch := raw_board_marks.substr(mark_i, 1)
		if mark_ch == "h" or mark_ch == "t":
			clean_board_marks += mark_ch
	if int(clean["board_day"]) <= 1:
		clean_board_marks = ""
	clean["board_marks"] = clean_board_marks
	var raw_dm: Variant = d.get("daily_missions", {})
	if typeof(raw_dm) == TYPE_DICTIONARY:
		var dm_d: Dictionary = raw_dm
		var clean_prog := {}
		var raw_p: Variant = dm_d.get("progress", {})
		if typeof(raw_p) == TYPE_DICTIONARY:
			for k in (raw_p as Dictionary).keys():
				clean_prog[String(k)] = maxi(0, _safe_int((raw_p as Dictionary)[k], 0, 0))
		var clean_cl: Array = []
		var raw_cl: Variant = dm_d.get("claimed", [])
		if typeof(raw_cl) == TYPE_ARRAY:
			for cid in raw_cl:
				var sc := String(cid)
				if not (sc in clean_cl):
					clean_cl.append(sc)
		clean["daily_missions"] = {"date": String(dm_d.get("date", "")).left(16), "progress": clean_prog, "claimed": clean_cl}
	else:
		clean["daily_missions"] = {}

	var valid_badges: Array = []
	var raw_bd: Variant = d.get("unlocked_badges", [])
	if typeof(raw_bd) == TYPE_ARRAY:
		for bid in raw_bd:
			var s_bid := String(bid)
			if Retention.BADGES.has(s_bid) and not (s_bid in valid_badges):
				valid_badges.append(s_bid)
	clean["unlocked_badges"] = valid_badges
	clean["shift_boost_count"] = _safe_int(d.get("shift_boost_count", 0), 0, 0)
	clean["perfect_shifts_count"] = _safe_int(d.get("perfect_shifts_count", 0), 0, 0)
	clean["five_star_streak"] = _safe_int(d.get("five_star_streak", 0), 0, 0)
	var clean_chs: Array = []
	var raw_chs: Variant = d.get("unlocked_challenges", [])
	if typeof(raw_chs) == TYPE_ARRAY:
		for ch in raw_chs:
			var sch := String(ch)
			if not (sch in clean_chs):
				clean_chs.append(sch)
	clean["unlocked_challenges"] = clean_chs
	clean["rt_chat_reacted_day"] = _safe_int(d.get("rt_chat_reacted_day", 0), 0, 0)
	var clean_nq: Array = []
	var raw_nq: Variant = d.get("completed_neighbor_quests", [])
	if typeof(raw_nq) == TYPE_ARRAY:
		for q in raw_nq:
			var sq := String(q)
			if not (sq in clean_nq):
				clean_nq.append(sq)
	clean["completed_neighbor_quests"] = clean_nq
	var clean_nqd := {}
	var raw_nqd: Variant = d.get("neighbor_quest_dates", {})
	if typeof(raw_nqd) == TYPE_DICTIONARY:
		for k in (raw_nqd as Dictionary).keys():
			clean_nqd[String(k)] = _safe_int(raw_nqd[k], 0, 0)
	clean["neighbor_quest_dates"] = clean_nqd
	var clean_revs: Array = []
	var raw_revs: Variant = d.get("employer_reviews", [])
	if typeof(raw_revs) == TYPE_ARRAY:
		for r in raw_revs:
			if typeof(r) == TYPE_DICTIONARY:
				clean_revs.append(r)
				if clean_revs.size() >= 10:
					break
	clean["employer_reviews"] = clean_revs

	var clean_reps: Array = []
	var raw_reps: Variant = d.get("weekly_reports", [])
	if typeof(raw_reps) == TYPE_ARRAY:
		for rep in raw_reps:
			if typeof(rep) == TYPE_DICTIONARY:
				clean_reps.append(rep)
				if clean_reps.size() >= 10:
					break
	clean["weekly_reports"] = clean_reps

	var clean_aff := {}
	var raw_aff: Variant = d.get("citizen_affinity", {})
	if typeof(raw_aff) == TYPE_DICTIONARY:
		for k in (raw_aff as Dictionary).keys():
			var sk := String(k).strip_edges()
			if not sk.is_empty() and (typeof(raw_aff[k]) == TYPE_INT or typeof(raw_aff[k]) == TYPE_FLOAT):
				clean_aff[sk] = clampi(_safe_int(raw_aff[k], 0, 0), 0, 100)
	clean["citizen_affinity"] = clean_aff

	var clean_gath := {}
	var raw_gath: Variant = d.get("daily_gathered_spots", {})
	if typeof(raw_gath) == TYPE_DICTIONARY:
		for k in (raw_gath as Dictionary).keys():
			var sk := String(k).strip_edges()
			if not sk.is_empty() and (typeof(raw_gath[k]) == TYPE_INT or typeof(raw_gath[k]) == TYPE_FLOAT):
				clean_gath[sk] = _safe_int(raw_gath[k], 0, 0)
	clean["daily_gathered_spots"] = clean_gath

	clean["last_incident_day"] = _safe_int(d.get("last_incident_day", 0), 0, 0)
	var clean_inc_res: Array = []
	var raw_inc_res: Variant = d.get("resolved_street_incidents", [])
	if typeof(raw_inc_res) == TYPE_ARRAY:
		for inc_item in raw_inc_res:
			if typeof(inc_item) == TYPE_STRING:
				var s_inc := String(inc_item).strip_edges()
				if not s_inc.is_empty() and not (s_inc in clean_inc_res):
					clean_inc_res.append(s_inc)
	while clean_inc_res.size() > 20:
		clean_inc_res.pop_back()
	clean["resolved_street_incidents"] = clean_inc_res

	clean["calls_answered_count"] = _safe_int(d.get("calls_answered_count", 0), 0, 0)

	var max_e := Progression.get_max_energy(clean)
	clean["energy"] = clampi(_safe_int(d.get("energy", max_e), max_e, 0), 0, max_e)
	var raw_ws: Variant = d.get("worked_since_sleep", false)
	clean["worked_since_sleep"] = bool(raw_ws) if typeof(raw_ws) == TYPE_BOOL else false
	clean["game_minutes"] = clampi(_safe_int(d.get("game_minutes", 360), 360, 0), 0, 1439)
	var raw_pr: Variant = d.get("prayer_reminders", true)
	clean["prayer_reminders"] = bool(raw_pr) if typeof(raw_pr) == TYPE_BOOL else true
	clean["prayed_day"] = _safe_int(d.get("prayed_day", int(clean["day"])), int(clean["day"]), 1)
	var clean_prayed: Array = []
	var raw_pt: Variant = d.get("prayed_today", [])
	if typeof(raw_pt) == TYPE_ARRAY:
		for pid in raw_pt:
			var sp := String(pid)
			if sp in ["subuh", "dzuhur", "ashar", "maghrib", "isya"] and not (sp in clean_prayed):
				clean_prayed.append(sp)
	clean["prayed_today"] = clean_prayed
	clean["thr_claimed_cycle"] = _safe_int(d.get("thr_claimed_cycle", -1), -1, -1)
	clean["takjil_claimed_day"] = _safe_int(d.get("takjil_claimed_day", 0), 0, 0)
	clean["remittance_sent_rp"] = _safe_int(d.get("remittance_sent_rp", 0), 0, 0)
	clean["remittance_deadline_day"] = _safe_int(d.get("remittance_deadline_day", 10), 10, 1)
	var remittance_completed := "kirim_kampung" in valid_wish
	var remittance_day := _safe_int(d.get("remittance_completed_day", 0), 0, 0)
	if remittance_completed:
		if remittance_day <= 0:
			remittance_day = maxi(1, int(clean["day"]))
		remittance_day = clampi(remittance_day, 1, maxi(1, int(clean["day"])))
	else:
		remittance_day = 0
	clean["remittance_completed_day"] = remittance_day
	var seen_letter_count := _safe_int(d.get("letters_seen_count", 0), 0, 0)
	if not remittance_completed:
		seen_letter_count = 0
	clean["letters_seen_count"] = clampi(seen_letter_count, 0, VillageLetters.LETTERS.size())
	var clean_letter_replies := {}
	var raw_letter_replies: Variant = d.get("letters_replied", {})
	if typeof(raw_letter_replies) == TYPE_DICTIONARY and remittance_completed:
		for raw_lid in (raw_letter_replies as Dictionary).keys():
			var letter_id := String(raw_lid)
			var letter := VillageLetters.get_letter_by_id(letter_id)
			if letter.is_empty():
				continue
			var reply_index := _safe_int((raw_letter_replies as Dictionary)[raw_lid], -1, -1)
			var letter_replies: Array = letter.get("replies", [])
			if reply_index >= 0 and reply_index < letter_replies.size():
				clean_letter_replies[letter_id] = reply_index
	clean["letters_replied"] = clean_letter_replies
	var clean_orders: Array = []
	var raw_orders: Variant = d.get("courier_orders", [])
	if typeof(raw_orders) == TYPE_ARRAY:
		for raw_o in raw_orders:
			if typeof(raw_o) == TYPE_DICTIONARY:
				var od: Dictionary = raw_o
				var oid := String(od.get("id", "")).left(32)
				if oid.is_empty():
					continue
				clean_orders.append({
					"id": oid,
					"items": od.get("items", []).duplicate(true) if typeof(od.get("items", null)) == TYPE_ARRAY else [],
					"remaining_s": maxf(0.0, float(od.get("remaining_s", 0.0))),
					"total_cost_rp": _safe_int(od.get("total_cost_rp", 0), 0, 0),
					"label_id": String(od.get("label_id", "Paket")).left(48),
					"label_en": String(od.get("label_en", "Package")).left(48),
				})
	clean["courier_orders"] = clean_orders
	clean["market_day"] = _safe_int(d.get("market_day", 0), 0, 0)
	var clean_market: Dictionary = {}
	var raw_market: Variant = d.get("market_purchases", {})
	if typeof(raw_market) == TYPE_DICTIONARY:
		for raw_mk in (raw_market as Dictionary).keys():
			var mk := String(raw_mk).left(64)
			var raw_mv: Variant = (raw_market as Dictionary)[raw_mk]
			if mk.is_empty() or not (":" in mk):
				continue
			if typeof(raw_mv) != TYPE_INT and typeof(raw_mv) != TYPE_FLOAT:
				continue
			var mv := clampi(int(raw_mv), 0, 2)
			if mv > 0:
				clean_market[mk] = mv
	clean["market_purchases"] = clean_market
	if int(clean["market_day"]) != int(clean["day"]):
		clean["market_purchases"] = {}
	clean["community_fund_rp"] = clampi(_safe_int(d.get("community_fund_rp", 0), 0, 0), 0, 250000)
	clean["community_donated_day"] = _safe_int(d.get("community_donated_day", 0), 0, 0)
	clean["community_notice_day"] = _safe_int(d.get("community_notice_day", 0), 0, 0)
	clean["community_tier_awarded"] = clampi(_safe_int(d.get("community_tier_awarded", 0), 0, 0), 0, 3)
	clean["seasonal_event_day"] = _safe_int(d.get("seasonal_event_day", 0), 0, 0)
	var garden_crop_ids := ["kangkung", "cabai", "tomat", "jahe"]
	var clean_garden: Array = []
	var raw_garden: Variant = d.get("garden_plots", [])
	for gi in range(4):
		var garden_plot := {"crop_id": "", "water": 0, "watered_day": 0}
		if raw_garden is Array and gi < (raw_garden as Array).size() and typeof((raw_garden as Array)[gi]) == TYPE_DICTIONARY:
			var raw_plot: Dictionary = (raw_garden as Array)[gi]
			if String(raw_plot.get("crop_id", "")) == String(garden_crop_ids[gi]):
				garden_plot["crop_id"] = String(garden_crop_ids[gi])
				garden_plot["water"] = clampi(_safe_int(raw_plot.get("water", 0), 0, 0), 0, int(2 if String(garden_crop_ids[gi]) == "kangkung" else 3))
				garden_plot["watered_day"] = _safe_int(raw_plot.get("watered_day", 0), 0, 0)
		clean_garden.append(garden_plot)
	clean["garden_plots"] = clean_garden
	var clean_debts: Array = []
	var raw_debts: Variant = d.get("debt_book", [])
	if typeof(raw_debts) == TYPE_ARRAY:
		for raw_db in raw_debts:
			if typeof(raw_db) == TYPE_DICTIONARY:
				var db: Dictionary = raw_db
				var did := String(db.get("id", "")).left(32)
				if did.is_empty():
					continue
				clean_debts.append({
					"id": did,
					"who": String(db.get("who", "Warung Bu Tini")).left(32),
					"amount_rp": _safe_int(db.get("amount_rp", 0), 0, 0),
					"day": _safe_int(db.get("day", 1), 1, 1),
					"paid": bool(db.get("paid", false)),
				})
	clean["debt_book"] = clean_debts
	clean["kasbon_xp_day"] = _safe_int(d.get("kasbon_xp_day", 0), 0, 0)
	clean["warung_kasbon_day"] = _safe_int(d.get("warung_kasbon_day", 0), 0, 0)
	clean["career_office_day"] = _safe_int(d.get("career_office_day", 0), 0, 0)
	clean["posyandu_day"] = _safe_int(d.get("posyandu_day", 0), 0, 0)
	clean["posyandu_records"] = clampi(_safe_int(d.get("posyandu_records", 0), 0, 0), 0, 99999)
	clean["cycle_shifts_worked"] = _safe_int(d.get("cycle_shifts_worked", 0), 0, 0)
	clean["rest_only_streak"] = _safe_int(d.get("rest_only_streak", 0), 0, 0)
	var raw_prof := String(d.get("active_profile_id", clean.get("active_profile_id", "ibu_kos_melati")))
	if raw_prof == "pak_hendra_kampung":
		clean["active_profile_id"] = "pak_agus_kampung"
		if String(clean.get("active_tier_id", "")) == "kamar_kos" and d.get("active_tier_id", "") == "kampung":
			clean["active_tier_id"] = "kampung"
	elif raw_prof != "":
		var resolved_prof := preload("res://src/core/majikan_profiles.gd").get_profile(raw_prof)
		if not resolved_prof.is_empty():
			clean["active_profile_id"] = String(resolved_prof["id"])
	if d.has("guide_seen"):
		clean["guide_seen"] = bool(d.get("guide_seen", false))
	elif int(clean["completed_shifts"]) > 0:
		clean["guide_seen"] = true
	else:
		clean["guide_seen"] = false

	clean["daily_log"] = SettingsStore.sanitize_daily_log(d.get("daily_log", []))

	return clean

static func serialize(save: Dictionary) -> String:
	return JSON.stringify(sanitize(save))

static func deserialize(json_text: String) -> Dictionary:
	if json_text.strip_edges().is_empty():
		return Progression.create_player_save()
	var json := JSON.new()
	if json.parse(json_text) != OK:
		return Progression.create_player_save()
	return sanitize(json.data)

static func save_to_path(save: Dictionary, path: String = DEFAULT_PATH) -> bool:
	var text := serialize(save)
	var f := FileAccess.open(path, FileAccess.WRITE)
	if f == null:
		return false
	f.store_string(text)
	f.flush()
	f.close()
	return true

static func load_from_path(path: String = DEFAULT_PATH) -> Dictionary:
	if not FileAccess.file_exists(path):
		return Progression.create_player_save()
	var f := FileAccess.open(path, FileAccess.READ)
	if f == null:
		return Progression.create_player_save()
	var text := f.get_as_text()
	f.close()
	return deserialize(text)

static func save_to_slot(save: Dictionary, slot: int) -> bool:
	return save_to_path(save, get_slot_path(slot))

static func load_from_slot(slot: int) -> Dictionary:
	return load_from_path(get_slot_path(slot))

static func delete_slot(slot: int) -> bool:
	var p := get_slot_path(slot)
	if not FileAccess.file_exists(p):
		return false
	return DirAccess.remove_absolute(ProjectSettings.globalize_path(p)) == OK

static func should_show_slot_delete(entry: Dictionary) -> bool:
	return bool(entry.get("exists", false)) and bool(entry.get("onboarding_done", false))

static func list_save_slots(locale: String = "id") -> Array:
	var out: Array = []
	for s in range(1, SLOT_COUNT + 1):
		var p := get_slot_path(s)
		var exists := FileAccess.file_exists(p)
		if exists:
			var sv := load_from_path(p)
			var lv := Progression.level_from_xp(int(sv.get("xp", 0)))
			out.append({
				"slot": s,
				"exists": true,
				"player_name": String(sv.get("player_name", "Mbak Sari")),
				"day": int(sv.get("day", 1)),
				"level": lv,
				"balance_rp": int(sv.get("balance_rp", 0)),
				"active_tier_id": String(sv.get("active_tier_id", "kamar_kos")),
				"onboarding_done": bool(sv.get("onboarding_done", false)),
			})
		else:
			out.append({
				"slot": s,
				"exists": false,
				"label": ("Empty Slot %d" % s) if locale == "en" else ("Slot Kosong %d" % s),
			})
	return out
