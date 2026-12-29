extends SceneTree

const I18n := preload("res://src/core/i18n.gd")
const Economy := preload("res://src/core/economy.gd")
const Neighborhood := preload("res://src/core/neighborhood.gd")
const CareerTiers := preload("res://src/core/career_tiers.gd")
const MajikanProfiles := preload("res://src/core/majikan_profiles.gd")
const MajikanCall := preload("res://src/core/majikan_call.gd")
const ChoreEngine := preload("res://src/core/chore_engine.gd")
const Progression := preload("res://src/core/progression.gd")
const SaveStore := preload("res://src/core/save_store.gd")
const NpcRoster := preload("res://src/core/npc_roster.gd")
const PlayerControllerScene := preload("res://src/scenes/player_controller.gd")
const AudioSynth := preload("res://src/core/audio_synth.gd")
const ArtAtmosphere := preload("res://src/core/atmosphere.gd")
const ArtSettings := preload("res://src/core/settings_store.gd")
const ArtStreetTraffic := preload("res://src/core/street_traffic.gd")
const ArtPortraits := preload("res://src/core/portraits.gd")
const ArtWishlistStory := preload("res://src/core/wishlist_story.gd")
const ArtStreetPatrols := preload("res://src/core/street_patrols.gd")
const ArtRetention := preload("res://src/core/retention.gd")
const ArtLifeRhythm := preload("res://src/core/life_rhythm.gd")
const ArtSceneVisuals := preload("res://src/core/scene_visuals.gd")
const ChoreHotspotScene := preload("res://src/scenes/chore_hotspot.gd")
const CharacterMotion := preload("res://src/core/character_motion.gd")
const CharacterGestures := preload("res://src/core/character_gestures.gd")
const CharacterLife := preload("res://src/scenes/character_life.gd")
const AdaptiveMusic := preload("res://src/core/adaptive_music.gd")
const PracticeGaugeScene := preload("res://src/ui/practice_gauge.gd")
const LaundrySortBoardScene := preload("res://src/ui/laundry_sort_board.gd")
const FridgeSortBoardScene := preload("res://src/ui/fridge_sort_board.gd")
const StainPickBoardScene := preload("res://src/ui/stain_pick_board.gd")
const SpicePickBoardScene := preload("res://src/ui/spice_pick_board.gd")
const CountBoardScene := preload("res://src/ui/count_board.gd")
const SequenceSceneBoardScene := preload("res://src/ui/sequence_scene_board.gd")
const EmoteWheelScene := preload("res://src/ui/emote_wheel.gd")
const RetentionBoardScene := preload("res://src/ui/retention_board.gd")
const EmoteReactions := preload("res://src/core/emote_reactions.gd")
const NeighborSmallTalk := preload("res://src/core/neighbor_small_talk.gd")
const PasarPagi := preload("res://src/core/pasar_pagi.gd")
const MarketStageScene := preload("res://src/scenes/market_stage.gd")
const MarketBoardScene := preload("res://src/ui/market_board.gd")
const BalaiWarga := preload("res://src/core/balai_warga.gd")
const SeasonalEvents := preload("res://src/core/seasonal_events.gd")
const BalaiStageScene := preload("res://src/scenes/balai_warga_stage.gd")
const BalaiBoardScene := preload("res://src/ui/balai_warga_board.gd")
const TamanBibit := preload("res://src/core/taman_bibit.gd")
const TamanBibitStageScene := preload("res://src/scenes/taman_bibit_stage.gd")
const TamanBibitBoardScene := preload("res://src/ui/taman_bibit_board.gd")
const WarungBuTini := preload("res://src/core/warung_bu_tini.gd")
const WarungBuTiniStageScene := preload("res://src/scenes/warung_bu_tini_stage.gd")
const WarungBuTiniBoardScene := preload("res://src/ui/warung_bu_tini_board.gd")
const CareerOffice := preload("res://src/core/career_office.gd")
const CareerOfficeStageScene := preload("res://src/scenes/career_office_stage.gd")
const CareerOfficeBoardScene := preload("res://src/ui/career_office_board.gd")
const Posyandu := preload("res://src/core/posyandu.gd")
const PosyanduStageScene := preload("res://src/scenes/posyandu_stage.gd")
const PosyanduBoardScene := preload("res://src/ui/posyandu_board.gd")
const VillageLetters := preload("res://src/core/village_letters.gd")
const VillageLettersBoardScene := preload("res://src/ui/village_letters_board.gd")
const AudioPlatform := preload("res://src/core/audio_platform.gd")
const AudioBank := preload("res://src/core/audio_bank.gd")
const FoldSequenceBoardScene := preload("res://src/ui/fold_sequence_board.gd")
const DustHuntBoardScene := preload("res://src/ui/dust_hunt_board.gd")
const SockMatchBoardScene := preload("res://src/ui/sock_match_board.gd")
const PadInput := preload("res://src/core/pad_input.gd")
const PadCursor := preload("res://src/core/pad_cursor.gd")
const UiScale := preload("res://src/core/ui_scale.gd")

var _failed := 0
var _passed := 0

func _assert_eq(actual: Variant, expected: Variant, label: String) -> void:
	if actual == expected:
		_passed += 1
	else:
		_failed += 1
		push_error("FAIL [%s]: expected %s, got %s" % [label, str(expected), str(actual)])

func _assert_true(cond: bool, label: String) -> void:
	if cond:
		_passed += 1
	else:
		_failed += 1
		push_error("FAIL [%s]: expected true" % label)

func _find_anim_player(node: Node) -> AnimationPlayer:
	if node is AnimationPlayer:
		return node as AnimationPlayer
	for c in node.get_children():
		var found := _find_anim_player(c)
		if found != null:
			return found
	return null

func _local_xform_to(node: Node3D, ancestor: Node3D) -> Transform3D:
	var xf := Transform3D.IDENTITY
	var cur: Node = node
	while cur != null and cur != ancestor:
		if cur is Node3D:
			xf = (cur as Node3D).transform * xf
		cur = cur.get_parent()
	return xf

func _count_mesh_verts(node: Node) -> int:
	var total := 0
	if node is MeshInstance3D:
		var mi := node as MeshInstance3D
		if mi.mesh != null:
			for s in range(mi.mesh.get_surface_count()):
				var arr := mi.mesh.surface_get_arrays(s)
				if arr.size() > Mesh.ARRAY_VERTEX and arr[Mesh.ARRAY_VERTEX] is PackedVector3Array:
					total += (arr[Mesh.ARRAY_VERTEX] as PackedVector3Array).size()
	for c in node.get_children():
		total += _count_mesh_verts(c)
	return total

func _wav_peak(wav: AudioStreamWAV) -> int:
	var bytes: PackedByteArray = wav.data
	var peak := 0
	var i := 0
	while i + 1 < bytes.size():
		var sample := int(bytes[i]) | (int(bytes[i + 1]) << 8)
		if sample >= 32768:
			sample -= 65536
		peak = maxi(peak, absi(sample))
		i += 2
	return peak

func _find_skeleton(node: Node) -> Skeleton3D:
	if node is Skeleton3D:
		return node as Skeleton3D
	for c in node.get_children():
		var found := _find_skeleton(c)
		if found != null:
			return found
	return null

func _initialize() -> void:
	# 1. i18n formatting (Rp 0 balance vs Gratis price)
	_assert_eq(I18n.format_balance(0, "id"), "Rp 0", "balance zero id")
	_assert_eq(I18n.format_balance(0, "en"), "$0", "balance zero en")
	_assert_eq(I18n.format_balance(15000, "id"), "Rp 15.000", "balance 15k id")
	_assert_eq(I18n.format_price(0, "id"), "Gratis", "price zero id")
	_assert_eq(I18n.format_price(30000, "id"), "Rp 30.000", "price 30k id")

	# 2. Economy pure state
	var state: Dictionary = Economy.create_initial_state()
	_assert_eq(state["balance_rp"], 0, "initial balance 0")
	_assert_eq(state["xp"], 0, "initial xp 0")
	var updated: Dictionary = Economy.award_contract(state, 36750, 75)
	_assert_eq(updated["balance_rp"], 36750, "payout added")
	_assert_eq(updated["xp"], 75, "xp added")
	_assert_eq(Economy.get_career_rank(0, "id"), "ART Pemula", "rank 0")
	_assert_eq(Economy.get_career_rank(75, "id"), "ART Terampil", "rank 75")

	# 3. Neighborhood NPCs & 1x/day tip anti-farm
	var patrols: Array = Neighborhood.create_patrols()
	_assert_true(patrols.size() >= 3, "at least 3 NPCs")
	var xs: Array = []
	for p in patrols:
		xs.append(float(p["x"]))
	xs.sort()
	for i in range(1, xs.size()):
		_assert_true(xs[i] - xs[i - 1] >= 0.8, "npc non-clumping spacing %d" % i)

	var r1: Dictionary = Neighborhood.claim_tip(state, "ibu_sari", "2026-11-26")
	_assert_true(r1["claimed"], "first daily tip claimed")
	_assert_true(r1["state"]["balance_rp"] > 0, "tip added to wallet")
	var r2: Dictionary = Neighborhood.claim_tip(r1["state"], "ibu_sari", "2026-11-26")
	_assert_eq(r2["claimed"], false, "same-day repeat blocked")
	var r3: Dictionary = Neighborhood.claim_tip(r1["state"], "ibu_sari", "2026-11-27")
	_assert_true(r3["claimed"], "next-day tip allowed")
	var r_bad: Dictionary = Neighborhood.claim_tip(state, "ghost", "2026-11-26")
	_assert_eq(r_bad["claimed"], false, "unknown npc blocked")

	# 4. Indonesian housing tier progression (Kamar Kos -> Kampung walk/bike/motor -> Perumahan 36/72 -> 45/90 -> Elite 120+)
	var t_kos: Dictionary = CareerTiers.get_active_tier(0)
	_assert_eq(t_kos["id"], "kamar_kos", "starts with single-room kos cleaning gigs at 0 XP")
	_assert_eq(t_kos["car_allowed"], false, "kamar kos starter does not require car")
	_assert_eq(CareerTiers.can_access_tier("kampung", 50), false, "kampung locked at 50 XP")
	_assert_eq(CareerTiers.can_access_tier("kampung", 80), true, "kampung unlocked at 80 XP")
	var t_start: Dictionary = CareerTiers.get_active_tier(100)
	_assert_eq(t_start["id"], "kampung", "active tier is kampung at 100 XP")
	_assert_eq(t_start["car_allowed"], false, "kampung alley does not allow cars")
	_assert_true("walk" in t_start["access"], "kampung walkable")
	_assert_eq(CareerTiers.can_access_tier("perumahan_36", 50), false, "perumahan 36/72 locked at 50 XP")
	_assert_eq(CareerTiers.can_access_tier("perumahan_36", 200), true, "perumahan 36/72 unlocked at 200 XP")
	_assert_eq(CareerTiers.get_active_tier(250)["id"], "perumahan_36", "active tier is tipe 36/72 at 250 XP")
	_assert_eq(CareerTiers.get_active_tier(650)["id"], "perumahan_45", "active tier is tipe 45/90 at 650 XP")
	_assert_eq(CareerTiers.get_active_tier(1500)["id"], "cluster_elite", "active tier is elite 120+ at 1500 XP")
	_assert_true(CareerTiers.get_active_tier(1500)["pay_multiplier"] > t_kos["pay_multiplier"], "higher tier pays more")
	_assert_eq(t_start["live_in_room_provided"], false, "kampung daily job does not provide live-in room")
	_assert_eq(CareerTiers.get_active_tier(1500)["live_in_room_provided"], true, "cluster elite provides live-in ART room")

	# 5. ART Outfit progression & customization (Simple Kampung tee -> Perumahan apron -> Elite Housekeeper)
	var o0: Dictionary = CareerTiers.get_active_outfit(0)
	_assert_eq(o0["id"], "starter_kasual", "starts with simple everyday kampung outfit")
	_assert_eq(o0["has_apron"], false, "starter outfit has no apron yet")
	_assert_eq(CareerTiers.can_equip_outfit("seragam_perumahan", 50), false, "perumahan uniform locked at 50 XP")
	_assert_eq(CareerTiers.can_equip_outfit("seragam_perumahan", 200), true, "perumahan uniform unlocked at 200 XP")
	_assert_eq(CareerTiers.can_equip_outfit("housekeeper_elite", 1400), true, "elite uniform unlocked at 1400 XP")
	_assert_true(CareerTiers.get_unlocked_outfits(1500).size() >= 3, "all 3 outfit tiers unlocked at 1500 XP")
	_assert_true(o0["customizable_colors"].size() >= 3, "starter outfit has customizable shirt color options")

	# 6. Scalable Majikan Profiles & Kamar ART variants
	var p36: Array = MajikanProfiles.get_profiles_for_tier("perumahan_36")
	_assert_true(p36.size() >= 1, "perumahan_36 has employer profile")
	_assert_eq(p36[0]["kamar_art_variant"], "none", "perumahan_36 is live-out (no ART room)")
	var p45: Dictionary = MajikanProfiles.get_profile("bu_ratna_45")
	_assert_eq(p45["kamar_art_variant"], "small", "tipe 45/90 provides small ART room")
	var pelite: Dictionary = MajikanProfiles.get_profile("keluarga_wijaya_elite")
	_assert_eq(pelite["kamar_art_variant"], "large", "cluster elite provides large ART room")
	var pers: Dictionary = MajikanProfiles.get_personality(p45["personality"])
	_assert_true(float(pers["call_patience_s"]) < float(MajikanProfiles.get_personality("ramah")["call_patience_s"]), "perfeksionis less patient than ramah")

	# 7. Distraction (main game / telepon pacar) vs Majikan Call, Trust, Teguran & Fired Recovery
	var cs: Dictionary = MajikanCall.create_state(p45)
	_assert_eq(cs["trust"], int(p45["initial_trust"]), "initial trust matches profile")
	cs = MajikanCall.apply_distraction(cs, "playing_game")
	_assert_eq(cs["activity"], "playing_game", "activity set to playing_game")
	_assert_true(cs["mood"] > 50, "playing game boosts mood")

	# In-time call response boosts trust & tip; double-response is a safe no-op!
	cs = MajikanCall.start_call(cs, "Ambilkan paket di pagar!")
	_assert_eq(cs["active_call"], true, "call active")
	_assert_true(float(cs["call_elapsed_s"]) >= 2.0, "distraction adds reaction delay")
	cs = MajikanCall.respond_to_call(cs)
	_assert_eq(cs["active_call"], false, "call cleared after response")
	var trust_after_ok: int = int(cs["trust"])
	_assert_true(trust_after_ok > int(p45["initial_trust"]), "timely response raises trust")
	_assert_true(int(cs["tip_bonus_rp"]) > 0, "timely response grants tip bonus")
	var cs_dup: Dictionary = MajikanCall.respond_to_call(cs)
	_assert_eq(cs_dup["trust"], trust_after_ok, "double response is safe no-op")

	# Missing calls while calling boyfriend triggers Indonesian teguran, deduction, and eventual firing
	cs = MajikanCall.apply_distraction(cs, "calling_boyfriend")
	cs = MajikanCall.start_call(cs, "Kompor mau mendidih!")
	var cs_overlap: Dictionary = MajikanCall.start_call(cs, "Duplicate call")
	_assert_eq(cs_overlap["call_reason"], "Kompor mau mendidih!", "overlapping start_call rejected")
	cs = MajikanCall.tick_call(cs, 2.0)
	cs = MajikanCall.tick_call(cs, 2.0)
	cs = MajikanCall.tick_call(cs, 2.0)
	_assert_eq(cs["active_call"], false, "missed call resolves")
	_assert_eq(cs["warnings"], 1, "missed call adds 1 warning")
	_assert_true("pacar" in String(cs["last_warning_text"]).to_lower(), "warning mentions boyfriend call distraction")
	_assert_true("phone" in String(cs["last_warning_text_en"]).to_lower(), "EN warning mentions phone distraction")
	_assert_true(int(cs["pay_deduction_rp"]) > 0, "missed call deducts pay")

	# 2 more missed calls -> fired!
	for _i in range(2):
		cs = MajikanCall.start_call(cs, "Panggilan majikan!")
		for _t in range(6):
			cs = MajikanCall.tick_call(cs, 2.0)
	_assert_eq(cs["fired"], true, "3 warnings fires ART")
	_assert_true(MajikanCall.final_payout_rp(cs) >= 0, "payout never negative even with deductions")
	var cs_after_fire: Dictionary = MajikanCall.start_new_shift(cs, MajikanProfiles.get_profile("ibu_kos_melati"))
	_assert_eq(cs_after_fire["fired"], false, "new lower-tier shift allows recovery after firing")
	_assert_eq(cs_after_fire["warnings"], 0, "warnings reset on new shift")

	# 8. Bilingual EN variants on MajikanProfiles & Neighborhood (zero mixed copy)
	_assert_true(MajikanProfiles.get_personality("ramah").has("warning_template_en"), "personality has EN template")
	_assert_true(Neighborhood.NEIGHBORS[0].has("greeting_en"), "neighbor has EN greeting")

	# 9. ChoreEngine (shift chores, skill speed/pay scaling, idempotency, energy & bounds guards)
	var sh_kos: Dictionary = ChoreEngine.create_shift("kamar_kos", MajikanProfiles.get_profile("ibu_kos_melati"), 100)
	_assert_eq(sh_kos["assigned_ids"].size(), 3, "kamar_kos has 3 chores")
	_assert_eq(sh_kos["settled"], false, "shift starts unsettled")
	var sh_elite: Dictionary = ChoreEngine.create_shift("cluster_elite", pelite, 120)
	_assert_eq(sh_elite["assigned_ids"].size(), 6, "cluster_elite has 6 chores")
	_assert_true(ChoreEngine.effective_duration("sweep_floor", 3) < ChoreEngine.effective_duration("sweep_floor", 1), "higher skill speeds up chore")
	_assert_eq(ChoreEngine.effective_duration("sweep_floor", 0), ChoreEngine.effective_duration("sweep_floor", 1), "skill_level <= 0 clamped to 1")

	var first_cid: String = String(sh_kos["assigned_ids"][0])
	var ch_ok: Dictionary = ChoreEngine.complete_chore(sh_kos, first_cid, 1.0, 2)
	_assert_true(ch_ok["ok"], "first chore completes")
	sh_kos = ch_ok["shift"]
	_assert_true(int(sh_kos["earned_rp"]) > 0, "chore awards IDR")
	_assert_true(int(sh_kos["xp_earned"]) > 0, "chore awards XP")
	_assert_true(int(sh_kos["energy"]) < 100, "chore consumes energy")
	var ch_dup: Dictionary = ChoreEngine.complete_chore(sh_kos, first_cid, 1.0, 2)
	_assert_eq(ch_dup["ok"], false, "duplicate chore rejected")
	var ch_ghost: Dictionary = ChoreEngine.complete_chore(sh_kos, "invalid_chore", 1.0, 1)
	_assert_eq(ch_ghost["ok"], false, "unknown chore rejected")
	var sh_tired: Dictionary = ChoreEngine.create_shift("kamar_kos", MajikanProfiles.get_profile("ibu_kos_melati"), 10)
	sh_tired["energy"] = 2
	var ch_low: Dictionary = ChoreEngine.complete_chore(sh_tired, String(sh_tired["assigned_ids"][0]), 1.0, 1)
	_assert_eq(ch_low["ok"], false, "low energy blocks chore")
	_assert_eq(ch_low["reason"], "low_energy", "low energy reason returned")
	var sh_rested: Dictionary = ChoreEngine.rest_recover(sh_tired, 50)
	_assert_eq(sh_rested["energy"], 10, "rest_recover clamped to max_energy")

	# 10. Progression (Leveling, Skill Mastery, Kos Upgrades, Outfits, Career Promotion, Settle Shift)
	_assert_eq(Progression.level_from_xp(0), 1, "level 1 at 0 XP")
	_assert_true(Progression.level_from_xp(200) >= 3, "level >= 3 at 200 XP")
	_assert_eq(Progression.skill_level_from_xp(0), 1, "skill lv 1 at 0")
	_assert_true(Progression.skill_level_from_xp(180) >= 4, "skill lv >= 4 at 180")

	var sv: Dictionary = Progression.create_player_save()
	_assert_eq(sv["balance_rp"], 0, "new save balance 0")
	_assert_eq(sv["active_tier_id"], "kamar_kos", "new save tier kamar_kos")
	var buy_fail: Dictionary = Progression.buy_kos_upgrade(sv, "kipas_angin")
	_assert_eq(buy_fail["ok"], false, "cannot buy upgrade with Rp 0")
	sv["balance_rp"] = 100000
	var buy_ok: Dictionary = Progression.buy_kos_upgrade(sv, "kipas_angin")
	_assert_true(buy_ok["ok"], "upgrade purchased when affordable")
	sv = buy_ok["save"]
	_assert_eq(sv["balance_rp"], 55000, "cost deducted from balance")
	var buy_dup: Dictionary = Progression.buy_kos_upgrade(sv, "kipas_angin")
	_assert_eq(buy_dup["ok"], false, "duplicate upgrade blocked")
	_assert_true(Progression.get_max_energy(sv) > 100, "kipas_angin raises max energy")

	var eq_locked: Dictionary = Progression.equip_outfit(sv, "seragam_perumahan", "#237A75")
	_assert_eq(eq_locked["ok"], false, "locked outfit blocked at 0 XP")
	var eq_bad_hex: Dictionary = Progression.equip_outfit(sv, "starter_kasual", "NOTHEX")
	_assert_eq(eq_bad_hex["ok"], false, "invalid color hex rejected")
	var eq_ok: Dictionary = Progression.equip_outfit(sv, "starter_kasual", "#C9855E")
	_assert_true(eq_ok["ok"], "valid starter outfit + color equipped")
	sv = eq_ok["save"]

	var tier_locked: Dictionary = Progression.select_job_tier(sv, "perumahan_36")
	_assert_eq(tier_locked["ok"], false, "locked tier rejected")
	sv["xp"] = 250
	var tier_ok: Dictionary = Progression.select_job_tier(sv, "perumahan_36")
	_assert_true(tier_ok["ok"], "unlocked tier selectable")
	sv = tier_ok["save"]
	_assert_eq(sv["active_tier_id"], "perumahan_36", "active tier updated")

	# Settle shift: normal + double-settle guard + fired XP halving
	var sh_settle: Dictionary = ChoreEngine.create_shift("kamar_kos", MajikanProfiles.get_profile("ibu_kos_melati"), 100)
	for cid in sh_settle["assigned_ids"]:
		sh_settle = ChoreEngine.complete_chore(sh_settle, String(cid), 1.0, 1)["shift"]
	_assert_eq(ChoreEngine.is_shift_complete(sh_settle), true, "all chores completed")
	var cs_good: Dictionary = MajikanCall.create_state(MajikanProfiles.get_profile("ibu_kos_melati"))
	var st_res: Dictionary = Progression.settle_shift(sv, sh_settle, cs_good)
	_assert_true(st_res["ok"], "first settle succeeds")
	_assert_true(int(st_res["payout_rp"]) >= int(sh_settle["earned_rp"]) + 35000, "payout includes chores + base pay")
	var st_dup: Dictionary = Progression.settle_shift(st_res["save"], st_res["shift"], cs_good)
	_assert_eq(st_dup["ok"], false, "double settle blocked")

	var sh_fired: Dictionary = ChoreEngine.create_shift("kamar_kos", MajikanProfiles.get_profile("ibu_kos_melati"), 100)
	sh_fired = ChoreEngine.complete_chore(sh_fired, String(sh_fired["assigned_ids"][0]), 1.0, 1)["shift"]
	var cs_fired: Dictionary = MajikanCall.create_state(MajikanProfiles.get_profile("ibu_kos_melati"))
	cs_fired["fired"] = true
	var st_fired: Dictionary = Progression.settle_shift(sv, sh_fired, cs_fired)
	_assert_eq(st_fired["payout_rp"], 0, "fired shift forfeits all pay including chore wages")
	_assert_eq(st_fired["xp_gained"], 0, "fired shift forfeits XP")

	# 11. SaveStore JSON validation & round-trip persistence
	var json_str: String = SaveStore.serialize(sv)
	var loaded_ok: Dictionary = SaveStore.deserialize(json_str)
	_assert_eq(loaded_ok["active_tier_id"], "perumahan_36", "save serialize/deserialize preserves tier")
	var loaded_corrupt: Dictionary = SaveStore.deserialize("{bad json")
	_assert_eq(loaded_corrupt["balance_rp"], 0, "corrupt JSON safely falls back to clean save")
	var tampered_json := '{"balance_rp": -999, "xp": 10, "active_tier_id": "cluster_elite", "equipped_outfit_id": "housekeeper_elite", "outfit_color_hex": "bad"}'
	var sanitized: Dictionary = SaveStore.deserialize(tampered_json)
	_assert_eq(sanitized["balance_rp"], 0, "negative balance clamped to 0")
	_assert_eq(sanitized["active_tier_id"], "kamar_kos", "locked tier downgraded to unlocked tier for XP=10")
	_assert_eq(sanitized["equipped_outfit_id"], "starter_kasual", "locked outfit downgraded for XP=10")
	_assert_true(Color.html_is_valid(String(sanitized["outfit_color_hex"])), "invalid color replaced with valid hex")
	var tmp_save_path := "user://tdd_test_save_v1.json"
	_assert_true(SaveStore.save_to_path(sv, tmp_save_path), "save_to_path writes file")
	var reloaded: Dictionary = SaveStore.load_from_path(tmp_save_path)
	_assert_eq(reloaded["balance_rp"], sv["balance_rp"], "disk round-trip balance matches")

	# 12. Procedural AudioSynth WAV streams (explicit 16-bit mono 22050 Hz)
	var wav_coin: AudioStreamWAV = AudioSynth.make_coin_chime()
	var wav_ring: AudioStreamWAV = AudioSynth.make_phone_ring()
	_assert_eq(wav_coin.format, AudioStreamWAV.FORMAT_16_BITS, "coin chime 16-bit PCM")
	_assert_eq(wav_coin.mix_rate, 22050, "coin chime 22050 Hz")
	_assert_eq(wav_coin.stereo, false, "coin chime mono")
	_assert_true(wav_coin.data.size() > 1000, "coin chime has PCM bytes")
	_assert_true(wav_ring.data.size() > 2000, "phone ring has PCM bytes")

	# 13. All tier, outfit & employer GLB paths resolve cleanly on disk
	for t in CareerTiers.get_all_tiers():
		_assert_true(ResourceLoader.exists(String(t["street_scene"])), "tier street exists: " + String(t["id"]))
	for o in CareerTiers.OUTFIT_TIERS:
		_assert_true(ResourceLoader.exists(String(o["model_path"])), "outfit model exists: " + String(o["id"]))
	for p in MajikanProfiles.PROFILES:
		_assert_true(ResourceLoader.exists(String(p["work_scene"])), "profile work_scene exists: " + String(p["id"]))
		_assert_true(ResourceLoader.exists(String(p["work_interior_scene"])), "profile work_interior exists: " + String(p["id"]))
		_assert_true(ResourceLoader.exists(String(p["kamar_art_scene"])), "profile kamar_art exists: " + String(p["id"]))

	# 14. Unified Room Upgrade Title (works across Kos & Live-In ART) & Chore Checklist Helper
	_assert_eq(Progression.get_room_upgrade_title(CareerTiers.get_tier("kamar_kos"), "id"), "Upgrade Kamar", "live-out uses Upgrade Kamar ID")
	_assert_eq(Progression.get_room_upgrade_title(CareerTiers.get_tier("cluster_elite"), "id"), "Upgrade Kamar", "live-in uses Upgrade Kamar ID")
	_assert_eq(Progression.get_room_upgrade_title(CareerTiers.get_tier("cluster_elite"), "en"), "Upgrade Room", "unified Upgrade Room EN")
	var chk: Array = ChoreEngine.get_checklist_items(sh_kos, "id")
	_assert_eq(chk.size(), 3, "checklist returns 3 items for kos")
	_assert_eq(bool(chk[0]["done"]), true, "first completed chore marked done in checklist")

	# 15. Warung-Life style HUD formatters (5-star Trust, Indonesian Day Clock, HP Badge)
	_assert_eq(Progression.trust_to_stars(100), "★★★★★", "100 trust = 5 stars")
	_assert_eq(Progression.trust_to_stars(60), "★★★☆☆", "60 trust = 3 stars")
	_assert_eq(Progression.trust_to_stars(0), "☆☆☆☆☆", "0 trust = 0 stars")
	_assert_true("07." in Progression.format_shift_clock(1, 0.0, "id"), "shift starts at 07.xx")
	_assert_true("SENIN" in Progression.format_shift_clock(1, 0.0, "id"), "day 1 is SENIN in ID")
	_assert_true("MON" in Progression.format_shift_clock(1, 0.0, "en"), "day 1 is MON in EN")
	_assert_eq(MajikanCall.get_phone_badge_count(cs_good), 0, "no active call = 0 phone badge")
	var cs_ring := MajikanCall.start_call(cs_good, "Paket!")
	_assert_eq(MajikanCall.get_phone_badge_count(cs_ring), 1, "active call = 1 phone badge")

	# 16. Indonesian ART & NPC Roster (Mba2, Ibu2, Kakak2, Bapak2), clearance & animations
	_assert_true(ResourceLoader.exists("res://assets/models/char_kakak.glb"), "char_kakak.glb exists on disk")
	var char_models := [
		"res://assets/models/char_art.glb",
		"res://assets/models/char_art_hijab.glb",
		"res://assets/models/char_art_pro.glb",
		"res://assets/models/char_art_elite.glb",
		"res://assets/models/char_ibu.glb",
		"res://assets/models/char_kakak.glb",
		"res://assets/models/char_budi.glb",
	]
	for cm_path in char_models:
		var packed: PackedScene = load(cm_path)
		_assert_true(packed != null, "char glb loads: " + cm_path)
		if packed != null:
			var inst := packed.instantiate()
			root.add_child(inst)
			_assert_true(inst.find_child("*Icosphere*", true, false) == null, "no Icosphere bone-shape mesh in " + cm_path)
			var ap := _find_anim_player(inst)
			_assert_true(ap != null, "char has AnimationPlayer: " + cm_path)
			if ap != null:
				var anims_str := ",".join(ap.get_animation_list()).to_lower()
				for req_anim in ["idle", "walk", "clean", "talk", "celebrate"]:
					_assert_true(req_anim in anims_str, cm_path + " has anim " + req_anim)
			var skel := _find_skeleton(inst)
			_assert_true(skel != null, "char has Skeleton3D: " + cm_path)
			if skel != null:
				var i_sh := skel.find_bone("upperarm_l")
				var i_el := skel.find_bone("lowerarm_l")
				var i_wr := skel.find_bone("hand_l")
				var i_tip := skel.find_bone("middle_04_leaf_l")
				if i_tip < 0:
					i_tip = skel.find_bone("hand_l")
				var i_hip := skel.find_bone("thigh_l")
				var i_knee := skel.find_bone("calf_l")
				var i_foot := skel.find_bone("foot_l")
				var i_nk := skel.find_bone("neck_01")
				var i_hd := skel.find_bone("head_leaf")
				var using_head_base := false
				if i_hd < 0:
					i_hd = skel.find_bone("head")
					using_head_base = i_hd >= 0
				_assert_true(i_tip >= 0 and i_knee >= 0 and i_hd >= 0 and i_foot >= 0, "humanoid bones exist in " + cm_path)
				if ap != null and i_foot >= 0:
					for req_anim in ["idle", "walk", "clean", "talk", "celebrate"]:
						for a_name in ap.get_animation_list():
							if req_anim in a_name.to_lower():
								ap.play(a_name)
								ap.advance(0.25)
								var fp := (_local_xform_to(skel, inst) * skel.get_bone_global_pose(i_foot).origin)
								_assert_true(is_finite(fp.y) and fp.y >= -0.08 and fp.y <= 0.55, "%s %s foot_l.y=%.3f valid" % [cm_path, req_anim, fp.y])
								break
					for a_name in ap.get_animation_list():
						if "idle" in a_name.to_lower():
							ap.play(a_name)
							ap.advance(0.25)
							break
				if i_tip >= 0 and i_knee >= 0 and i_hd >= 0:
					var xf := _local_xform_to(skel, inst)
					var p_sh := xf * skel.get_bone_global_pose(i_sh).origin
					var p_el := xf * skel.get_bone_global_pose(i_el).origin
					var p_wr := xf * skel.get_bone_global_pose(i_wr).origin
					var p_tip := xf * skel.get_bone_global_pose(i_tip).origin
					var p_hip := xf * skel.get_bone_global_pose(i_hip).origin
					var p_knee := xf * skel.get_bone_global_pose(i_knee).origin
					var p_nk := xf * skel.get_bone_global_pose(i_nk).origin
					var p_hd := xf * skel.get_bone_global_pose(i_hd).origin
					var total_h := p_hd.y + (0.16 if using_head_base else 0.0)
					var arm_len := p_sh.distance_to(p_el) + p_el.distance_to(p_wr) + p_wr.distance_to(p_tip)
					_assert_true(total_h >= 1.55 and total_h <= 1.98, "%s height %.2fm in [1.55,1.98]" % [cm_path, total_h])
					_assert_true(p_hip.y / total_h >= 0.46, "%s hip/height %.3f >= 0.46 (human legs)" % [cm_path, p_hip.y / total_h])
					_assert_true(arm_len / total_h <= 0.41, "%s arm/height %.3f <= 0.41 (human arms)" % [cm_path, arm_len / total_h])
					_assert_true((p_tip.y - p_knee.y) / total_h >= 0.12, "%s (tip-knee)/height %.3f >= 0.12 in Idle" % [cm_path, (p_tip.y - p_knee.y) / total_h])
					_assert_true((p_hd.y - p_nk.y) / total_h <= 0.22, "%s head+neck/height %.3f <= 0.22 (6+ heads)" % [cm_path, (p_hd.y - p_nk.y) / total_h])
			_assert_true(_count_mesh_verts(inst) <= 14500, "%s vertex count <= 14500 for mobile WebGL2" % cm_path)
			root.remove_child(inst)
			inst.free()

	for t in CareerTiers.TIERS:
		var tid := String(t["id"])
		var npcs: Array = NpcRoster.get_shift_npcs(tid)
		_assert_true(npcs.size() >= 1, "shift has NPCs for tier " + tid)
		var bounds: Dictionary = NpcRoster.get_tier_bounds_and_chores(tid)
		var rect: Rect2 = bounds["walk_rect"]
		var spawn: Vector3 = bounds["player_spawn"]
		var chores: Dictionary = bounds["chores"]
		for npc in npcs:
			_assert_true(ResourceLoader.exists(String(npc["model_path"])), "npc model exists: " + String(npc["model_path"]))
			_assert_true(not String(npc["label_id"]).is_empty() and not String(npc["label_en"]).is_empty(), "npc label populated ID/EN: " + String(npc["id"]))
			var p: Vector3 = npc["pos"]
			_assert_true(rect.grow(-0.25).has_point(Vector2(p.x, p.z)), "npc inside safe walk_bounds for " + tid + ": " + String(npc["id"]))
			_assert_true(p.distance_to(spawn) >= 1.2, "npc >=1.2m from player_spawn in " + tid + ": " + String(npc["id"]))
			for ck in chores.keys():
				var cp: Vector3 = chores[ck]
				_assert_true(p.distance_to(cp) >= 0.9, "npc >=0.9m from chore " + String(ck) + " in " + tid)
		var st_npcs: Array = NpcRoster.get_street_config(tid).get("street_npcs", [])
		_assert_true(st_npcs.size() >= 2, "street hub has neighbor NPCs for tier " + tid)

	# 17. Runtime shirt tinting must NOT darken textured Batik / Daster materials
	var test_ctrl := PlayerControllerScene.new()
	var mi_batik := MeshInstance3D.new()
	var box_m := BoxMesh.new()
	var mat_batik := StandardMaterial3D.new()
	mat_batik.resource_name = "Shirt_Batik"
	var img_tx := ImageTexture.create_from_image(Image.create(4, 4, false, Image.FORMAT_RGBA8))
	mat_batik.albedo_texture = img_tx
	mat_batik.albedo_color = Color.WHITE
	box_m.material = mat_batik
	mi_batik.mesh = box_m
	test_ctrl._apply_outfit_tint(mi_batik, Color.html("#4E7D63"))
	var active_m := mi_batik.get_active_material(0) as StandardMaterial3D
	_assert_eq(active_m.albedo_color, Color.WHITE, "textured Batik/Daster Shirt keeps WHITE albedo_color on tint")
	mi_batik.free()
	test_ctrl.free()

	# 18. Onboarding / Character Creation & Weekly Kos Rent (Warung-Life style)
	var fresh_sv := Progression.create_player_save()
	_assert_eq(bool(fresh_sv.get("onboarding_done", true)), false, "new save starts with onboarding_done = false")
	_assert_eq(String(fresh_sv.get("player_name", "")), "Mbak Sari", "default player name is Mbak Sari")
	_assert_eq(Progression.resolve_player_model_path(fresh_sv), "res://assets/models/char_art.glb", "cepol starter resolves char_art.glb")
	var ob_res := Progression.complete_onboarding(fresh_sv, "  Mbak Ani  ", "hijab", "#A67349", "#4E7D63")
	_assert_eq(bool(ob_res["ok"]), true, "complete_onboarding succeeds")
	var ob_sv: Dictionary = ob_res["save"]
	_assert_eq(bool(ob_sv["onboarding_done"]), true, "onboarding_done becomes true")
	_assert_eq(String(ob_sv["player_name"]), "Mbak Ani", "player_name trimmed")
	_assert_eq(String(ob_sv["starter_style"]), "hijab", "starter_style saved")
	_assert_eq(Progression.resolve_player_model_path(ob_sv), "res://assets/models/char_art_hijab.glb", "hijab starter resolves char_art_hijab.glb")
	_assert_true(ResourceLoader.exists("res://assets/models/char_art_hijab.glb"), "char_art_hijab.glb exists on disk")
	var bad_ob := SaveStore.deserialize("{\"onboarding_done\": true, \"player_name\": \"\", \"starter_style\": \"hacker\", \"skin_hex\": \"bad\"}")
	_assert_eq(String(bad_ob["player_name"]), "Mbak Sari", "empty player_name falls back to Mbak Sari")
	_assert_eq(String(bad_ob["starter_style"]), "cepol", "invalid starter_style falls back to cepol")
	_assert_eq(Color.html_is_valid(String(bad_ob["skin_hex"])), true, "invalid skin_hex sanitized")

	var rent_sv := ob_sv.duplicate(true)
	rent_sv["day"] = 7
	rent_sv["balance_rp"] = 200000
	rent_sv["last_rent_day"] = 0
	_assert_eq(Progression.should_collect_weekly_rent(rent_sv, CareerTiers.get_tier("kamar_kos")), true, "day 7 live-out triggers weekly kos rent")
	_assert_eq(Progression.should_collect_weekly_rent(rent_sv, CareerTiers.get_tier("cluster_elite")), false, "live-in tier does not charge kos rent")
	var paid_rent := Progression.pay_weekly_rent(rent_sv, true, 120000)
	_assert_eq(bool(paid_rent["ok"]), true, "weekly kos rent payment succeeds")
	_assert_eq(int(paid_rent["save"]["balance_rp"]), 80000, "balance deducted by rent")
	_assert_eq(int(paid_rent["save"]["last_rent_day"]), 7, "last_rent_day updated")
	var later_rent := Progression.pay_weekly_rent(rent_sv, false, 120000)
	_assert_eq(int(later_rent["save"]["pending_rent_rp"]), 135000, "pay later accrues rent + 15000 late fee")
	_assert_eq(Progression.should_collect_weekly_rent(later_rent["save"], CareerTiers.get_tier("kamar_kos")), false, "pay later grants 3-day grace before re-prompting")
	var later_due: Dictionary = later_rent["save"].duplicate(true)
	later_due["day"] = int(later_due["day"]) + 3
	_assert_eq(Progression.should_collect_weekly_rent(later_due, CareerTiers.get_tier("kamar_kos")), true, "pending rent resumes collection after 3-day grace")
	var settled_later := Progression.pay_weekly_rent(later_rent["save"], true, 120000)
	_assert_eq(bool(settled_later["ok"]), true, "paying accumulated pending rent succeeds")
	_assert_eq(int(settled_later["save"]["balance_rp"]), 65000, "balance deducted by 135000 pending rent")
	_assert_eq(int(settled_later["save"]["pending_rent_rp"]), 0, "pending rent cleared after payment")

	# 19. Street Hub Navigation, Empty Private Kos, 0-Chore Exploit Guard & Mood Mechanics
	for t in CareerTiers.TIERS:
		var tid := String(t["id"])
		_assert_eq(NpcRoster.get_home_npcs(tid).size(), 0, "private room has 0 uninvited NPCs for " + tid)
		var scfg: Dictionary = NpcRoster.get_street_config(tid)
		_assert_true(ResourceLoader.exists(String(scfg.get("street_scene", ""))), "street scene exists for " + tid)
		var srect: Rect2 = scfg.get("walk_rect", Rect2())
		var sspawn: Vector3 = scfg.get("player_spawn", Vector3.ZERO)
		var phome: Vector3 = scfg.get("portal_home", Vector3.ZERO)
		var pwork: Vector3 = scfg.get("portal_work", Vector3.ZERO)
		_assert_true(srect.has_point(Vector2(sspawn.x, sspawn.z)), "street spawn inside walk_rect for " + tid)
		_assert_true(srect.has_point(Vector2(phome.x, phome.z)), "portal_home inside walk_rect for " + tid)
		_assert_true(srect.has_point(Vector2(pwork.x, pwork.z)), "portal_work inside walk_rect for " + tid)
		_assert_true(phome.distance_to(pwork) >= 2.0, "street portals separated >=2m for " + tid)
		var snpcs: Array = scfg.get("street_npcs", [])
		_assert_true(snpcs.size() >= 2, "street has >=2 neighbors for " + tid)
		for snpc in snpcs:
			var sp: Vector3 = snpc["pos"]
			_assert_true(srect.has_point(Vector2(sp.x, sp.z)), "street npc inside walk_rect: " + String(snpc["id"]))
			_assert_true(sp.distance_to(sspawn) >= 1.2, "street npc >=1.2m from spawn: " + String(snpc["id"]))
			_assert_true(sp.distance_to(phome) >= 1.0, "street npc >=1.0m from portal_home: " + String(snpc["id"]))
			_assert_true(sp.distance_to(pwork) >= 1.0, "street npc >=1.0m from portal_work: " + String(snpc["id"]))
			_assert_true(not ("Maid " in String(snpc.get("label_en", ""))), "no 'Maid' translation in EN: " + String(snpc["id"]))

	# 0-chore instant-exit exploit blocked (and fired 0-chore still penalizes!)
	var sv_exp := Progression.create_player_save()
	sv_exp["day"] = 3
	var sh_zero := ChoreEngine.create_shift("kamar_kos", MajikanProfiles.get_profile("ibu_kos_melati"), 100)
	var cs_zero := MajikanCall.create_state(MajikanProfiles.get_profile("ibu_kos_melati"))
	var res_zero := Progression.settle_shift(sv_exp, sh_zero, cs_zero)
	_assert_eq(bool(res_zero["ok"]), true, "0-chore abort settles cleanly")
	_assert_eq(bool(res_zero.get("aborted", false)), true, "0-chore non-fired marked aborted")
	_assert_eq(int(res_zero["payout_rp"]), 0, "0-chore exploit awards Rp 0")
	_assert_eq(int(res_zero["xp_gained"]), 0, "0-chore exploit awards 0 XP")
	_assert_eq(int(res_zero["save"]["day"]), 3, "0-chore abort does not advance day")
	_assert_eq(int(res_zero["save"]["completed_shifts"]), 0, "0-chore abort does not increment completed_shifts")

	var cs_zero_fired := cs_zero.duplicate(true)
	cs_zero_fired["fired"] = true
	var res_zf := Progression.settle_shift(sv_exp, sh_zero, cs_zero_fired)
	_assert_eq(bool(res_zf.get("aborted", true)), false, "0-chore fired is NOT treated as free abort")
	_assert_eq(int(res_zf["save"]["fired_count"]), 1, "0-chore fired increments fired_count")
	_assert_eq(int(res_zf["save"]["day"]), 4, "0-chore fired advances day")

	# Partial shift proration (1 of 3 chores)
	var sh_part := ChoreEngine.create_shift("kamar_kos", MajikanProfiles.get_profile("ibu_kos_melati"), 100)
	sh_part = ChoreEngine.complete_chore(sh_part, String(sh_part["assigned_ids"][0]), 0.85, 1)["shift"]
	var res_part := Progression.settle_shift(sv_exp, sh_part, cs_zero)
	var expected_prorated := int(sh_part["earned_rp"]) + int(round(35000.0 / 3.0))
	_assert_eq(int(res_part["payout_rp"]), expected_prorated, "partial 1/3 shift prorates contract pay")

	# Mood speed, +15% morale payout bonus, Upgrade mood_bonus, and per-shift distraction cap
	_assert_true(ChoreEngine.effective_duration("sweep_floor", 1, 85) < ChoreEngine.effective_duration("sweep_floor", 1, 60), "high mood >=80 speeds up chore")
	_assert_true(ChoreEngine.effective_duration("sweep_floor", 1, 20) > ChoreEngine.effective_duration("sweep_floor", 1, 60), "low mood <=25 slows down chore")
	var sv_up := sv_exp.duplicate(true)
	sv_up["unlocked_kos_upgrades"] = ["rak_sepatu", "ac_hemat"]
	_assert_eq(Progression.get_mood_bonus(sv_up), 16, "get_mood_bonus sums upgrade mood bonuses")
	var cs_high_mood := cs_zero.duplicate(true)
	cs_high_mood["mood"] = 85
	var res_morale := Progression.settle_shift(sv_exp, sh_settle, cs_high_mood)
	var res_base_mood := Progression.settle_shift(sv_exp, sh_settle, cs_zero)
	_assert_true(int(res_morale["payout_rp"]) > int(res_base_mood["payout_rp"]), "high mood >=80 grants morale bonus payout")

	var cs_cap := MajikanCall.create_state(MajikanProfiles.get_profile("ibu_kos_melati"))
	cs_cap = MajikanCall.apply_distraction(cs_cap, "playing_game")
	cs_cap = MajikanCall.apply_distraction(cs_cap, "calling_boyfriend")
	var mood_at_cap := int(cs_cap["mood"])
	cs_cap = MajikanCall.apply_distraction(cs_cap, "calling_boyfriend")
	_assert_eq(int(cs_cap["mood"]), mood_at_cap, "3rd distraction in same shift capped")
	_assert_eq(int(cs_cap.get("distractions_used", 0)), 2, "distractions_used capped at 2")

	var bad_mood_save := SaveStore.deserialize('{"mood": 999, "chatted_dates": {"ibu_sari": "day_2", "bad": 123}}')
	_assert_eq(int(bad_mood_save["mood"]), 100, "mood clamped <= 100")
	_assert_eq(String(bad_mood_save["chatted_dates"].get("ibu_sari", "")), "day_2", "valid chatted_dates preserved")
	_assert_eq(bad_mood_save["chatted_dates"].has("bad"), false, "non-string chatted_dates stripped")

	# 20. All 4 Gaps: Atmosphere + 3D Kos Upgrades, Street Traffic, Portraits + Map, Settings + Daily Log
	_assert_eq(ArtAtmosphere.get_phase("shift", 1, 10.0), "pagi", "phase pagi at 10s")
	_assert_eq(ArtAtmosphere.get_phase("shift", 1, 60.0), "siang", "phase siang at 60s")
	_assert_eq(ArtAtmosphere.get_phase("shift", 1, 125.0), "sore", "phase sore at 125s")
	_assert_eq(ArtAtmosphere.get_phase("shift", 1, 180.0), "malam", "phase malam at 180s")
	_assert_eq(ArtAtmosphere.get_weather(3, true), "hujan", "day 3 rainy when weather_fx enabled")
	_assert_eq(ArtAtmosphere.get_weather(3, false), "cerah", "weather forced cerah when weather_fx disabled")

	var kos_ps: PackedScene = load("res://assets/models/kos_room.glb")
	_assert_true(kos_ps != null, "kos_room.glb loads for upgrade visual check")
	if kos_ps != null:
		var kos_inst := kos_ps.instantiate()
		root.add_child(kos_inst)
		ArtAtmosphere.apply_kos_upgrades_visual(kos_inst, [])
		var ac_node := kos_inst.find_child("IndoorAC", true, false) as Node3D
		var fan_node := kos_inst.find_child("FanBlade_0", true, false) as Node3D
		var rc_node := kos_inst.find_child("RiceCookerStand", true, false) as Node3D
		_assert_true(ac_node != null and not ac_node.visible, "IndoorAC hidden before purchase")
		_assert_true(fan_node != null and not fan_node.visible, "FanBlade_0 hidden before purchase")
		_assert_true(rc_node != null and not rc_node.visible, "RiceCookerStand hidden before purchase")
		ArtAtmosphere.apply_kos_upgrades_visual(kos_inst, ["ac_hemat", "kipas_angin", "magic_com_pro", "rak_sepatu", "kasur_empuk"])
		_assert_true(ac_node.visible, "IndoorAC visible after ac_hemat purchase")
		_assert_true(fan_node.visible, "FanBlade_0 visible after kipas_angin purchase")
		_assert_true(rc_node.visible, "RiceCookerStand visible after magic_com_pro purchase")
		_assert_true(kos_inst.find_child("RakSepatu", true, false) != null, "RakSepatu spawned after rak_sepatu purchase")
		root.remove_child(kos_inst)
		kos_inst.free()

	_assert_eq(ArtStreetTraffic.get_traffic_config("kamar_kos").size(), 0, "kampung_gang spawns 0 vehicles")
	var t_p36: Array = ArtStreetTraffic.get_traffic_config("perumahan_36")
	_assert_true(t_p36.size() >= 2, "perumahan_36 spawns cruising traffic")
	for tv in t_p36:
		_assert_true(ArtStreetTraffic.is_lane_safe(float(tv["z"])), "vehicle lane safely outside sidewalk: " + String(tv["id"]))
		_assert_true(ResourceLoader.exists(String(tv["model_path"])), "vehicle model exists: " + String(tv["model_path"]))
	var t_step := t_p36.duplicate(true)
	var x0 := float(t_step[0]["x"])
	ArtStreetTraffic.step_vehicles(t_step, 1.0)
	_assert_true(float(t_step[0]["x"]) != x0, "step_vehicles moves vehicle x")

	var p_a := ArtPortraits.get_portrait("ibu_melati", "strict")
	var p_b := ArtPortraits.get_portrait("ibu_melati", "strict")
	_assert_true(p_a != null and p_a.get_width() >= 48 and p_a.get_height() == p_a.get_width(), "portrait is square ImageTexture (>=48px)")
	_assert_true(p_a == p_b, "portrait cached in static dictionary")
	var sv_map := Progression.create_player_save()
	sv_map["xp"] = 250
	sv_map["active_tier_id"] = "kampung"
	var map_nodes := ArtPortraits.get_map_destinations(sv_map, "home")
	_assert_true(map_nodes.size() >= 8, "map returns places + 5 district tiers")
	_assert_eq(bool(map_nodes[0]["active"]), true, "kos_room marked active in home mode")

	var sv_log := Progression.create_player_save()
	for i_log in range(15):
		sv_log = ArtSettings.append_daily_log(sv_log, {"day": i_log + 1, "kind": "shift", "title_id": "Shift #%d" % (i_log + 1), "title_en": "Shift #%d" % (i_log + 1), "delta_rp": 50000})
	_assert_eq(ArtSettings.get_daily_log(sv_log).size(), ArtSettings.MAX_DAILY_LOG, "daily_log capped at 12 entries")
	sv_log["gfx_quality"] = "low"
	sv_log["weather_fx"] = false
	var sv_rt := SaveStore.deserialize(SaveStore.serialize(sv_log))
	_assert_eq(String(sv_rt["gfx_quality"]), "low", "SaveStore preserves gfx_quality")
	_assert_eq(bool(sv_rt["weather_fx"]), false, "SaveStore preserves weather_fx")
	_assert_eq(ArtSettings.get_daily_log(sv_rt).size(), ArtSettings.MAX_DAILY_LOG, "SaveStore preserves daily_log")

	# 21. Remaining Polish Gaps: Wishlist, Story Chapters, Day-1 Tutorial, Street Patrols + Umbrella, BGM/Rain Loops
	var sv_w := Progression.create_player_save()
	sv_w["balance_rp"] = 500000
	var bw_ok := ArtWishlistStory.buy_wishlist_item(sv_w, "kirim_kampung")
	_assert_eq(bool(bw_ok["ok"]), true, "buy wishlist item succeeds")
	_assert_eq(int(bw_ok["save"]["balance_rp"]), 350000, "wishlist deducts balance")
	_assert_eq(int(bw_ok["save"]["xp"]), 60, "wishlist awards xp bonus")
	var bw_dup := ArtWishlistStory.buy_wishlist_item(bw_ok["save"], "kirim_kampung")
	_assert_eq(bool(bw_dup["ok"]), false, "duplicate wishlist purchase blocked")
	_assert_eq(int(bw_dup["save"]["xp"]), 60, "duplicate wishlist purchase grants 0 extra xp")
	_assert_true(Progression.get_mood_bonus(bw_ok["save"]) >= 5, "wishlist mood_bonus folds into Progression.get_mood_bonus")

	for t_ch in CareerTiers.TIERS:
		var ch_tid := String(t_ch["id"])
		var ch := ArtWishlistStory.get_unseen_chapter(sv_w, ch_tid)
		_assert_true(not ch.is_empty(), "story chapter exists for tier " + ch_tid)
	var sv_seen := ArtWishlistStory.mark_chapter_seen(sv_w, "ch_kamar_kos")
	var ch_second := ArtWishlistStory.get_unseen_chapter(sv_seen, "kamar_kos")
	_assert_eq(String(ch_second.get("id", "")), "ch_kamar_kos_2", "second chapter unlocks after the first is read")
	var sv_seen_both := ArtWishlistStory.mark_chapter_seen(sv_seen, "ch_kamar_kos_2")
	_assert_true(ArtWishlistStory.get_unseen_chapter(sv_seen_both, "kamar_kos").is_empty(), "seen chapters are not repeated")
	_assert_eq(ArtWishlistStory.STORY_CHAPTERS_PART2.size(), 5, "each career tier has a second story chapter")
	_assert_eq(ArtWishlistStory.get_all_story_chapters().size(), 10, "story spine has 10 chapters before the epilogue")
	var seen_story_ids: Array = []
	for story_ch in ArtWishlistStory.get_all_story_chapters():
		var story_id := String(story_ch.get("id", ""))
		_assert_eq(seen_story_ids.has(story_id), false, "story chapter ID is unique: %s" % story_id)
		_assert_true(not String(story_ch.get("title_id", "")).is_empty() and not String(story_ch.get("title_en", "")).is_empty(), "story chapter has ID/EN title: %s" % story_id)
		_assert_true(not String(story_ch.get("body_id", "")).is_empty() and not String(story_ch.get("body_en", "")).is_empty(), "story chapter has ID/EN body: %s" % story_id)
		seen_story_ids.append(story_id)
	_assert_eq(ArtWishlistStory.get_newly_unlocked_chapter_tier(70, 90, sv_w), "kampung", "detects newly unlocked kampung chapter on XP cross")
	_assert_eq(ArtWishlistStory.get_newly_unlocked_chapter_tier(90, 120, sv_w), "", "returns empty when no new tier unlocked")
	var sv_seen_kp := ArtWishlistStory.mark_chapter_seen(sv_w, "ch_kampung")
	sv_seen_kp = ArtWishlistStory.mark_chapter_seen(sv_seen_kp, "ch_kampung_2")
	_assert_eq(ArtWishlistStory.get_newly_unlocked_chapter_tier(70, 90, sv_seen_kp), "", "returns empty when newly unlocked chapter already seen")
	_assert_true(ArtWishlistStory.get_tutorial_hint(0, "id") != "", "tutorial step 0 hint present")
	var sv_tut := ArtWishlistStory.advance_tutorial(sv_w, 2)
	_assert_eq(int(sv_tut["tutorial_step"]), 2, "tutorial advances cleanly")

	# SaveStore backward compatibility for legacy saves (completed_shifts > 0, no tutorial_step)
	var sv_legacy := SaveStore.deserialize('{"completed_shifts": 3, "unlocked_wishlist": ["kirim_kampung", "kirim_kampung", "fake_item"], "seen_chapters": ["ch_kamar_kos", "bogus"], "bgm_enabled": false}')
	_assert_eq(int(sv_legacy["tutorial_step"]), 4, "legacy save with completed_shifts skips Day-1 tutorial")
	_assert_eq((sv_legacy["unlocked_wishlist"] as Array).size(), 1, "SaveStore deduplicates & validates unlocked_wishlist")
	_assert_eq((sv_legacy["seen_chapters"] as Array).size(), 1, "SaveStore validates seen_chapters")
	_assert_eq(bool(sv_legacy["bgm_enabled"]), false, "SaveStore preserves bgm_enabled")
	var sv_legacy_part2 := SaveStore.deserialize('{"seen_chapters": ["ch_kamar_kos_2", "ch_cluster_elite_2", "bogus"]}')
	_assert_eq((sv_legacy_part2["seen_chapters"] as Array).size(), 2, "SaveStore accepts new second-chapter IDs")

	# Street patrols stay inside walk_rect, clear of portals, and pause near player
	var sc_p36 := NpcRoster.get_street_config("perumahan_36")
	var rt_npcs := ArtStreetPatrols.create_runtime_npcs(sc_p36["street_npcs"])
	var wrect_p36: Rect2 = sc_p36["walk_rect"]
	for _step_i in range(25):
		ArtStreetPatrols.step_patrols(rt_npcs, sc_p36, Vector3(-10.0, 0.0, -10.0), 0.25)
	var moved_any := false
	for rnpc in rt_npcs:
		if bool(rnpc["patrol"]):
			moved_any = true
			var rpos: Vector3 = rnpc["pos"]
			_assert_true(wrect_p36.has_point(Vector2(rpos.x, rpos.z)), "patrol stays inside walk_rect: " + String(rnpc["id"]))
			_assert_true(absf(rpos.x - float(sc_p36["portal_home"].x)) >= 0.80, "patrol avoids portal_home: " + String(rnpc["id"]))
			_assert_true(absf(rpos.x - float(sc_p36["portal_work"].x)) >= 0.80, "patrol avoids portal_work: " + String(rnpc["id"]))
	_assert_true(moved_any, "street has >=1 patrolling citizen")

	var test_player := PlayerControllerScene.new()
	var umb := ArtStreetPatrols.sync_player_umbrella(test_player, true)
	_assert_true(umb != null and umb.visible, "umbrella attached and visible when raining")
	ArtStreetPatrols.sync_player_umbrella(test_player, false)
	_assert_eq(umb.visible, false, "umbrella hidden indoors / clear weather")
	test_player.free()

	var bgm_wav := AudioSynth.make_cozy_bgm_loop()
	var rain_wav := AudioSynth.make_rain_loop()
	_assert_eq(bgm_wav.loop_mode, AudioStreamWAV.LOOP_FORWARD, "BGM uses LOOP_FORWARD")
	_assert_true(bgm_wav.loop_end > 44100, "BGM loop_end set to frame count (>2s)")
	_assert_eq(rain_wav.loop_mode, AudioStreamWAV.LOOP_FORWARD, "Rain ambient uses LOOP_FORWARD")
	_assert_true(rain_wav.loop_end > 22050, "Rain loop_end set to frame count (>1s)")

	# 22. Warung-Life Parity Sprint: Mood Start, Level Tip Bonus, NPC 1:1 IDs, Chore Tools & Tap Boost, Tier 1 Room, Dynamic Portraits, 16s BGM & Tactile SFX
	var sv_m := Progression.create_player_save()
	sv_m["balance_rp"] = 500000
	sv_m["mood"] = 72
	sv_m = Progression.buy_kos_upgrade(sv_m, "kasur_empuk")["save"] # +8 mood
	sv_m = Progression.buy_kos_upgrade(sv_m, "kipas_angin")["save"] # +8 mood
	var start_mood := Progression.get_shift_starting_mood(sv_m)
	_assert_true(start_mood >= 80, "shift starting mood incorporates save mood + upgrade bonuses (>=80)")
	var cs_m := MajikanCall.create_state(MajikanProfiles.get_profile("ibu_kos_melati"), start_mood)
	_assert_eq(int(cs_m["mood"]), start_mood, "MajikanCall.create_state uses passed initial_mood instead of hardcoded 50")

	_assert_true(Progression.get_level_tip_bonus(400) > Progression.get_level_tip_bonus(0), "higher player level increases contract tip multiplier")
	_assert_eq(int(CareerTiers.get_tier("perumahan_45")["min_level"]), Progression.level_from_xp(int(CareerTiers.get_tier("perumahan_45")["min_xp"])), "perumahan_45 min_level matches level_from_xp")
	_assert_eq(int(CareerTiers.get_tier("cluster_elite")["min_level"]), Progression.level_from_xp(int(CareerTiers.get_tier("cluster_elite")["min_xp"])), "cluster_elite min_level matches level_from_xp")

	for tier_id in ["kamar_kos", "kampung", "perumahan_36", "perumahan_45", "cluster_elite"]:
		var sc_t := NpcRoster.get_street_config(tier_id)
		for sn in sc_t.get("street_npcs", []):
			var sn_id := String(sn["id"])
			var found_nb := false
			for nb in Neighborhood.NEIGHBORS:
				if String(nb["id"]) == sn_id:
					found_nb = true
					break
			_assert_true(found_nb, "street NPC id exists in Neighborhood.NEIGHBORS: " + sn_id)
	var shift_react := NpcRoster.get_shift_npc_reaction("ibu_melati", "id")
	_assert_true(String(shift_react.get("text", "")) != "", "shift NPC has interactive greeting reaction")

	_assert_eq(String(ChoreEngine.CHORE_TOOLS.get("sweep_floor", "")), "broom", "sweep_floor maps to broom tool prop")
	_assert_true(ChoreEngine.MAX_TAP_BOOSTS_PER_CHORE >= 2 and ChoreEngine.MAX_TAP_BOOSTS_PER_CHORE <= 4, "tap boost per-chore cap prevents instant exploit")
	_assert_eq(String(MajikanProfiles.get_profile("ibu_kos_melati")["work_interior_scene"]), "res://assets/models/kos_neighbor_room.glb", "Tier 1 shift uses distinct kos_neighbor_room.glb")

	var tp2 := PlayerControllerScene.new()
	var tool_node := ArtStreetPatrols.sync_chore_tool(tp2, "broom")
	_assert_true(tool_node != null and tool_node.visible, "chore tool prop attached & visible when cleaning")
	ArtStreetPatrols.sync_chore_tool(tp2, "")
	_assert_eq(tool_node.visible, false, "chore tool prop hidden when idle")
	tp2.free()

	var p_tex := ArtPortraits.get_player_portrait("#C98E66", "#2E7D6B", "hijab", "happy")
	_assert_true(p_tex != null and p_tex.get_width() >= 48, "dynamic player portrait renders (>=48px)")

	var bgm16 := AudioSynth.make_cozy_bgm_loop()
	_assert_true(bgm16.loop_end >= 22050 * 14, "cozy BGM extended to >=14s A/B phrase")
	_assert_true(AudioSynth.make_ui_click().data.size() > 0, "ui click SFX synthesized")
	_assert_true(AudioSynth.make_door_chime().data.size() > 0, "door chime SFX synthesized")
	_assert_true(AudioSynth.make_chore_tick().data.size() > 0, "chore tick SFX synthesized")
	_assert_true(AudioSynth.make_footstep_tick().data.size() > 0, "footstep tick SFX synthesized")

	# 23. Growth, Story Epilogue, Career Ranks & Level-Up Unlocks
	var xpp0 := Progression.get_xp_progress(0)
	_assert_eq(int(xpp0["level"]), 1, "xp 0 is level 1")
	_assert_eq(int(xpp0["xp_in_level"]), 0, "xp 0 in-level is 0")
	_assert_eq(int(xpp0["xp_needed"]), 40, "lv1->lv2 needs 40 xp")
	var xpp50 := Progression.get_xp_progress(50)
	_assert_eq(int(xpp50["level"]), 2, "xp 50 is level 2")
	_assert_eq(int(xpp50["xp_in_level"]), 10, "xp 50 has 10 xp into level 2")
	_assert_eq(int(xpp50["xp_needed"]), 120, "lv2->lv3 needs 120 xp (40..160)")

	_assert_true(int(Progression.KOS_UPGRADES["kipas_angin"]["mood_bonus"]) > 0, "kipas_angin gives positive mood_bonus")
	_assert_eq(Economy.get_career_rank(600, "id"), "ART Profesional", "rank 600")
	_assert_eq(Economy.get_career_rank(1400, "id"), "Housekeeper Teladan", "rank 1400")

	var unlocks := Progression.get_xp_unlocks(70, 90, "id")
	_assert_true(unlocks.size() >= 1, "crossing 80 XP returns unlock summary lines")

	var sv_ep := Progression.create_player_save()
	sv_ep["xp"] = 1400
	_assert_eq(ArtWishlistStory.is_epilogue_unlocked(sv_ep), false, "epilogue locked before all 4 wishlist items")
	sv_ep["unlocked_wishlist"] = ArtWishlistStory.WISHLIST_ITEMS.keys()
	_assert_eq(ArtWishlistStory.is_epilogue_unlocked(sv_ep), true, "epilogue unlocks with cluster_elite + 4 wishlist items")
	var ep := ArtWishlistStory.get_unseen_epilogue(sv_ep)
	_assert_eq(String(ep.get("id", "")), "ch_epilogue", "unseen epilogue returned")
	var sv_ep_seen := ArtWishlistStory.mark_chapter_seen(sv_ep, "ch_epilogue")
	_assert_true(ArtWishlistStory.get_unseen_epilogue(sv_ep_seen).is_empty(), "seen epilogue not repeated")
	var sv_ep_rt := SaveStore.deserialize(SaveStore.serialize(sv_ep_seen))
	_assert_true("ch_epilogue" in (sv_ep_rt["seen_chapters"] as Array), "SaveStore preserves ch_epilogue in seen_chapters")
	_assert_eq(ArtWishlistStory.get_storybook_entries(sv_ep_seen, "id").size(), 11, "storybook lists 10 chapters + epilogue")

	# 24. 1-Month Retention: 7-Day Streak, Clock-Skew Safety, Daily Missions, Shift Events, Badges & Modest Meal Sink
	var sv_r := Progression.create_player_save()
	var sync1 := ArtRetention.sync_daily_login(sv_r, "2026-11-26")
	sv_r = sync1["save"]
	_assert_eq(int(sv_r["login_streak"]), 1, "first login sets streak to 1")
	_assert_eq(bool(sync1["can_claim_streak"]), true, "first login allows streak claim")
	var cl1 := ArtRetention.claim_streak_reward(sv_r, "2026-11-26")
	_assert_eq(bool(cl1["ok"]), true, "day 1 streak reward claimed")
	_assert_true(int(cl1["save"]["balance_rp"]) > 0, "day 1 streak adds Rp")
	var cl_dup := ArtRetention.claim_streak_reward(cl1["save"], "2026-11-26")
	_assert_eq(bool(cl_dup["ok"]), false, "same-day duplicate streak claim blocked")

	var sync2 := ArtRetention.sync_daily_login(cl1["save"], "2026-11-27")
	_assert_eq(int(sync2["save"]["login_streak"]), 2, "consecutive day increments streak to 2")
	var sync_skew := ArtRetention.sync_daily_login(sync2["save"], "2026-11-25")
	_assert_eq(int(sync_skew["save"]["login_streak"]), 2, "backward clock skew preserves streak instead of resetting")
	_assert_eq(bool(sync_skew["can_claim_streak"]), false, "backward clock skew blocks re-claiming earlier streak")
	var cl_skew := ArtRetention.claim_streak_reward(cl1["save"], "2026-11-25")
	_assert_eq(bool(cl_skew["ok"]), false, "backward clock skew cannot re-claim streak reward")
	var sync_gap := ArtRetention.sync_daily_login(sync2["save"], "2026-11-30")
	_assert_eq(int(sync_gap["save"]["login_streak"]), 1, "multi-day gap resets streak to 1")

	var sv_rezeki := Progression.create_player_save()
	sv_rezeki["energy"] = 40
	sv_rezeki["mood"] = 50
	var rezeki_state := ArtRetention.get_board_state(sv_rezeki, "2026-12-01")
	_assert_true(int(rezeki_state["day"]) == 1 and bool(rezeki_state["can_claim"]), "Papan Rezeki starts at stamp 1 with a claim available")
	var rezeki_hemat := ArtRetention.claim_board_reward(sv_rezeki, "2026-12-01", "hemat")
	_assert_true(bool(rezeki_hemat["ok"]) and int(rezeki_hemat["save"]["board_day"]) == 2 and String(rezeki_hemat["save"]["board_marks"]) == "h" and int(rezeki_hemat["reward"]["rp"]) > 0, "Hemat stamp grants Rp and records the chosen track")
	_assert_true(int(rezeki_hemat["save"]["balance_rp"]) > int(sv_rezeki["balance_rp"]) and int(rezeki_hemat["save"]["xp"]) > int(sv_rezeki["xp"]), "Hemat stamp credits balance and XP")
	_assert_eq(bool(ArtRetention.claim_board_reward(rezeki_hemat["save"], "2026-12-01", "tenang")["ok"]), false, "Papan Rezeki blocks a second stamp on the same date")
	var rezeki_tenang := ArtRetention.claim_board_reward(rezeki_hemat["save"], "2026-12-02", "tenang")
	_assert_true(bool(rezeki_tenang["ok"]) and int(rezeki_tenang["save"]["board_day"]) == 3 and String(rezeki_tenang["save"]["board_marks"]) == "ht", "The next date allows the Calm track and records it")
	_assert_true(int(rezeki_tenang["save"]["energy"]) > 40 and int(rezeki_tenang["save"]["mood"]) > 50, "Calm stamp restores mood and energy")
	_assert_eq(bool(ArtRetention.claim_board_reward(rezeki_tenang["save"], "2026-12-01", "hemat")["ok"]), false, "A backward date cannot claim a Papan Rezeki stamp")
	var rezeki_gap := ArtRetention.claim_board_reward(rezeki_tenang["save"], "2026-12-06", "hemat")
	_assert_true(bool(rezeki_gap["ok"]) and int(rezeki_gap["save"]["board_day"]) == 4, "Missed dates do not reset or skip the Papan Rezeki ladder")
	var rezeki_milestone := ArtRetention.get_board_reward(5, "hemat")
	var rezeki_regular := ArtRetention.get_board_reward(4, "hemat")
	_assert_true(bool(rezeki_milestone["milestone"]) and int(rezeki_milestone["rp"]) > int(rezeki_regular["rp"]) and int(rezeki_milestone["xp"]) > int(rezeki_regular["xp"]), "Every fifth stamp is a larger milestone reward")
	var rezeki_cycle := Progression.create_player_save()
	for rezeki_i in range(1, 31):
		var rezeki_date := "2026-12-%02d" % rezeki_i
		var rezeki_res := ArtRetention.claim_board_reward(rezeki_cycle, rezeki_date, "hemat" if rezeki_i % 2 == 0 else "tenang")
		rezeki_cycle = rezeki_res["save"]
	_assert_eq(int(rezeki_cycle["board_cycles"]), 1, "Thirty daily stamps complete one Papan Rezeki cycle")
	_assert_eq(int(rezeki_cycle["board_day"]), 1, "A completed Papan Rezeki cycle resets to stamp 1")
	_assert_true(String(rezeki_cycle["board_marks"]) == "" and bool(ArtRetention.get_board_state(rezeki_cycle, "2026-12-31")["can_claim"]), "A completed cycle restarts cleanly on the next date")
	_assert_eq(bool(ArtRetention.claim_board_reward(rezeki_cycle, "2026-12-30", "hemat")["ok"]), false, "A completed cycle still blocks a duplicate stamp for the same date")
	var rezeki_marked := Progression.create_player_save()
	rezeki_marked["streak_claimed_date"] = "2026-12-01"
	rezeki_marked["daily_missions"] = {"date": "2026-12-01", "progress": {}, "claimed": []}
	_assert_true(ArtRetention.has_unclaimed_daily_reward(rezeki_marked, "2026-12-01"), "Papan Rezeki availability drives the daily reward indicator")
	var rezeki_claimed_marked: Dictionary = ArtRetention.claim_board_reward(rezeki_marked, "2026-12-01", "hemat")["save"]
	_assert_true(not ArtRetention.has_unclaimed_daily_reward(rezeki_claimed_marked, "2026-12-01"), "The daily indicator clears after the Papan Rezeki claim when streak and missions are complete")

	var sv_m2 := ArtRetention.record_mission_progress(sync1["save"], "neighbors", 3, "2026-11-26")
	var missions_today := ArtRetention.get_active_missions(sv_m2, "2026-11-26", "id")
	_assert_eq(missions_today.size(), 3, "3 rotating daily missions generated")
	var sv_m_old := ArtRetention.record_mission_progress(sv_m2, "neighbors", 1, "2026-11-28")
	_assert_eq(String(sv_m_old["daily_missions"]["date"]), "2026-11-28", "mismatched mission date auto-resets")

	var ev_any := ArtRetention.get_shift_event(2, "kampung", "id")
	_assert_true(String(ev_any.get("id", "")) != "", "shift event returned for day/tier")
	_assert_true(float(ev_any.get("pay_mult", 0.0)) > 0.5, "shift event pay_mult valid")

	var sv_bg := Progression.create_player_save()
	sv_bg["completed_shifts"] = 1
	sv_bg["shift_boost_count"] = 5
	sv_bg["xp"] = 1400
	sv_bg["unlocked_wishlist"] = ArtWishlistStory.WISHLIST_ITEMS.keys()
	var bg_res := ArtRetention.evaluate_badges(sv_bg)
	_assert_true((bg_res["newly_unlocked"] as Array).size() >= 3, "badges unlock on milestones")
	_assert_true(int(bg_res["save"]["xp"]) > 1400, "new badges grant +25 XP bonus once")
	var bg_dup := ArtRetention.evaluate_badges(bg_res["save"])
	_assert_eq((bg_dup["newly_unlocked"] as Array).size(), 0, "badges never double-award")

	var sv_ret_rt := SaveStore.deserialize('{"login_streak": 99, "unlocked_badges": ["first_shift", "first_shift", "bogus"], "shift_boost_count": -4}')
	_assert_eq(int(sv_ret_rt["login_streak"]), 7, "SaveStore clamps login_streak 0..7")
	_assert_eq((sv_ret_rt["unlocked_badges"] as Array).size(), 1, "SaveStore deduplicates & validates unlocked_badges")
	_assert_eq(int(sv_ret_rt["shift_boost_count"]), 0, "SaveStore clamps shift_boost_count >= 0")
	var sv_rezeki_rt := SaveStore.deserialize('{"board_day": 99, "board_cycles": -5, "board_claimed_date": "2026-12-01", "board_track": "bogus", "board_marks": "hxhxt"}')
	_assert_eq(int(sv_rezeki_rt["board_day"]), 30, "SaveStore clamps the Papan Rezeki stamp to 1..30")
	_assert_eq(int(sv_rezeki_rt["board_cycles"]), 0, "SaveStore clamps Papan Rezeki cycles to >= 0")
	_assert_eq(String(sv_rezeki_rt["board_track"]), "", "SaveStore rejects unknown Papan Rezeki tracks")
	_assert_eq(String(sv_rezeki_rt["board_marks"]), "hht", "SaveStore keeps only h/t Papan Rezeki stamp marks")

	var sv_meal := Progression.create_player_save()
	sv_meal["day"] = 3
	sv_meal["balance_rp"] = 20000
	var sh_meal := ChoreEngine.create_shift("kamar_kos", MajikanProfiles.get_profile("ibu_kos_melati"), 100)
	sh_meal = ChoreEngine.complete_chore(sh_meal, "make_bed", 0.85, 1)["shift"]
	var cs_meal := MajikanCall.create_state(MajikanProfiles.get_profile("ibu_kos_melati"))
	var res_meal := Progression.settle_shift(sv_meal, sh_meal, cs_meal)
	_assert_eq(int(res_meal["meal_cost_rp"]), 8000, "day >= 3 non-live-in deducts Rp 8,000 meal sink cleanly")
	_assert_eq(int(res_meal["save"]["balance_rp"]), 20000 + int(res_meal["payout_rp"]) - 8000, "meal sink deducted from balance after payout_rp")

	# 25. Vibrant Mobile Color Grading
	var cg_sun := DirectionalLight3D.new()
	var cg_bounce := DirectionalLight3D.new()
	var cg_env := Environment.new()
	var cg_sky_mat := ProceduralSkyMaterial.new()
	var cg_sky := Sky.new()
	cg_sky.sky_material = cg_sky_mat
	cg_env.sky = cg_sky
	ArtAtmosphere.apply_lighting(cg_sun, cg_bounce, cg_env, "siang", "hujan")
	_assert_true(cg_env.adjustment_saturation <= 1.16, "rainy saturation slightly tempered")
	ArtAtmosphere.apply_lighting(cg_sun, cg_bounce, cg_env, "siang", "cerah")
	_assert_true(cg_env.adjustment_enabled, "color adjustment enabled on Environment")
	_assert_true(cg_env.adjustment_saturation >= 1.20, "sunny siang resets & boosts saturation >= 1.20")
	_assert_true(cg_env.ambient_light_energy >= 0.34 and cg_env.ambient_light_energy <= 0.48, "ambient energy stays warm & balanced (0.34..0.48)")
	_assert_true(cg_bounce.light_energy >= 0.28 and cg_bounce.light_energy <= 0.45, "bounce light warm & lifts shadows (0.28..0.45)")
	_assert_true(cg_sky_mat.sky_top_color.b > 0.85, "sunny sky top color vibrant tropical blue")
	cg_sun.free()
	cg_bounce.free()

	# 26. Indonesian Life Rhythm: Clock, Sleep Recharge, Prayer Times, Ramadhan & THR
	_assert_eq(ArtLifeRhythm.format_clock(450), "07:30", "clock formats 450 min as 07:30")
	_assert_eq(ArtLifeRhythm.get_phase_from_minutes(450), "pagi", "07:30 is pagi")
	_assert_eq(ArtLifeRhythm.get_phase_from_minutes(720), "siang", "12:00 is siang")
	_assert_eq(ArtLifeRhythm.get_phase_from_minutes(930), "sore", "15:30 is sore")
	_assert_eq(ArtLifeRhythm.get_phase_from_minutes(1140), "malam", "19:00 is malam")
	_assert_eq(ArtLifeRhythm.get_season(9), "biasa", "day 9 is biasa")
	_assert_eq(ArtLifeRhythm.get_season(10), "ramadhan", "day 10 is ramadhan")
	_assert_eq(ArtLifeRhythm.get_season(16), "lebaran", "day 16 is lebaran")

	var sh_low_e := ChoreEngine.create_shift("kamar_kos", MajikanProfiles.get_profile("ibu_kos_melati"), 100, 42)
	_assert_eq(int(sh_low_e["energy"]), 42, "4-arg create_shift uses persistent initial_energy")
	var sv_sl := Progression.create_player_save()
	sv_sl["energy"] = 30
	sv_sl["mood"] = 50
	sv_sl["day"] = 1
	var sh_sl := ChoreEngine.create_shift("kamar_kos", MajikanProfiles.get_profile("ibu_kos_melati"), 100, 30)
	sh_sl = ChoreEngine.complete_chore(sh_sl, "make_bed", 0.85, 1)["shift"]
	var res_sl := Progression.settle_shift(sv_sl, sh_sl, MajikanCall.create_state(MajikanProfiles.get_profile("ibu_kos_melati")))
	_assert_true(int(res_sl["save"]["energy"]) < 30, "settle_shift persists drained energy")
	_assert_eq(bool(res_sl["save"]["worked_since_sleep"]), true, "settle_shift marks worked_since_sleep")
	var sl_after_work := ArtLifeRhythm.sleep_in_bed(res_sl["save"], [])
	_assert_eq(int(sl_after_work["save"]["energy"]), 100, "sleep_in_bed recharges energy to 100")
	_assert_eq(int(sl_after_work["save"]["day"]), 2, "sleep after shift does not double-increment day")
	_assert_eq(bool(sl_after_work["save"]["worked_since_sleep"]), false, "sleep clears worked_since_sleep")
	var sl_rest_only := ArtLifeRhythm.sleep_in_bed(sl_after_work["save"], [])
	_assert_eq(int(sl_rest_only["save"]["day"]), 3, "rest-only sleep advances day by 1")

	var sv_ram := Progression.create_player_save()
	sv_ram["day"] = 10
	sv_ram["balance_rp"] = 30000
	var sh_ram := ChoreEngine.create_shift("kamar_kos", MajikanProfiles.get_profile("ibu_kos_melati"), 100)
	sh_ram = ChoreEngine.complete_chore(sh_ram, "make_bed", 0.85, 1)["shift"]
	var res_ram := Progression.settle_shift(sv_ram, sh_ram, MajikanCall.create_state(MajikanProfiles.get_profile("ibu_kos_melati")))
	_assert_eq(int(res_ram["meal_cost_rp"]), 0, "Ramadhan daytime waives lunch meal sink")

	var sv_pr := Progression.create_player_save()
	sv_pr["day"] = 10
	sv_pr["energy"] = 50
	sv_pr["mood"] = 60
	sv_pr["game_minutes"] = 1080
	var pr1 := ArtLifeRhythm.perform_prayer(sv_pr, "maghrib", 10)
	_assert_eq(bool(pr1["ok"]), true, "first maghrib prayer succeeds")
	_assert_eq(int(pr1["save"]["mood"]), 87, "ramadhan maghrib prayer + buka puasa boosts mood (+12 + 15)")
	_assert_eq(int(pr1["save"]["energy"]), 70, "ramadhan maghrib grants +20 takjil energy once")
	var pr_dup := ArtLifeRhythm.perform_prayer(pr1["save"], "maghrib", 10)
	_assert_eq(bool(pr_dup["ok"]), false, "same prayer cannot be farmed twice same day")
	var tak_dup := ArtLifeRhythm.claim_takjil(pr1["save"], 10)
	_assert_eq(bool(tak_dup["ok"]), false, "cannot double-dip takjil after ramadhan maghrib")

	var sv_thr := Progression.create_player_save()
	sv_thr["day"] = 16
	sv_thr["balance_rp"] = 10000
	var thr1 := ArtLifeRhythm.claim_thr_if_eligible(sv_thr)
	_assert_eq(bool(thr1["ok"]), true, "Day 16 Lebaran grants THR bonus")
	_assert_eq(int(thr1["bonus_rp"]), 150000, "kamar_kos THR is Rp 150,000")
	var thr_dup := ArtLifeRhythm.claim_thr_if_eligible(thr1["save"])
	_assert_eq(bool(thr_dup["ok"]), false, "THR cannot be claimed twice in same cycle")

	var sv_lr_rt := SaveStore.deserialize('{"thr_claimed_cycle": -1, "game_minutes": 9999, "energy": -5}')
	_assert_eq(int(sv_lr_rt["thr_claimed_cycle"]), -1, "SaveStore preserves signed thr_claimed_cycle == -1")
	_assert_eq(int(sv_lr_rt["game_minutes"]), 1439, "SaveStore clamps game_minutes 0..1439")
	_assert_eq(int(sv_lr_rt["energy"]), 0, "SaveStore clamps energy >= 0")

	# 27. Warung-Life Warm OmniLight3D Pools
	var rl_day: Array = ArtAtmosphere.get_room_lights_config("siang")
	var rl_night: Array = ArtAtmosphere.get_room_lights_config("malam")
	_assert_eq(rl_day.size(), 2, "room has 2 warm OmniLight3D pools")
	_assert_true(float(rl_night[0]["energy"]) > float(rl_day[0]["energy"]), "room lamp warms up at night")
	var sl_day: Array = ArtAtmosphere.get_street_lights_config("siang")
	var sl_night: Array = ArtAtmosphere.get_street_lights_config("malam")
	_assert_true(sl_night.size() <= 3 and sl_night.size() >= 2, "street light pool count <= 3 for mobile perf")
	_assert_true(float(sl_night[0]["energy"]) > float(sl_day[0]["energy"]), "streetlamp glow ramps up at night")

	# 28. Smooth HD Visuals: Character Rim Polish + Idempotent Contact Shadow
	var sv_char := Node3D.new()
	var sv_mi := MeshInstance3D.new()
	var sv_box := BoxMesh.new()
	var sv_mat := StandardMaterial3D.new()
	sv_mat.albedo_color = Color(0.2, 0.7, 0.4)
	sv_box.material = sv_mat
	sv_mi.mesh = sv_box
	sv_char.add_child(sv_mi)
	ArtSceneVisuals.apply_character_polish(sv_char)
	var polished_mat := sv_mi.get_active_material(0) as StandardMaterial3D
	_assert_true(polished_mat != null and polished_mat.rim_enabled, "apply_character_polish enables subtle rim light")
	_assert_true(polished_mat != null and polished_mat.rim <= 0.08 and polished_mat.roughness >= 0.72, "character polish keeps rim subtle (<=0.08) and matte roughness (>=0.72)")
	ArtSceneVisuals.attach_contact_shadow(sv_char, 0.38)
	ArtSceneVisuals.attach_contact_shadow(sv_char, 0.38)
	var cs_count := 0
	for ch in sv_char.get_children():
		if ch.name == "_ContactShadow":
			cs_count += 1
	_assert_eq(cs_count, 1, "attach_contact_shadow is idempotent (exactly 1 _ContactShadow)")
	var cs_node := sv_char.find_child("_ContactShadow", false, false) as MeshInstance3D
	_assert_true(cs_node != null and cs_node.position.y >= 0.025, "contact shadow sits at y >= 0.025 above rugs")
	_assert_eq(cs_node.cast_shadow, GeometryInstance3D.SHADOW_CASTING_SETTING_OFF, "contact shadow does not cast directional shadow")
	sv_char.free()

	# 29. Unique NPC Cast (no duplicate model_path, no Player char_art reuse) + Lightmap UV2 binding
	var expected_chars := [
		"res://assets/models/char_art.glb",
		"res://assets/models/char_art_hijab.glb",
		"res://assets/models/char_art_pro.glb",
		"res://assets/models/char_art_elite.glb",
		"res://assets/models/char_ibu.glb",
		"res://assets/models/char_kakak.glb",
		"res://assets/models/char_budi.glb",
		"res://assets/models/char_dewi.glb",
		"res://assets/models/char_pak_rt.glb",
		"res://assets/models/char_ojek.glb",
		"res://assets/models/char_kurir.glb",
		"res://assets/models/char_pelajar.glb",
		"res://assets/models/char_hendra.glb",
		"res://assets/models/char_rina.glb",
		"res://assets/models/char_agus.glb",
	]
	for cp in expected_chars:
		_assert_true(ResourceLoader.exists(cp), "character model exists: " + cp)
	for tier_k in ["kos", "kampung", "perumahan_36", "perumahan_45", "cluster_elite"]:
		var st_npcs: Array = ArtNpcRoster.get_street_config(tier_k).get("street_npcs", [])
		var seen_st := {}
		for n in st_npcs:
			var mp := String(n.get("model_path", ""))
			_assert_true(mp != "res://assets/models/char_art.glb", tier_k + " street NPC must not reuse player green daster: " + mp)
			_assert_true(not seen_st.has(mp), tier_k + " street NPC model_path must be unique: " + mp)
			seen_st[mp] = true
		var sh_npcs: Array = ArtNpcRoster.get_shift_npcs(tier_k)
		var seen_sh := {}
		for n in sh_npcs:
			var mp := String(n.get("model_path", ""))
			_assert_true(mp != "res://assets/models/char_art.glb", tier_k + " shift NPC must not reuse player green daster: " + mp)
			_assert_true(not seen_sh.has(mp), tier_k + " shift NPC model_path must be unique: " + mp)
			seen_sh[mp] = true
	var lm_root := Node3D.new()
	var lm_no_uv2 := MeshInstance3D.new()
	var lm_box := BoxMesh.new()
	lm_box.material = StandardMaterial3D.new()
	lm_no_uv2.mesh = lm_box
	lm_root.add_child(lm_no_uv2)
	var lm_with_uv2 := MeshInstance3D.new()
	var arr := []
	arr.resize(Mesh.ARRAY_MAX)
	arr[Mesh.ARRAY_VERTEX] = PackedVector3Array([Vector3.ZERO, Vector3.RIGHT, Vector3.FORWARD])
	arr[Mesh.ARRAY_TEX_UV] = PackedVector2Array([Vector2.ZERO, Vector2.RIGHT, Vector2.DOWN])
	arr[Mesh.ARRAY_TEX_UV2] = PackedVector2Array([Vector2.ZERO, Vector2.RIGHT, Vector2.DOWN])
	var am := ArrayMesh.new()
	am.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arr)
	am.surface_set_material(0, StandardMaterial3D.new())
	lm_with_uv2.mesh = am
	lm_root.add_child(lm_with_uv2)
	var lm_img := Image.create(8, 8, false, Image.FORMAT_RGBA8)
	lm_img.fill(Color(0.8, 0.78, 0.75, 1.0))
	var lm_tex := ImageTexture.create_from_image(lm_img)
	ArtSceneVisuals.apply_lightmap(lm_root, lm_tex)
	var m_no := lm_no_uv2.get_active_material(0) as StandardMaterial3D
	var m_yes := lm_with_uv2.get_active_material(0) as StandardMaterial3D
	_assert_true(m_no != null and not m_no.detail_enabled, "apply_lightmap skips meshes without UV2")
	_assert_true(m_yes != null and m_yes.detail_enabled, "apply_lightmap enables detail on meshes with UV2")
	_assert_eq(m_yes.detail_uv_layer, BaseMaterial3D.DETAIL_UV_2, "apply_lightmap binds DETAIL_UV_2")
	_assert_eq(m_yes.detail_blend_mode, BaseMaterial3D.BLEND_MODE_MUL, "apply_lightmap uses BLEND_MODE_MUL")
	lm_root.free()

	# 30. Real Human MakeHuman Cast + High-Contrast GI + Clean World (v2 Overhaul)
	_assert_true(ResourceLoader.exists("res://assets/lightmaps/kampung_gang_lightmap.png"), "kampung_gang_lightmap.png exists in non-excluded lightmaps dir")
	_assert_true(ResourceLoader.exists("res://assets/lightmaps/kos_room_lightmap.png"), "kos_room_lightmap.png exists in non-excluded lightmaps dir")
	var ep_txt := FileAccess.get_file_as_string("res://export_presets.cfg")
	_assert_true(not ("assets/lightmaps" in ep_txt), "export_presets.cfg does not exclude assets/lightmaps/")
	var gang_ps := load("res://assets/models/kampung_gang.glb") as PackedScene
	if gang_ps != null:
		var gang_inst := gang_ps.instantiate()
		var uv2_count := 0
		var st_stack := [gang_inst]
		while st_stack.size() > 0:
			var sn = st_stack.pop_back()
			if sn is MeshInstance3D and sn.mesh is ArrayMesh:
				for s in range(sn.mesh.get_surface_count()):
					if (sn.mesh.surface_get_format(s) & Mesh.ARRAY_FORMAT_TEX_UV2) != 0:
						uv2_count += 1
			for c in sn.get_children():
				st_stack.append(c)
		_assert_true(uv2_count >= 10, "kampung_gang.glb exports UV2 TEXCOORD_1 on architectural meshes (got %d)" % uv2_count)
		gang_inst.free()
	var kos_lm_img := Image.load_from_file(ProjectSettings.globalize_path("res://assets/lightmaps/kos_room_lightmap.png"))
	if kos_lm_img != null:
		var min_l := 1.0
		var max_l := 0.0
		for py in range(0, kos_lm_img.get_height(), 8):
			for px in range(0, kos_lm_img.get_width(), 8):
				var col := kos_lm_img.get_pixel(px, py)
				var lum := col.get_luminance()
				if lum < min_l:
					min_l = lum
				if lum > max_l:
					max_l = lum
		_assert_true(min_l <= 0.44 and (max_l - min_l) >= 0.45, "kos_room_lightmap has rich GI contrast (min=%.2f max=%.2f)" % [min_l, max_l])
	var art_ps := load("res://assets/models/char_art.glb") as PackedScene
	if art_ps != null:
		var art_inst := art_ps.instantiate()
		_assert_true(art_inst.find_child("Mannequin_F", true, false) == null, "char_art replaced old Mannequin_F dummy")
		var ap_art := art_inst.find_child("AnimationPlayer", true, false) as AnimationPlayer
		_assert_true(ap_art != null, "char_art has AnimationPlayer")
		if ap_art != null:
			var anim_str := ",".join(ap_art.get_animation_list()).to_lower()
			_assert_true("idle" in anim_str and "walk" in anim_str, "char_art has idle and walk clips")
			_assert_true(("fixing" in anim_str or "clean" in anim_str) and ("celebrat" in anim_str or "jump" in anim_str), "char_art has clean and celebrate clips")
		art_inst.free()
	var hs_test := preload("res://src/scenes/chore_hotspot.gd").new()
	hs_test.setup("sweep", "Sapu", "Sweep", Vector3.ZERO)
	var hs_ring := hs_test.get_child(0) as MeshInstance3D
	_assert_true(hs_ring != null and hs_ring.mesh is TorusMesh and hs_test.position.y >= 0.045, "chore_hotspot uses elevated emerald TorusMesh ring above floor/rugs")
	hs_test.free()

	# 31. Full-Game GI Lightmaps (all 10 stages) + App Icon + iOS CI
	var gi_stages := [
		"kos_room",
		"kampung_gang",
		"kampung_street",
		"cluster_elite_street",
		"kos_neighbor_room",
		"room_kampung_house",
		"room_majikan_living",
		"room_elite_living",
		"kamar_art_small",
		"kamar_art_large",
	]
	for st_name in gi_stages:
		var lm_p := "res://assets/lightmaps/%s_lightmap.png" % st_name
		_assert_true(ResourceLoader.exists(lm_p), "lightmap exists for stage: " + st_name)
		var st_ps := load("res://assets/models/%s.glb" % st_name) as PackedScene
		_assert_true(st_ps != null, "stage glb loads: " + st_name)
		if st_ps != null:
			var st_inst := st_ps.instantiate()
			var st_uv2 := 0
			var st_q := [st_inst]
			while st_q.size() > 0:
				var nd = st_q.pop_back()
				if nd is MeshInstance3D and nd.mesh is ArrayMesh:
					for s in range(nd.mesh.get_surface_count()):
						if (nd.mesh.surface_get_format(s) & Mesh.ARRAY_FORMAT_TEX_UV2) != 0:
							st_uv2 += 1
				for ch in nd.get_children():
					st_q.append(ch)
			_assert_true(st_uv2 >= 5, "%s exports UV2 TEXCOORD_1 (>=5 surfaces, got %d)" % [st_name, st_uv2])
			st_inst.free()
		var abs_lm := ProjectSettings.globalize_path(lm_p)
		if FileAccess.file_exists(abs_lm):
			var lmi := Image.load_from_file(abs_lm)
			if lmi != null:
				var mn := 1.0
				var mx := 0.0
				for py in range(0, lmi.get_height(), 16):
					for px in range(0, lmi.get_width(), 16):
						var lv := lmi.get_pixel(px, py).get_luminance()
						mn = minf(mn, lv)
						mx = maxf(mx, lv)
				_assert_true(mn >= 0.25 and (mx - mn) >= 0.28, "%s lightmap contrast valid (min=%.2f max=%.2f)" % [st_name, mn, mx])

	_assert_true(String(ProjectSettings.get_setting("application/config/icon", "")) == "res://assets/icon.png", "project.godot sets application/config/icon")
	_assert_true(ResourceLoader.exists("res://assets/icon.png"), "res://assets/icon.png exists for Android/iOS/PWA")
	_assert_true("platform=\"iOS\"" in ep_txt, "export_presets.cfg includes iOS export preset")
	_assert_true(FileAccess.file_exists(ProjectSettings.globalize_path("res://../.github/workflows/ios-build.yml")), "iOS macOS GitHub workflow exists")

	# 32. Production HD Visual Core (AgX, RID-Cached Unified Pass, Layer-0 Sharpen, Atmosphere Sync)
	_assert_true(ResourceLoader.exists("res://shaders/hd_detail.gdshader"), "hd_detail.gdshader exists")
	_assert_true(ResourceLoader.exists("res://shaders/hd_sharpen.gdshader"), "hd_sharpen.gdshader exists")
	var hd_detail_sh := load("res://shaders/hd_detail.gdshader") as Shader
	var hd_sharp_sh := load("res://shaders/hd_sharpen.gdshader") as Shader
	_assert_true(hd_detail_sh != null and hd_sharp_sh != null, "HD production shaders load")

	var cache_test := {}
	var shared_mat := StandardMaterial3D.new()
	shared_mat.resource_name = "FloorTile"
	var m1 := MeshInstance3D.new()
	var m2 := MeshInstance3D.new()
	var arr_lm := []
	arr_lm.resize(Mesh.ARRAY_MAX)
	arr_lm[Mesh.ARRAY_VERTEX] = PackedVector3Array([Vector3.ZERO, Vector3.RIGHT, Vector3.FORWARD])
	arr_lm[Mesh.ARRAY_TEX_UV] = PackedVector2Array([Vector2.ZERO, Vector2.RIGHT, Vector2.DOWN])
	arr_lm[Mesh.ARRAY_TEX_UV2] = PackedVector2Array([Vector2.ZERO, Vector2.RIGHT, Vector2.DOWN])
	arr_lm[Mesh.ARRAY_COLOR] = PackedColorArray([Color.WHITE, Color.WHITE, Color.WHITE])
	var am_lm := ArrayMesh.new()
	am_lm.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arr_lm)
	am_lm.surface_set_material(0, shared_mat)
	m1.name = "FloorSlab"
	m1.mesh = am_lm
	m2.name = "FloorTrim"
	m2.mesh = am_lm
	var test_root := Node3D.new()
	test_root.add_child(m1)
	test_root.add_child(m2)
	var ol_mat := ArtSceneVisuals.ensure_detail_outline_material()
	_assert_true(ol_mat != null, "ensure_detail_outline_material returns ShaderMaterial")
	var lm_u_img := Image.create(8, 8, false, Image.FORMAT_RGBA8)
	lm_u_img.fill(Color(0.8, 0.78, 0.75, 1.0))
	var lm_u_tex := ImageTexture.create_from_image(lm_u_img)
	ArtSceneVisuals.apply_unified_material_pass(test_root, true, false, ol_mat, cache_test, lm_u_tex, true)
	var ov1 := m1.get_surface_override_material(0) as StandardMaterial3D
	var ov2 := m2.get_surface_override_material(0) as StandardMaterial3D
	_assert_true(ov1 != null and ov1 == ov2, "RID material cache shares override across matching surfaces")
	_assert_true(absf(ov1.roughness - 0.56) < 0.01 and ov1.metallic_specular <= 0.26, "floor tile gets satin 0.56 roughness without harsh glare hotspot")
	_assert_true(ov1.detail_enabled and ov1.detail_albedo == lm_u_tex, "unified pass folds UV2 lightmap cleanly")
	_assert_true(ov1.vertex_color_use_as_albedo, "unified pass folds COLOR_0 AO cleanly")
	test_root.free()

	var mg_ps := load("res://scenes/main_game.tscn") as PackedScene
	_assert_true(mg_ps != null, "main_game.tscn loads")
	if mg_ps != null:
		var mg_inst := mg_ps.instantiate()
		var wenv := mg_inst.find_child("WorldEnvironment", true, false) as WorldEnvironment
		var sunl := mg_inst.find_child("SunLight", true, false) as DirectionalLight3D
		var sp_layer := mg_inst.find_child("SharpenPost", true, false) as CanvasLayer
		var hud_layer := mg_inst.find_child("HUD", true, false) as CanvasLayer
		_assert_true(wenv != null and wenv.environment.tonemap_mode == Environment.TONE_MAPPER_AGX, "main_game uses AgX tonemapper")
		_assert_true(wenv != null and wenv.environment.glow_bloom <= 0.08, "main_game keeps bloom subtle (<= 0.08)")
		_assert_true(sunl != null and sunl.directional_shadow_mode == DirectionalLight3D.SHADOW_ORTHOGONAL, "main_game uses tight orthogonal shadow map")
		_assert_true(sp_layer != null and hud_layer != null and sp_layer.layer == 0 and sp_layer.layer < hud_layer.layer, "SharpenPost sits on layer 0 below HUD")
		mg_inst.free()

	_assert_true("MagicComBody" in ArtAtmosphere.RICE_COOKER_NODES, "Atmosphere RICE_COOKER_NODES covers Formula 2 MagicComBody")
	_assert_true("FanHubBadge" in ArtAtmosphere.FAN_NODES, "Atmosphere FAN_NODES covers Formula 2 FanHubBadge")

	# 33. Formula 1 Cast Rollout (15 Characters: Casual Walk Posture, Sculpted Hair, Zero Sphere Caps, Vert Budget)
	var hero_chars := ["char_art", "char_art_hijab", "char_art_pro", "char_art_elite"]
	var npc_chars := ["char_ibu", "char_kakak", "char_budi", "char_dewi", "char_pak_rt", "char_ojek", "char_kurir", "char_pelajar", "char_hendra", "char_rina", "char_agus"]
	for cname in hero_chars + npc_chars:
		var c_ps := load("res://assets/models/%s.glb" % cname) as PackedScene
		_assert_true(c_ps != null, "character loads: " + cname)
		if c_ps != null:
			var ci := c_ps.instantiate()
			var split_verts := 0
			var has_sphere_cap := false
			var cq := [ci]
			while cq.size() > 0:
				var cnode = cq.pop_back()
				if cnode is MeshInstance3D:
					var cmi := cnode as MeshInstance3D
					var nm := cmi.name.to_lower()
					if "haircap" in nm or "ponytailcap" in nm or "cepolbun" in nm:
						has_sphere_cap = true
					if cmi.mesh != null:
						for s in range(cmi.mesh.get_surface_count()):
							split_verts += cmi.mesh.surface_get_arrays(s)[Mesh.ARRAY_VERTEX].size()
				for ch in cnode.get_children():
					cq.append(ch)
			var cap_limit := 14500 if (cname in hero_chars) else 10500
			_assert_true(split_verts <= cap_limit, "%s split verts (%d) <= %d" % [cname, split_verts, cap_limit])
			if cname in ["char_art", "char_art_pro", "char_art_elite", "char_dewi", "char_pelajar"]:
				_assert_true(not has_sphere_cap, "%s replaces sphere HairCap with sculpted hair" % cname)
			ci.free()

	var walk_ps := load("res://assets/models/char_art.glb") as PackedScene
	if walk_ps != null:
		var wi := walk_ps.instantiate()
		root.add_child(wi)
		var wap := wi.find_child("AnimationPlayer", true, false) as AnimationPlayer
		var wskel := wi.find_child("Skeleton3D", true, false) as Skeleton3D
		_assert_true(wap != null and wskel != null, "char_art has AnimationPlayer + Skeleton3D")
		if wap != null and wskel != null:
			var w_clip := ""
			for aname in wap.get_animation_list():
				if aname.to_lower() == "walk" or aname.to_lower().begins_with("walk_"):
					w_clip = aname
					break
			_assert_true(w_clip != "", "char_art has Walk clip")
			if w_clip != "":
				wap.play(w_clip)
				wap.seek(0.25, true)
				wap.advance(0.0)
				var b_sp := wskel.find_bone("spine_01")
				var b_nk := wskel.find_bone("neck_01")
				var b_la := wskel.find_bone("lowerarm_l")
				var b_ra := wskel.find_bone("lowerarm_r")
				_assert_true(b_sp >= 0 and b_nk >= 0 and b_la >= 0 and b_ra >= 0, "char_art skeleton has spine/neck/lowerarm bones")
				if b_sp >= 0 and b_nk >= 0 and b_la >= 0 and b_ra >= 0:
					var sp_deg := rad_to_deg(wskel.get_bone_pose_rotation(b_sp).get_angle())
					var nk_deg := rad_to_deg(wskel.get_bone_pose_rotation(b_nk).get_angle())
					var la_deg := rad_to_deg(wskel.get_bone_pose_rotation(b_la).get_angle())
					var ra_deg := rad_to_deg(wskel.get_bone_pose_rotation(b_ra).get_angle())
					_assert_true(sp_deg < 10.0 and nk_deg < 10.0, "char_art Walk upright spine/neck (<10 deg, got %.1f/%.1f)" % [sp_deg, nk_deg])
					_assert_true(la_deg < 40.0 and ra_deg < 40.0, "char_art Walk relaxed elbows (<40 deg, got %.1f/%.1f)" % [la_deg, ra_deg])
		root.remove_child(wi)
		wi.free()

	# 34. Reactive Dialogue, Story Milestones & Chore Juice
	var g_rain_id: String = Neighborhood.get_reactive_greeting("bang_ojek", "kamar_kos", "pagi", "hujan", "id")
	var g_rain_en: String = Neighborhood.get_reactive_greeting("bang_ojek", "kamar_kos", "pagi", "hujan", "en")
	var g_sun_id: String = Neighborhood.get_reactive_greeting("bang_ojek", "kamar_kos", "pagi", "cerah", "id")
	_assert_true(g_rain_id != "" and g_rain_id != g_sun_id and ("hujan" in g_rain_id.to_lower()), "Bang Ojek reacts to rain in Indonesian")
	_assert_true(g_rain_en != "" and ("rain" in g_rain_en.to_lower()) and not ("hujan" in g_rain_en.to_lower()), "Bang Ojek reacts to rain in English without ID leak")

	var g_elite_id: String = Neighborhood.get_reactive_greeting("pak_rt", "cluster_elite", "siang", "cerah", "id")
	var g_kos_id: String = Neighborhood.get_reactive_greeting("pak_rt", "kamar_kos", "siang", "cerah", "id")
	_assert_true(g_elite_id != g_kos_id and ("elite" in g_elite_id.to_lower()), "Pak RT reacts to Cluster Elite career growth")

	var g_night_id: String = Neighborhood.get_reactive_greeting("mbak_dewi", "kamar_kos", "malam", "cerah", "id")
	var g_day_id: String = Neighborhood.get_reactive_greeting("mbak_dewi", "kamar_kos", "pagi", "cerah", "id")
	_assert_true(g_night_id != g_day_id, "Mbak Dewi reacts to malam/night phase")

	for t_dict in CareerTiers.TIERS:
		var tid := String(t_dict["id"])
		var q_id: String = ArtWishlistStory.get_tier_milestone_quote(tid, "id")
		var q_en: String = ArtWishlistStory.get_tier_milestone_quote(tid, "en")
		_assert_true(q_id.length() > 15 and q_en.length() > 15 and q_id != q_en, "Milestone quote localized for " + tid)

	var mg_txt := FileAccess.get_file_as_string("res://src/scenes/main_game.gd")
	_assert_true("get_reactive_greeting" in mg_txt, "main_game uses ArtNeighborhood.get_reactive_greeting")
	_assert_true("_cam_punch" in mg_txt, "main_game includes chore completion micro-camera punch")
	var elite_npcs: Array = NpcRoster.get_shift_npcs("cluster_elite")
	for enpc in elite_npcs:
		if String(enpc.get("id", "")) == "kakak_nadine":
			var npos: Vector3 = enpc.get("pos", Vector3.ZERO)
			_assert_true(npos.x < 0.0, "Kakak Nadine spawns clear of cluster_elite marble kitchen island")

	# 35. Round-1 Core: Multi-Slot Save, Remittance Deadline, Cutscenes, Guides, Supply Cart, Kasbon & Spotlights
	_assert_eq(SaveStore.SLOT_COUNT, 3, "SaveStore exposes 3 save slots")
	_assert_eq(SaveStore.get_slot_path(1), SaveStore.DEFAULT_PATH, "Slot 1 mirrors DEFAULT_PATH for backward compatibility")
	_assert_eq(SaveStore.get_slot_path(99), SaveStore.get_slot_path(3), "Out-of-range slot clamps to slot 3")
	var mig_sv := SaveStore.sanitize({"completed_shifts": 2})
	_assert_true(bool(mig_sv.get("guide_seen", false)), "Returning players with completed_shifts > 0 skip guide_seen")
	var slot_sv := Progression.create_player_save()
	slot_sv["player_name"] = "Mbak Uji"
	slot_sv["balance_rp"] = 95000
	_assert_true(SaveStore.save_to_slot(slot_sv, 2), "save_to_slot(2) succeeds")
	var loaded_s2 := SaveStore.load_from_slot(2)
	_assert_eq(String(loaded_s2.get("player_name", "")), "Mbak Uji", "load_from_slot(2) restores slot data")
	_assert_true(SaveStore.list_save_slots("id").size() == 3, "list_save_slots returns 3 slot summaries")
	SaveStore.delete_slot(2)

	# Remittance goal & exploit guards
	var rem_sv := Progression.create_player_save()
	rem_sv["balance_rp"] = 200000
	var r_neg := ArtWishlistStory.send_remittance(rem_sv, -50000)
	_assert_true(not bool(r_neg["ok"]), "send_remittance rejects negative amount")
	var r_over := ArtWishlistStory.send_remittance(rem_sv, 250000)
	_assert_true(not bool(r_over["ok"]), "send_remittance rejects > balance_rp")
	var r_part := ArtWishlistStory.send_remittance(rem_sv, 50000)
	_assert_true(bool(r_part["ok"]), "send_remittance accepts partial 50k transfer")
	rem_sv = r_part["save"]
	_assert_eq(int(rem_sv["balance_rp"]), 150000, "partial remittance deducts balance")
	_assert_eq(int(rem_sv["remittance_sent_rp"]), 50000, "partial remittance increments sent_rp")
	var r_done := ArtWishlistStory.send_remittance(rem_sv, 100000)
	_assert_true(bool(r_done["ok"]) and bool(r_done["goal_completed"]), "completing 150k triggers goal_completed")
	rem_sv = r_done["save"]
	_assert_true("kirim_kampung" in rem_sv["unlocked_wishlist"], "150k remittance unlocks kirim_kampung once")
	var xp_after_rem := int(rem_sv["xp"])
	var r_repeat := ArtWishlistStory.send_remittance(rem_sv, 10000)
	_assert_true(not bool(r_repeat["ok"]) and int(rem_sv["xp"]) == xp_after_rem, "repeat remittance after goal completed cannot farm XP")
	var rem_stat_id := ArtWishlistStory.get_remittance_goal_status(rem_sv, "id")
	_assert_true(bool(rem_stat_id["completed"]) and int(rem_stat_id["deadline_day"]) == 10, "remittance status tracks deadline_day=10")

	# Intro cutscene beats & Panduan 1/2 guides (clean ID/EN)
	var beats_id := ArtWishlistStory.get_intro_cutscene_beats("Sari", "id")
	var beats_en := ArtWishlistStory.get_intro_cutscene_beats("Sari", "en")
	_assert_eq(beats_id.size(), 3, "Intro cutscene has 3 Indonesian beats")
	_assert_eq(beats_en.size(), 3, "Intro cutscene has 3 English beats")
	_assert_true(bool(beats_id[0].get("phone", false)) and String(beats_id[0].get("speaker_id", "")) == "ibu_kampung", "Beat 0 frames incoming phone call from Ibu di Kampung")
	_assert_true(String(beats_id[0]["text"]) != String(beats_en[0]["text"]), "Intro beats localized cleanly")
	var guides_id := ArtWishlistStory.get_onboarding_guides(Progression.create_player_save(), "id")
	var guides_en := ArtWishlistStory.get_onboarding_guides(Progression.create_player_save(), "en")
	_assert_eq(guides_id.size(), 2, "Onboarding exposes 2 visual guide cards")
	_assert_true(String(guides_id[0]["title"]) != String(guides_en[0]["title"]), "Guide titles localized cleanly")

	# Preview balance, supply cart + courier timer + sleep completion, kasbon debt cap, spotlight steps
	var prev_sv := Progression.create_player_save()
	prev_sv["balance_rp"] = 100000
	var pv := Progression.preview_balance_after(prev_sv, 45000)
	_assert_true(bool(pv["can_afford"]) and int(pv["balance_after"]) == 55000, "preview_balance_after computes exact post-purchase balance")
	_assert_eq(Progression.SUPPLY_SHOP_ITEMS.size(), 25, "Supply Shop exposes 25 items across food, drinks and home care")
	var invalid_shop: Array = []
	for raw_item_id in Progression.SUPPLY_SHOP_ITEMS:
		var offer: Dictionary = Progression.SUPPLY_SHOP_ITEMS[raw_item_id]
		if String(offer.get("id", "")) != String(raw_item_id) \
			or int(offer.get("cost_rp", 0)) <= 0 \
			or int(offer.get("energy_gain", 0)) < 0 \
			or int(offer.get("mood_gain", 0)) < 0 \
			or String(offer.get("label_id", "")).is_empty() \
			or String(offer.get("label_en", "")).is_empty() \
			or String(offer.get("desc_id", "")).is_empty() \
			or String(offer.get("desc_en", "")).is_empty():
			invalid_shop.append(String(raw_item_id))
	_assert_eq(invalid_shop.size(), 0, "Every Supply Shop item has a valid id, positive cost and bilingual label/description")

	var bad_cart := Progression.checkout_supply_cart(prev_sv, {"kopi_tubruk": -2})
	_assert_true(not bool(bad_cart["ok"]), "checkout_supply_cart rejects negative qty exploit")
	var ok_cart := Progression.checkout_supply_cart(prev_sv, {"kopi_tubruk": 1})
	_assert_true(bool(ok_cart["ok"]), "checkout_supply_cart succeeds on valid item")
	prev_sv = ok_cart["save"]
	var oid := String(ok_cart["order_id"])
	_assert_true(int(prev_sv["balance_rp"]) < 100000 and (prev_sv["courier_orders"] as Array).size() == 1, "checkout deducts Rp and queues courier order")
	var early_claim := Progression.claim_courier_delivery(prev_sv, oid)
	_assert_true(not bool(early_claim["ok"]), "cannot claim courier delivery before timer finishes")
	prev_sv = Progression.tick_courier_orders(prev_sv, 20.0)
	var ready_claim := Progression.claim_courier_delivery(prev_sv, oid)
	_assert_true(bool(ready_claim["ok"]) and (ready_claim["save"]["courier_orders"] as Array).is_empty(), "courier claim succeeds once timer=0 and removes order atomically")
	var dbl_claim := Progression.claim_courier_delivery(ready_claim["save"], oid)
	_assert_true(not bool(dbl_claim["ok"]), "double-claim courier delivery rejected")

	# Courier timer auto-completes on sleep
	var sleep_cart: Dictionary = Progression.checkout_supply_cart(ready_claim["save"], {"kopi_tubruk": 1})["save"]
	var slept: Dictionary = ArtLifeRhythm.sleep_in_bed(sleep_cart, [])["save"]
	var slept_orders: Array = slept.get("courier_orders", [])
	_assert_true(slept_orders.size() == 1 and float(slept_orders[0]["remaining_s"]) <= 0.0, "sleep_in_bed finishes pending courier deliveries")

	# Kasbon cap & repayment
	var kb_sv := Progression.create_player_save()
	var kb_neg := Progression.record_kasbon(kb_sv, "Warung Bu Tini", -5000)
	_assert_true(not bool(kb_neg["ok"]), "record_kasbon rejects negative amount")
	var kb_over := Progression.record_kasbon(kb_sv, "Warung Bu Tini", 150000)
	_assert_true(not bool(kb_over["ok"]), "record_kasbon enforces MAX_KASBON_DEBT_RP cap")
	var kb_ok := Progression.record_kasbon(kb_sv, "Warung Bu Tini", 25000)
	_assert_true(bool(kb_ok["ok"]) and int(kb_ok["save"]["balance_rp"]) == 25000, "record_kasbon credits wallet and logs debt")
	var kb_pay := Progression.pay_kasbon(kb_ok["save"], String(kb_ok["debt_id"]))
	_assert_true(bool(kb_pay["ok"]) and int(kb_pay["save"]["balance_rp"]) == 0, "pay_kasbon settles debt cleanly")

	var spots_id := Progression.get_spotlight_tutorial_steps("id")
	var spots_en := Progression.get_spotlight_tutorial_steps("en")
	_assert_eq(spots_id.size(), 4, "4 interactive spotlight steps defined")
	_assert_true(String(spots_id[0]["text"]) != String(spots_en[0]["text"]), "Spotlight steps localized cleanly")

	# 36. High-Res 3D Cycles Bust Portraits & Painterly UI Icons
	for pid in ["player", "ibu_melati", "mbak_dewi", "pak_budi", "ibu_sari", "ibu_citra", "pak_hendra", "pak_rt", "bang_ojek", "kurir_paket", "anak_sekolah", "pak_agus", "kakak_nadine", "kakak_maya", "ibu_tini", "mbak_rina", "adik_bima", "ibu_kampung"]:
		var pt := ArtPortraits.get_portrait(pid, "happy")
		_assert_true(pt != null and pt.get_width() >= 256 and pt.get_height() >= 256, "3D bust portrait >=256px for " + pid)
	var ph_hijab := ArtPortraits.get_player_portrait("#C68B59", "#4E7D63", "hijab", "happy")
	_assert_true(ph_hijab != null and ph_hijab.get_width() >= 256, "Player hijab portrait >=256px")
	for ic in ["icon_phone", "icon_door", "icon_broom", "icon_career", "icon_wardrobe", "icon_upgrade", "app_bank", "app_shop", "app_chat", "app_debt", "app_dreams", "app_story", "app_letters", "app_missions", "app_map", "app_guide", "logo_art_simulator", "logo_art_flagship", "star_filled", "star_empty", "icon_hand_pointer", "icon_courier_box"]:
		var u_tex := ArtPortraits.get_ui_icon(ic)
		_assert_true(u_tex != null and u_tex.get_width() >= 32, "UI icon loads cleanly: " + ic)

	# 37. 3D Street Landmarks, Zebra Crossing, Island/Kitchen Clutter & Street Diversity
	var ks_py := FileAccess.get_file_as_string("res://blender/build_kampung_street.py")
	_assert_true("MushollaDome" in ks_py and "MushollaGate" in ks_py, "kampung_street includes Indonesian Musholla landmark")
	_assert_true("ZebraStripe_" in ks_py, "kampung_street includes crisp white zebra crossing")
	var el_py := FileAccess.get_file_as_string("res://blender/build_elite_assets.py")
	_assert_true("IslandTray" in el_py and "IslandTeapot" in el_py and "SpiceJar_" in el_py, "room_elite_living populates kitchen island & counter clutter")
	var mj_py := FileAccess.get_file_as_string("res://blender/build_majikan_interior.py")
	_assert_true("LPG3kg" in mj_py and "WallCalendar" in mj_py, "room_majikan_living includes LPG 3kg canister and wall calendar")
	var kos_st: Array = NpcRoster.get_street_config("kamar_kos").get("street_npcs", [])
	var has_kid := false
	for kn in kos_st:
		if String(kn.get("id", "")) == "anak_sekolah":
			has_kid = true
	_assert_true(has_kid, "kamar_kos street includes anak_sekolah student for sidewalk diversity")

	# 38. Phase 4 UI Overhaul: Title Screen, Illustrated Dock, Dialogue Bar, Spotlight & Smartphone OS
	var mg_src := FileAccess.get_file_as_string("res://src/scenes/main_game.gd")
	_assert_true("_build_title_overlay" in mg_src and "--capture-title=" in mg_src, "main_game has Title Screen overlay + --capture-title flag")
	_assert_true("_make_dock_icon_btn" in mg_src and "icon_broom" in mg_src and "icon_upgrade" in mg_src, "main_game uses illustrated icon dock buttons")
	_assert_true("_dialogue_bar" in mg_src and "get_intro_cutscene_beats" in mg_src, "main_game renders bottom narrative dialogue bar + phone cutscene")
	_assert_true("_open_guide_modal" in mg_src and "get_onboarding_guides" in mg_src, "main_game renders Guide 1/2 Bank Desaku onboarding card")
	_assert_true("_spotlight_wrap" in mg_src and "icon_hand_pointer" in mg_src, "main_game renders interactive spotlight + hand pointer")
	_assert_true("_phone_os_wrap" in mg_src and "preview_balance_after" in mg_src and "send_remittance" in mg_src, "main_game implements Smartphone OS with Bank Desaku, Supply Shop & balance confirmation")
	_assert_true("_courier_toast" in mg_src and "tick_courier_orders" in mg_src, "main_game renders live bottom-left courier delivery timer toast")
	var mg_script := load("res://src/scenes/main_game.gd")
	_assert_true(mg_script != null, "main_game.gd parses cleanly without errors")
	var phone_icon_seen: Array = []
	var phone_apps: Array = (mg_script as Script).get_script_constant_map().get("PHONE_APPS", [])
	_assert_eq(phone_apps.size(), 22, "Phone OS home grid exposes all 22 apps")
	for app in phone_apps:
		var app_icon := String(app["ic"])
		_assert_eq(phone_icon_seen.has(app_icon), false, "Phone app icon is unique: %s" % app_icon)
		_assert_true(ResourceLoader.exists("res://assets/ui/%s.png" % app_icon), "Phone app icon asset exists: %s" % app_icon)
		phone_icon_seen.append(app_icon)
	_assert_true("_modal_backdrop.z_index = 20" in mg_src, "Modal backdrop is layered above dialogue/call HUD strips")
	var rem_miss := Progression.create_player_save()
	rem_miss["day"] = 11
	var rem_dl := ArtWishlistStory.check_remittance_deadline(rem_miss)
	_assert_true(bool(rem_dl["penalty_applied"]) and int(rem_dl["save"]["remittance_deadline_day"]) == 16, "check_remittance_deadline applies mood penalty once and extends grace deadline")

	# 39. Round 2 World-Class Parity: Responsive Joystick/Phone, Warm Ground, Matte Characters & Export Hygiene
	_assert_true(not ArtAtmosphere.should_show_virtual_joystick(Vector2(1280, 720), false, false), "desktop 1280x720 hides virtual joystick")
	_assert_true(not ArtAtmosphere.should_show_virtual_joystick(Vector2(1280, 720), true, false), "touch-laptop at 1280x720 does not show virtual joystick")
	_assert_true(ArtAtmosphere.should_show_virtual_joystick(Vector2(780, 437), true, true), "mobile 780x437 shows virtual joystick")
	_assert_eq(Progression.get_phone_layout_mode(Vector2(780, 437)), "landscape", "780x437 uses landscape Smartphone OS layout")
	_assert_eq(Progression.get_phone_layout_mode(Vector2(1280, 720)), "portrait", "1280x720 uses portrait Smartphone OS layout")

	var char_root := Node3D.new()
	var char_mesh := MeshInstance3D.new()
	char_mesh.name = "BodySkin"
	char_mesh.mesh = BoxMesh.new()
	var cmat := StandardMaterial3D.new()
	cmat.resource_name = "SkinMat"
	cmat.roughness = 0.40
	char_mesh.mesh.surface_set_material(0, cmat)
	char_root.add_child(char_mesh)
	var c_cache := {}
	ArtSceneVisuals.apply_unified_material_pass(char_root, false, false, ol_mat, c_cache)
	var cov := char_mesh.get_surface_override_material(0) as StandardMaterial3D
	_assert_true(cov != null and cov.next_pass == null, "characters do not get harsh cel-outline next_pass")
	_assert_true(cov != null and cov.roughness >= 0.70 and cov.metallic_specular <= 0.28, "character skin gets soft matte roughness without plastic glare")
	char_root.free()

	var student_ps := load("res://assets/models/char_pelajar.glb") as PackedScene
	_assert_true(student_ps != null, "student character GLB loads for uniform readability test")
	if student_ps != null:
		var student := student_ps.instantiate()
		var student_body := student.find_child("mh_1000_mocap", true, false) as MeshInstance3D
		_assert_true(student_body != null, "student character exposes its body mesh for garment verification")
		if student_body != null:
			ArtSceneVisuals.apply_unified_material_pass(student, false, false, null, {})
			ArtSceneVisuals.apply_readable_clothing(student, "res://assets/models/char_pelajar.glb")
			var readable_shirt := false
			for s in range(student_body.mesh.get_surface_count()):
				var sm := student_body.get_active_material(s) as StandardMaterial3D
				if sm != null and sm.resource_name == "Shirt":
					readable_shirt = sm.cull_mode == BaseMaterial3D.CULL_DISABLED and sm.albedo_color.b > 0.9 and sm.albedo_color.r > 0.7
			_assert_true(readable_shirt, "student shirt renders as a readable pale-blue garment instead of bare skin")
		student.free()
	_assert_true("apply_readable_clothing(inst, mpath)" in mg_src, "main_game applies model-specific clothing readability fixes to spawned characters")

	var dewi_ps := load("res://assets/models/char_dewi.glb") as PackedScene
	_assert_true(dewi_ps != null, "Mbak Dewi GLB loads for clothing readability test")
	if dewi_ps != null:
		var dewi := dewi_ps.instantiate()
		var dewi_body := dewi.find_child("mh_3183_mocap", true, false) as MeshInstance3D
		_assert_true(dewi_body != null, "Mbak Dewi exposes her body mesh for garment verification")
		if dewi_body != null:
			ArtSceneVisuals.apply_unified_material_pass(dewi, false, false, null, {})
			ArtSceneVisuals.apply_readable_clothing(dewi, "res://assets/models/char_dewi.glb")
			var readable_coral := false
			for s in range(dewi_body.mesh.get_surface_count()):
				var sm := dewi_body.get_active_material(s) as StandardMaterial3D
				if sm != null and sm.resource_name == "Shirt":
					readable_coral = sm.cull_mode == BaseMaterial3D.CULL_DISABLED and sm.albedo_color.r > 0.6 and sm.albedo_color.g < 0.4
			_assert_true(readable_coral, "Mbak Dewi's shirt gets a deeper coral tint that reads as clothing")
		dewi.free()

	var tscn_txt := FileAccess.get_file_as_string("res://scenes/main_game.tscn")
	_assert_true("ground_bottom_color = Color(0.11, 0.10, 0.12" in tscn_txt, "main_game.tscn ground_bottom_color uses warm dark studio charcoal instead of green void")
	_assert_true("shadow_opacity = 0.68" in tscn_txt, "SunLight uses softer cozy shadow_opacity = 0.68")

	var ep_txt2 := FileAccess.get_file_as_string("res://export_presets.cfg")
	_assert_true("assets/portraits/_raw/*" in ep_txt2, "export_presets.cfg excludes intermediate _raw portrait renders")
	_assert_true("textures/vram_compression/import_etc2_astc=true" in FileAccess.get_file_as_string("res://project.godot"), "Android export keeps ETC2/ASTC texture compression enabled")
	_assert_true("permissions/internet=true" in ep_txt2, "Android preset requests INTERNET for the live-ops client")
	var AppInfoCls := preload("res://src/core/app_info.gd")
	_assert_true('version/name="%s"' % AppInfoCls.VERSION_NAME in ep_txt2, "Android export version matches the app version constant")
	_assert_true("version/code=%d" % AppInfoCls.VERSION_CODE in ep_txt2, "Android version code matches the app version constant")
	_assert_true('application/short_version="%s"' % AppInfoCls.VERSION_NAME in ep_txt2 and 'application/version="%d"' % AppInfoCls.VERSION_CODE in ep_txt2, "iOS export version matches the app version constant")
	_assert_true("AppInfo.VERSION_DISPLAY" in mg_src and not ("Versi 1.6" in mg_src), "title and What's New read the shared display version instead of hardcoded text")

	_assert_true("should_show_virtual_joystick" in mg_src and "get_phone_layout_mode" in mg_src, "main_game wires responsive joystick and Smartphone OS layout")
	_assert_true("d_ph[\"wrap\"]" in mg_src and "apply_unified_material_pass(player, false, false" in mg_src, "main_game integrates HP into bottom-right dock and disables harsh character outline")

	# 40. Mobile Touch Prompts (Zero [E] on Touch), Tappable World Prompt, Friendly Color Labels & Modal Wrapping
	_assert_true(not ArtAtmosphere.should_show_keyboard_hints(Vector2(780, 437), true, true), "mobile 780x437 hides keyboard [E] hints")
	_assert_true(not ArtAtmosphere.should_show_keyboard_hints(Vector2(900, 600), true, false), "narrow touch screen hides keyboard [E] hints")
	_assert_true(ArtAtmosphere.should_show_keyboard_hints(Vector2(1280, 720), false, false), "desktop 1280x720 shows keyboard [E] hints")
	_assert_eq(ArtAtmosphere.format_action_prompt("Keluar Kamar", "id", true), "[E] Keluar Kamar", "desktop prompt keeps [E] shortcut")
	_assert_eq(ArtAtmosphere.format_action_prompt("Keluar Kamar", "id", false), "Ketuk: Keluar Kamar", "mobile ID prompt says Ketuk without [E]")
	_assert_eq(ArtAtmosphere.format_action_prompt("Step Outside", "en", false), "Tap: Step Outside", "mobile EN prompt says Tap without [E]")
	_assert_true(not ("[E]" in ArtAtmosphere.format_tasks_hint("id", false)), "mobile ID tasks hint has zero [E]")
	_assert_true(not ("[E]" in ArtAtmosphere.format_tasks_hint("en", false)), "mobile EN tasks hint has zero [E]")
	_assert_true("[E]" in ArtAtmosphere.format_tasks_hint("id", true), "desktop tasks hint shows [E]")
	_assert_eq(ArtAtmosphere.format_action_prompt("Keluar Kamar", "id", true, "gamepad"), "[A] Keluar Kamar", "gamepad prompt shows [A]")
	_assert_eq(ArtAtmosphere.format_action_prompt("Step Outside", "en", true, "touch"), "Tap: Step Outside", "hybrid touch prompt uses Tap")
	_assert_true("[A]" in ArtAtmosphere.format_tasks_hint("en", true, "gamepad") and not ("[E]" in ArtAtmosphere.format_tasks_hint("en", true, "gamepad")), "gamepad tasks hint shows [A] without [E]")
	_assert_true(not ("[E]" in ArtWishlistStory.get_tutorial_hint(2, "id", false)), "mobile tutorial step 2 ID omits [E]")
	_assert_true(not ("[E]" in ArtWishlistStory.get_tutorial_hint(2, "en", false)), "mobile tutorial step 2 EN omits [E]")
	_assert_eq(Progression.get_color_label("#4E7D63", "id"), "Hijau Batik", "wardrobe color #4E7D63 maps to Hijau Batik (no raw hex)")
	_assert_eq(Progression.get_color_label("#4E7D63", "en"), "Batik Sage", "wardrobe color #4E7D63 maps to Batik Sage in EN")
	_assert_true("format_action_prompt" in mg_src and "_world_prompt: Button" in mg_src, "main_game makes _world_prompt a tappable Button using format_action_prompt")
	_assert_true("_modal_card" in mg_src and "_modal_scroll" in mg_src and "AUTOWRAP_WORD_SMART" in mg_src, "main_game sizes modal responsively and wraps buttons")

	# 41. Round 4 Asset & Modal/Phone OS Polish: Currency Formatting, Canvas Sizing, Save Delete & Clean Icons
	var r4_save := Progression.create_player_save()
	r4_save["balance_rp"] = 250000
	var r4_guides := ArtWishlistStory.get_onboarding_guides(r4_save, "id")
	_assert_eq(String(r4_guides[0]["card_balance"]), "Rp 250.000", "Guide 1 formats balance with space & thousand dots")
	_assert_true("Rp 0" in String(r4_guides[0]["goal_progress"]) and "Rp 150.000" in String(r4_guides[0]["goal_progress"]), "Guide 1 progress formats Rp 0 of Rp 150.000")
	_assert_true(not ("->" in String(r4_guides[0]["body"])), "Guide 1 avoids raw ASCII -> arrow")
	var r4_guides_en := ArtWishlistStory.get_onboarding_guides(r4_save, "en")
	_assert_true(not ("->" in String(r4_guides_en[0]["body"])), "Guide 1 EN avoids raw ASCII -> arrow")
	_assert_true("_btn_modal_close.text = \"×\"" in mg_src and not ("Mantap!" in mg_src), "main_game uses compact header × close button instead of Mantap! footer")
	_assert_true("skip_autowrap" in mg_src and "Vector2(96, UiScale.BUTTON_SM)" in mg_src, "save_slots delete button reserves >=96px width, uses the shared touch height and skips autowrap")
	_assert_true("canvas_sz := get_viewport().get_visible_rect().size" in mg_src, "main_game sizes modals & Phone OS in canvas_items coordinate space")
	_assert_true(not ("Rp25.000" in mg_src), "phone_debt uses formatted currency spacing instead of hardcoded Rp25.000")
	_assert_true(not ("(+Mood)" in mg_src.split("\"Telp Keluarga")[0].substr(max(0, mg_src.find("\"chat\"")))), "phone_chat ID copy uses (+Semangat) without mixed English (+Mood)")
	_assert_true("font_disabled_color" in mg_src and "_fit_modal_scroll_height" in mg_src, "main_game sets high-contrast font_disabled_color and content-fit modal scroll height")
	_assert_true("\"Sholat / Doa (+12 Semangat)\"" in mg_src, "settings prayer button uses Indonesian +12 Semangat without mixed Mood")

	# 42. Round 5 World, 3D Character Material, Sky Horizon, Street Spacing, Umbrella & HUD/Dialogue/Spotlight Polish
	var ws_src := FileAccess.get_file_as_string("res://src/core/wishlist_story.gd")
	_assert_true(not ("Rp150.000" in ws_src), "wishlist_story formats Rp 150.000 with space (no Rp150.000)")

	var r5_env := Environment.new()
	var r5_sky_mat := ProceduralSkyMaterial.new()
	var r5_sky := Sky.new()
	r5_sky.sky_material = r5_sky_mat
	r5_env.sky = r5_sky
	var atmo_inst = ArtAtmosphere.new()
	atmo_inst.call("apply_lighting", null, null, r5_env, "siang", "cerah", "street")
	_assert_true(r5_sky_mat.ground_bottom_color.g > 0.28 and r5_sky_mat.ground_horizon_color.b > 0.40, "street daytime sky sets lush non-black ground/horizon instead of black void")

	var NpcRosterScript = load("res://src/core/npc_roster.gd")
	var kg_cfg: Dictionary = NpcRosterScript.get_street_config("kampung")
	var kg_npcs: Array = kg_cfg.get("street_npcs", [])
	var min_npc_dist := 99.0
	for i in range(kg_npcs.size()):
		for j in range(i + 1, kg_npcs.size()):
			var p1: Vector3 = kg_npcs[i]["pos"]
			var p2: Vector3 = kg_npcs[j]["pos"]
			var d_xz := Vector2(p1.x - p2.x, p1.z - p2.z).length()
			if d_xz < min_npc_dist:
				min_npc_dist = d_xz
	_assert_true(min_npc_dist >= 1.75, "kampung street NPCs spaced >= 1.75m apart to avoid nameplate collisions")

	var sp_src := FileAccess.get_file_as_string("res://src/core/street_patrols.gd")
	_assert_true("Vector3(0.26" in sp_src or "Vector3(-0.26" in sp_src, "rain umbrella offsets handle beside shoulder rather than piercing torso")

	var r5_char := Node3D.new()
	var r5_mi := MeshInstance3D.new()
	var r5_sphere := SphereMesh.new()
	var r5_mat := StandardMaterial3D.new()
	r5_mat.resource_name = "HairBlack"
	r5_mat.roughness = 0.25
	r5_mat.metallic_specular = 0.85
	r5_sphere.material = r5_mat
	r5_mi.mesh = r5_sphere
	r5_char.add_child(r5_mi)
	ArtSceneVisuals.apply_unified_material_pass(r5_char, false, false, null, {})
	var r5_cov: StandardMaterial3D = r5_mi.get_surface_override_material(0) as StandardMaterial3D
	_assert_true(r5_cov != null and r5_cov.roughness >= 0.72 and r5_cov.metallic_specular <= 0.22, "character hair/hat/shoe material pass clamps plastic glare (roughness>=0.72, spec<=0.22)")
	r5_char.free()

	var PortraitsCls = load("res://src/core/portraits.gd")
	_assert_true(PortraitsCls.get_ui_icon("app_chat") != null, "app_chat UI icon loads cleanly for street Ngobrol dock button")
	_assert_true("Atmosphere.apply_lighting(sun_light, bounce_light, env, _cur_phase, _cur_weather, view_mode)" in mg_src and "var view_mode := \"street\" if _world_mode == \"market\" or _world_mode == \"garden\" else (\"home\" if _world_mode == \"hall\" or _world_mode == \"office\" or _world_mode == \"posyandu\" else _world_mode)" in mg_src, "main_game maps market and garden to outdoor lighting, the hall and agency office to home lighting and the warung to its own interior lighting")
	_assert_true("Portraits.get_ui_icon(\"app_chat\")" in mg_src, "main_game swaps street action dock icon to app_chat")
	_assert_true("call_deferred(\"_position_spotlight_widgets\")" in mg_src and not ("_spotlight_hand.offset_top =" in mg_src), "main_game defers spotlight positioning and animates _spotlight_hand.position.y without offset_top stretch")
	_assert_true("(_spotlight_wrap != null and _spotlight_wrap.visible)" in mg_src.split("var hide_labels :=")[1].split("\n")[0], "world Label3D hides while spotlight tutorial is visible and restores automatically")
	_assert_true("_call_banner != null and _call_banner.visible" in mg_src.split("func _show_toast")[1].split("func ")[0], "_show_toast suppresses non-urgent overlap when call banner is active")
	_assert_true("spk_row.add_child(_dlg_phone_badge)" in mg_src, "dialogue TELP badge renders inline beside speaker name instead of over portrait")

	# 43. Round 6 Asset Optimization, Draw-Call Batching & Full UI/UX Placement Best Practices
	var m_safe: Dictionary = ArtAtmosphere.compute_hud_safe_margins(Rect2(42, 24, 1196, 672), Vector2(1280, 720), Vector2(1280, 720))
	_assert_true(int(m_safe.get("left", 0)) == 42 and int(m_safe.get("top", 0)) == 24 and int(m_safe.get("right", 0)) == 42 and int(m_safe.get("bottom", 0)) == 24, "compute_hud_safe_margins computes all 4 inset edges clamped [0,48]")

	var tc_b: Dictionary = ArtAtmosphere.compute_top_center_bounds(1280.0, 296.0, 356.0, 14.0, 16.0)
	_assert_true(float(tc_b.get("offset_left", 0.0)) >= 316.0 and float(tc_b.get("offset_right", 0.0)) <= -376.0, "compute_top_center_bounds keeps CallBanner/Toast clear of top-left and top-right HUD badges")

	var wp_clamped: Vector2 = ArtAtmosphere.clamp_world_prompt_pos(Vector2(100.0, 20.0), Vector2(180.0, 44.0), Vector2(1280.0, 720.0), {"left": 0.0, "top": 0.0, "right": 0.0, "bottom": 0.0})
	_assert_true(wp_clamped.y >= 116.0, "clamp_world_prompt_pos keeps world action pill clear below top-left HUD card")

	_assert_true(not ArtSaveStore.should_show_slot_delete({"exists": true, "onboarding_done": false}), "empty slot with exists=true but onboarding_done=false never shows Delete button")
	_assert_true(ArtSaveStore.should_show_slot_delete({"exists": true, "onboarding_done": true}), "completed save slot shows Delete button")

	# Asset optimization: kos_room preserves ALL HD upgrade/animated nodes + UV2 lightmaps + surface draw-call budgets
	var r6_kos_ps := load("res://assets/models/kos_room.glb") as PackedScene
	var r6_kos_inst := r6_kos_ps.instantiate()
	var kos_missing: Array = []
	var expected_kos_nodes := [
		"IndoorAC", "IndoorACVent",
		"FanBase", "FanPole", "FanMotorCowl", "FanGuardRingFront", "FanGuardRingBack",
		"FanSpoke_0", "FanSpoke_1", "FanSpoke_2", "FanSpoke_3", "FanHubBadge",
		"FanBtn_0", "FanBtn_1", "FanBtn_2", "FanBlade_0", "FanBlade_1", "FanBlade_2",
		"RiceCookerStand", "MagicComBody", "MagicComLid", "MagicComVent", "MagicComLED",
		"cover", "pillow",
	]
	for req_name in expected_kos_nodes:
		if r6_kos_inst.find_child(req_name, true, false) == null:
			kos_missing.append(req_name)
	_assert_true(kos_missing.is_empty(), "kos_room.glb preserves all runtime upgrade/animated nodes after static batching: %s" % str(kos_missing))
	r6_kos_inst.free()

	var surf_budgets := {
		"res://assets/models/kampung_street.glb": 80,
		"res://assets/models/kos_room.glb": 90,
		"res://assets/models/kampung_gang.glb": 65,
		"res://assets/models/room_majikan_living.glb": 85,
	}
	for gpath in surf_budgets.keys():
		var gps := load(String(gpath)) as PackedScene
		var ginst := gps.instantiate()
		var sc_sum := 0
		var has_uv2 := false
		var stack: Array = [ginst]
		while not stack.is_empty():
			var cur: Node = stack.pop_back()
			if cur is MeshInstance3D and (cur as MeshInstance3D).mesh != null:
				var m: Mesh = (cur as MeshInstance3D).mesh
				sc_sum += m.get_surface_count()
				for si in range(m.get_surface_count()):
					if (m.surface_get_format(si) & Mesh.ARRAY_FORMAT_TEX_UV2) != 0:
						has_uv2 = true
			for ch in cur.get_children():
				stack.append(ch)
		ginst.free()
		_assert_true(sc_sum <= int(surf_budgets[gpath]), "%s surface draw calls (%d) within budget <= %d" % [String(gpath).get_file(), sc_sum, int(surf_budgets[gpath])])
		_assert_true(has_uv2, "%s preserves ARRAY_FORMAT_TEX_UV2 for lightmap rendering" % String(gpath).get_file())

	var turf_imp := FileAccess.get_file_as_string("res://assets/models/kampung_street_kampung_turf_v22_ph_alb_hd.jpg.import")
	var batu_nrm_imp := FileAccess.get_file_as_string("res://assets/models/kampung_street_batu_alam_v11_nrm.jpg.import")
	_assert_true("compress/mode=2" in turf_imp, "stage ground texture uses VRAM compression (compress/mode=2)")
	_assert_true("compress/mode=2" in batu_nrm_imp and "compress/normal_map=1" in batu_nrm_imp, "stage normal map uses VRAM compression + normal_map=1")

	_assert_true("_modal_list.remove_child(c)" in mg_src, "_clear_modal removes children synchronously before queue_free so modal height fits tightly")
	_assert_true(not ("focus_behavior_recursive" in mg_src) and ("_set_hud_focus_enabled" in mg_src), "main_game uses Godot 4.x recursive focus_mode trapping (no focus_behavior_recursive)")
	_assert_true("icon_door" in mg_src.split("if _in_shift:")[1].split("else:")[0], "Shift end/cancel dock button uses distinct icon_door instead of duplicate icon_broom")
	_assert_true("for app in PHONE_APPS" in mg_src, "Phone OS home grid renders the shared 22-app PHONE_APPS registry")
	_assert_true("elif _phone_os_app == \"skills\":" in mg_src, "Phone OS renders in-phone Skills page")
	_assert_true("elif _phone_os_app == \"achievements\":" in mg_src, "Phone OS renders in-phone Achievements page")
	_assert_true("\"font_focus_color\"" in mg_src, "_style_btn overrides font_focus_color so focused gold CTAs keep dark-ink contrast")
	_assert_true(load("res://src/scenes/main_game.gd") != null, "main_game.gd compiles cleanly with zero parse errors")

	# 44. Round 7 Exploit Closure, Story Continuity, 3D Skin Tint, BoneAttachment3D Tool, Audio & Responsive Viewports
	var r7_kb := Progression.create_player_save()
	r7_kb["day"] = 1
	var r7_b1 := Progression.record_kasbon(r7_kb, "Warung Bu Tini", 25000)
	var r7_p1 := Progression.pay_kasbon(r7_b1["save"], String(r7_b1["debt_id"]))
	_assert_eq(int(r7_p1["save"]["xp"]), 8, "first kasbon repayment on day 1 grants +8 XP")
	var r7_b2 := Progression.record_kasbon(r7_p1["save"], "Warung Bu Tini", 25000)
	var r7_p2 := Progression.pay_kasbon(r7_b2["save"], String(r7_b2["debt_id"]))
	_assert_eq(int(r7_p2["save"]["xp"]), 8, "repeat kasbon repayment same day yields +0 XP (blocks infinite Day-1 XP exploit)")
	r7_p2["save"]["day"] = 2
	var r7_b3 := Progression.record_kasbon(r7_p2["save"], "Warung Bu Tini", 25000)
	var r7_p3 := Progression.pay_kasbon(r7_b3["save"], String(r7_b3["debt_id"]))
	_assert_eq(int(r7_p3["save"]["xp"]), 16, "kasbon repayment on a new day grants +8 XP again")

	var r7_thr_sv := Progression.create_player_save()
	r7_thr_sv["day"] = 1
	r7_thr_sv["balance_rp"] = 0
	for _sl_i in range(16):
		var r7_sl := ArtLifeRhythm.sleep_in_bed(r7_thr_sv, [])
		r7_thr_sv = r7_sl["save"]
		if int(r7_thr_sv["day"]) >= 16:
			break
	_assert_eq(int(r7_thr_sv["balance_rp"]), 0, "0-work rest-only sleep cycle grants 0 Rp THR (blocks sleep THR farm)")

	var r7_up_sv := Progression.create_player_save()
	r7_up_sv["unlocked_kos_upgrades"] = ["kipas_angin", "kasur_empuk", "magic_com_pro", "ac_hemat"]
	r7_up_sv["energy"] = 20
	var r7_up_sl := ArtLifeRhythm.sleep_in_bed(r7_up_sv, [])
	_assert_eq(int(r7_up_sl["save"]["energy"]), 162, "sleep_in_bed restores full unlocked_kos_upgrades max energy (162)")
	r7_up_sv["day"] = 10
	r7_up_sv["energy"] = 150
	var r7_up_tak := ArtLifeRhythm.claim_takjil(r7_up_sv, 10)
	_assert_eq(int(r7_up_tak["save"]["energy"]), 162, "claim_takjil respects full unlocked_kos_upgrades max energy (162)")

	var r7_rt := SaveStore.deserialize('{"active_profile_id":"pak_hendra_kampung","kasbon_xp_day":4,"cycle_shifts_worked":3,"rest_only_streak":2}')
	_assert_eq(String(r7_rt["active_profile_id"]), "pak_agus_kampung", "SaveStore migrates legacy pak_hendra_kampung to pak_agus_kampung")
	_assert_eq(int(r7_rt.get("kasbon_xp_day", -1)), 4, "SaveStore preserves kasbon_xp_day")
	_assert_eq(int(r7_rt.get("cycle_shifts_worked", -1)), 3, "SaveStore preserves cycle_shifts_worked")
	_assert_eq(int(r7_rt.get("rest_only_streak", -1)), 2, "SaveStore preserves rest_only_streak")

	var r7_kp_profs := MajikanProfiles.get_profiles_for_tier("kampung")
	_assert_true(r7_kp_profs.size() > 0 and String(r7_kp_profs[0]["id"]) == "pak_agus_kampung" and "Agus" in String(r7_kp_profs[0]["name"]), "Kampung employer matches Chapter 2 Pak Agus continuity")
	_assert_eq(String(MajikanProfiles.get_profile("pak_hendra_kampung").get("id", "")), "pak_agus_kampung", "legacy pak_hendra_kampung lookup resolves to pak_agus_kampung")

	var r7_bima_found := false
	for npc_d in NpcRoster.get_street_config("kamar_kos").get("street_npcs", []):
		if String(npc_d.get("id", "")) == "adik_bima":
			r7_bima_found = true
	for npc_d in NpcRoster.get_shift_npcs("kampung"):
		if String(npc_d.get("id", "")) == "adik_bima":
			r7_bima_found = true
	_assert_true(r7_bima_found, "adik_bima is placed in kampung world roster (not orphaned)")
	_assert_true(not String(NpcRoster.get_shift_npc_reaction("adik_bima", "id").get("text", "")).is_empty(), "adik_bima has shift reaction dialogue")
	var r7_honorific_ok := true
	for t_id in ["kamar_kos", "kampung", "perumahan_36", "perumahan_45", "cluster_elite"]:
		for n_d in NpcRoster.get_shift_npcs(t_id):
			var le := String(n_d.get("label_en", ""))
			if le.begins_with("Mrs. ") or le.begins_with("Mr. "):
				r7_honorific_ok = false
	_assert_true(r7_honorific_ok, "EN NPC labels use consistent Ibu/Pak honorifics across shift & street")

	var PlayerCtrlCls = load("res://src/scenes/player_controller.gd")
	var r7_pc: Node3D = PlayerCtrlCls.new()
	r7_pc.load_outfit("starter_kasual", "res://assets/models/char_art.glb", "#4E7D63", "#8F5733")
	var r7_skin_col := Color.WHITE
	var r7_pc_stack: Array = [r7_pc]
	while not r7_pc_stack.is_empty():
		var cur_n: Node = r7_pc_stack.pop_back()
		if cur_n is MeshInstance3D and (cur_n as MeshInstance3D).mesh != null:
			var mi_pc := cur_n as MeshInstance3D
			for si in range(mi_pc.mesh.get_surface_count()):
				var r7_am: Material = mi_pc.get_active_material(si)
				if r7_am is StandardMaterial3D and "human.body" in (r7_am as StandardMaterial3D).resource_name.to_lower():
					r7_skin_col = (r7_am as StandardMaterial3D).albedo_color
		for ch in cur_n.get_children():
			r7_pc_stack.append(ch)
	_assert_true(not r7_skin_col.is_equal_approx(Color.WHITE), "PlayerController._apply_skin_tint modulates textured Human.body material")
	var r7_tool1 := ArtStreetPatrols.sync_chore_tool(r7_pc, "broom")
	var r7_tool2 := ArtStreetPatrols.sync_chore_tool(r7_pc, "sponge")
	_assert_true(r7_tool1 != null and r7_tool1 == r7_tool2 and r7_tool1.get_parent() is BoneAttachment3D and String((r7_tool1.get_parent() as BoneAttachment3D).bone_name) == "hand_r", "ChoreToolProp attaches to hand_r BoneAttachment3D without duplicating")
	r7_pc.free()

	var AudioSynthCls = load("res://src/core/audio_synth.gd")
	var r7_pray_wav = AudioSynthCls.make_prayer_chime()
	var r7_sleep_wav = AudioSynthCls.make_sleep_lullaby()
	_assert_true(r7_pray_wav is AudioStreamWAV and (r7_pray_wav as AudioStreamWAV).data.size() > 1000, "AudioSynth.make_prayer_chime returns valid PCM")
	_assert_true(r7_sleep_wav is AudioStreamWAV and (r7_sleep_wav as AudioStreamWAV).data.size() > 1000, "AudioSynth.make_sleep_lullaby returns valid PCM")

	var rent_fn := mg_src.split("func _open_rent_modal")[1].split("\nfunc ")[0]
	_assert_true(rent_fn.find("_btn_modal_close.visible = false") < rent_fn.find("_show_modal()"), "_open_rent_modal hides close button BEFORE _show_modal so players cannot skip weekly rent")
	_assert_true(not ("VERSI 1.5" in mg_src) and not ("VERSION 1.5" in mg_src), "What's New modal matches Version 1.6 (no stale 1.5 string)")
	_assert_true(not ("(Rp 0)" in mg_src) and not ("Rp 120,000" in mg_src), "main_game uses free/no-pay wording and Indonesian dot-thousand Rp formatting")
	_assert_true('"ic": "app_log"' in mg_src and '"ic": "app_leaderboard"' in mg_src, "Phone OS Daily Log and Leaderboard use dedicated app icons")
	_assert_true("anchor_left = 0.5" in mg_src.split("func _build_dialogue_bar")[1].split("\nfunc ")[0], "_dialogue_bar uses bottom-center anchors capped for ultrawide viewports")

	var call_tick_empty: Dictionary = MajikanCall.start_call({}, "Gate")
	for _t in 10:
		call_tick_empty = MajikanCall.tick_call(call_tick_empty, 2.0)
	_assert_true(call_tick_empty.has("trust") and int(call_tick_empty["warnings"]) == 1, "MajikanCall.tick_call never crashes on empty/default state")
	_assert_true("if _in_shift and bool(_call_state.get(\"active_call\", false)):" in mg_src, "main_game guards MajikanCall loop with _in_shift so calls never fire on Title/Home")

	# 45. Round 8 Phone Log, Adik Bima Clearance, Rent Cap, Fired Forfeit, Skill Perks, Sweet-Spot, Post-Epilogue Investments & Articulated Vehicles
	_assert_true("elif _phone_os_app == \"log\":" in mg_src, "Phone OS renders Catatan Harian (log) entries cleanly instead of blank screen")
	_assert_true("_toast_timer = 0.0" in mg_src.split("func _enter_home_mode")[1].split("\nfunc ")[0], "_enter_home_mode clears leftover shift toast")
	_assert_true("_title_wrap.visible = false" in mg_src.split("func _open_onboarding")[1].split("\nfunc ")[0], "_open_onboarding hides _title_wrap")

	var r8_bima_pos := Vector3.ZERO
	for sn in NpcRoster.get_shift_npcs("kampung"):
		if String(sn.get("id", "")) == "adik_bima":
			r8_bima_pos = sn["pos"]
	_assert_true(Vector2(r8_bima_pos.x, r8_bima_pos.z).distance_to(Vector2(-1.15, -0.18)) >= 1.20, "Adik Bima stands well clear (>=1.2m) of Kampung DiningTable")

	var r8_rent_cap := rent_sv.duplicate(true)
	for _rc in range(5):
		r8_rent_cap = Progression.pay_weekly_rent(r8_rent_cap, false, 120000)["save"]
	_assert_true(int(r8_rent_cap["pending_rent_rp"]) <= 150000, "weekly rent late surcharge is capped at Rp 150.000 (no infinite debt trap)")

	var r8_perk_sv := Progression.create_player_save()
	r8_perk_sv["day"] = 5
	r8_perk_sv["balance_rp"] = 50000
	r8_perk_sv["skill_xp"] = {"sweeping": 80, "tidiness": 80, "cooking": 80, "laundry": 80}
	_assert_eq(Progression.get_max_boosts_for_save(r8_perk_sv), 4, "sweeping Lv 3 perk grants 4 tap boosts per chore")
	_assert_true(Progression.get_boost_seconds_for_save(r8_perk_sv) >= 0.85, "tidiness Lv 3 perk increases tap boost to >=0.85s")
	_assert_true(Progression.get_tip_bonus_multiplier(r8_perk_sv) >= 1.10, "laundry Lv 3 perk grants >= +10% tip bonus")
	var r8_sh_cook := ChoreEngine.create_shift("kamar_kos", MajikanProfiles.get_profile("ibu_kos_melati"), 100)
	r8_sh_cook = ChoreEngine.complete_chore(r8_sh_cook, "make_bed", 1.0, 1)["shift"]
	var r8_cook_res := Progression.settle_shift(r8_perk_sv, r8_sh_cook, MajikanCall.create_state(MajikanProfiles.get_profile("ibu_kos_melati")))
	_assert_eq(int(r8_cook_res["meal_cost_rp"]), 0, "cooking Lv 3 perk waives Rp 8.000 daily meal deduction")

	var r8_sweet := ChoreEngine.evaluate_tap_boost("cook_rice", 0.58)
	_assert_true(bool(r8_sweet.get("perfect", false)) and int(r8_sweet.get("bonus_rp", 0)) >= 2500 and float(r8_sweet.get("mult", 1.0)) >= 1.75, "cook_rice tap inside 45-75% sweet-spot grants 1.8x boost + Rp 2.500 bonus")

	var r8_ep_sv := Progression.create_player_save()
	r8_ep_sv["xp"] = 1600
	r8_ep_sv["balance_rp"] = 8000000
	r8_ep_sv["unlocked_wishlist"] = ["kirim_kampung", "hp_baru", "tabung_kontrakan", "motor_matic"]
	_assert_true(ArtWishlistStory.is_epilogue_unlocked(r8_ep_sv), "4 core wishlist items unlock epilogue cleanly")
	var r8_inv := ArtWishlistStory.buy_investment(r8_ep_sv, "invest_warung")
	_assert_true(bool(r8_inv["ok"]) and ArtWishlistStory.get_passive_daily_income(r8_inv["save"]) >= 25000, "post-epilogue invest_warung grants >= Rp 25.000 passive daily income")
	var r8_inv_sl := ArtLifeRhythm.sleep_in_bed(r8_inv["save"], [])
	_assert_true(int(r8_inv_sl.get("passive_income_rp", 0)) >= 25000, "sleep_in_bed pays post-epilogue passive investment income")
	var r8_inv_rt := SaveStore.deserialize(SaveStore.serialize(r8_inv["save"]))
	_assert_true("invest_warung" in r8_inv_rt.get("unlocked_investments", []), "SaveStore preserves unlocked_investments")
	_assert_eq(ArtWishlistStory.FUTURE_INVESTMENTS.size(), 7, "post-epilogue passive-income ladder has 7 investments")
	var r8_ep_sv2: Dictionary = r8_ep_sv.duplicate(true)
	var r8_inv2 := ArtWishlistStory.buy_investment(r8_ep_sv2, "invest_kebun")
	_assert_true(bool(r8_inv2["ok"]) and int(r8_inv2.get("daily_income_rp", 0)) == 35000, "second-generation investment invest_kebun grants Rp 35.000/day")

	var r8_ang := (load("res://assets/models/veh_angkot.glb") as PackedScene).instantiate()
	var r8_wheels := 0
	var r8_q: Array = [r8_ang]
	while not r8_q.is_empty():
		var wn: Node = r8_q.pop_front()
		if "Wheel_" in wn.name:
			r8_wheels += 1
		for wc in wn.get_children():
			r8_q.append(wc)
	r8_ang.free()
	_assert_true(r8_wheels >= 4, "veh_angkot.glb exposes 4 articulated Wheel_* child nodes for wheel spin")

	var r8_veh_arr := [{"x": 0.0, "z": 4.75, "dir": 1, "speed": 3.0, "kind": "angkot", "wheel_angle": 0.0}]
	ArtStreetTraffic.step_vehicles(r8_veh_arr, 0.5, Vector3(1.5, 0.0, 4.2))
	_assert_true(float(r8_veh_arr[0].get("wheel_angle", 0.0)) > 0.0, "step_vehicles updates wheel_angle and yields cleanly when player nears road")

	var r8_st_node := Node3D.new()
	ArtAtmosphere.sync_stage_lights(r8_st_node, "street", "malam")
	var r8_lamp1 := r8_st_node.find_child("StreetLampC", true, false) as OmniLight3D
	ArtAtmosphere.sync_stage_lights(r8_st_node, "street", "pagi")
	var r8_lamp2 := r8_st_node.find_child("StreetLampC", true, false) as OmniLight3D
	_assert_true(r8_lamp1 != null and r8_lamp1 == r8_lamp2, "sync_stage_lights reuses OmniLight3D nodes instead of freeing/recreating")
	r8_st_node.free()

	# 46. Global Hit Phase 1: Room Cleanliness %, Spatial Mess Chunks, ASMR Foley, Jemuran Rain Rescue & Household Clues
	var ce_inst := ChoreEngine.new()
	_assert_true(ce_inst.has_method("compute_room_cleanliness"), "ChoreEngine exposes compute_room_cleanliness")
	if ce_inst.has_method("compute_room_cleanliness"):
		var cl_sh := ChoreEngine.create_shift("kamar_kos", MajikanProfiles.get_profile("ibu_kos_melati"), 100)
		_assert_eq(int(ce_inst.call("compute_room_cleanliness", cl_sh, "", 0.0)), 0, "fresh shift starts at 0% room cleanliness")
		_assert_true(int(ce_inst.call("compute_room_cleanliness", cl_sh, "make_bed", 0.5)) > 10, "active chore interpolates room cleanliness smoothly")
		cl_sh = ChoreEngine.complete_chore(cl_sh, "make_bed", 1.0, 1)["shift"]
		cl_sh = ChoreEngine.complete_chore(cl_sh, "sweep_floor", 1.0, 1)["shift"]
		cl_sh = ChoreEngine.complete_chore(cl_sh, "water_plants", 1.0, 1)["shift"]
		_assert_eq(int(ce_inst.call("compute_room_cleanliness", cl_sh, "", 0.0)), 100, "all chores done reaches 100% sparkling clean")

	var hs_r9 := ChoreHotspotScene.new()
	hs_r9.setup("wash_dishes", "Cuci Piring", "Wash Dishes", Vector3(1.0, 0.0, 1.0))
	_assert_true(hs_r9.has_method("set_progress") and hs_r9.get_child_count() >= 3, "ChoreHotspot spawns spatial 3D mess chunks + exposes set_progress")
	if hs_r9.has_method("set_progress"):
		hs_r9.call("set_progress", 0.80)
	hs_r9.free()

	var au_inst := AudioSynth.new()
	for foley_fn in ["make_dish_splash", "make_wok_sizzle", "make_cloth_snap", "make_thunder_rumble"]:
		_assert_true(au_inst.has_method(foley_fn), "AudioSynth provides ASMR foley: " + foley_fn)
		if au_inst.has_method(foley_fn):
			var wav: AudioStreamWAV = au_inst.call(foley_fn)
			_assert_true(wav != null and wav.data.size() > 100, foley_fn + " builds valid AudioStreamWAV")

	_assert_true(ResourceLoader.exists("res://src/core/jemuran_event.gd"), "jemuran_event.gd module exists")
	if ResourceLoader.exists("res://src/core/jemuran_event.gd"):
		var JE := load("res://src/core/jemuran_event.gd")
		_assert_true(not bool(JE.call("should_trigger", "kamar_kos", 25.0, false, 1, 3)), "Jemuran event never triggers in indoor kamar_kos")
		_assert_true(bool(JE.call("should_trigger", "kampung", 18.0, false, 1, 4)), "Jemuran event triggers in kampung mid-shift")
		var jst: Dictionary = JE.call("create_state", Vector3(-1.85, 0.0, 0.0))
		var j_res: Dictionary = JE.call("rescue", jst)
		_assert_true(bool(j_res["ok"]) and int(j_res["bonus_rp"]) == 15000, "Rescuing Jemuran grants +Rp 15.000")
		var j_dbl: Dictionary = JE.call("rescue", j_res["state"])
		_assert_true(not bool(j_dbl["ok"]), "Double-rescue rejected")
		var j_exp: Dictionary = JE.call("tick_state", JE.call("create_state", Vector3.ZERO), 20.0)
		_assert_true(bool(j_exp.get("failed", false)) and not bool(j_exp.get("active", true)), "Expired Jemuran sets failed=true")

	_assert_true(ResourceLoader.exists("res://src/core/household_clues.gd"), "household_clues.gd module exists")
	if ResourceLoader.exists("res://src/core/household_clues.gd"):
		var HC := load("res://src/core/household_clues.gd")
		var clue_sv := Progression.create_player_save()
		_assert_true(clue_sv.has("unlocked_clues"), "Save initializes unlocked_clues")
		for tid in ["kamar_kos", "kampung", "perumahan_36", "perumahan_45", "cluster_elite"]:
			var picked: Dictionary = HC.call("pick_clue_for_shift", tid, [], 1)
			_assert_true(not picked.is_empty(), "Every career tier has discoverable Household Clues: " + tid)
		var c1: Dictionary = HC.call("pick_clue_for_shift", "kampung", [], 1)
		var cid1 := String(c1.get("id", ""))
		var cr1: Dictionary = HC.call("collect_clue", clue_sv, cid1)
		_assert_true(bool(cr1["ok"]) and cid1 in cr1["save"].get("unlocked_clues", []), "collect_clue unlocks clue and awards XP")
		var cr_dup: Dictionary = HC.call("collect_clue", cr1["save"], cid1)
		_assert_true(not bool(cr_dup["ok"]), "Duplicate clue collect blocked")
		var hc_rt := SaveStore.deserialize(SaveStore.serialize(cr1["save"]))
		_assert_true(cid1 in hc_rt.get("unlocked_clues", []), "SaveStore preserves unlocked_clues across round-trip")

	# 47. Global Hit Phase 2: Living Indoor NPC Schedules, Moral Micro-Dilemmas & Cultural Notes
	_assert_true(ResourceLoader.exists("res://src/core/household_schedules.gd"), "household_schedules.gd module exists")
	if ResourceLoader.exists("res://src/core/household_schedules.gd"):
		var HS := load("res://src/core/household_schedules.gd")
		for tid in ["kamar_kos", "kampung", "perumahan_36", "perumahan_45", "cluster_elite"]:
			var bounds_info := NpcRoster.get_tier_bounds_and_chores(tid)
			var wrect: Rect2 = bounds_info["walk_rect"]
			var chores_map: Dictionary = bounds_info["chores"]
			var p2_rt_npcs: Array = HS.call("create_runtime_shift_npcs", NpcRoster.get_shift_npcs(tid), tid)
			_assert_true(p2_rt_npcs.size() >= 1, "Schedule initializes runtime shift NPCs for " + tid)
			for npc in p2_rt_npcs:
				var wps: Array = npc.get("waypoints", [])
				_assert_eq(wps.size(), 2, "Every shift NPC has 2 waypoints: " + String(npc.get("id", "")))
				for wp in wps:
					var v: Vector3 = wp
					_assert_true(v.x >= wrect.position.x and v.x <= wrect.end.x and v.z >= wrect.position.y and v.z <= wrect.end.y, "Waypoint inside walk_rect for " + String(npc.get("id", "")) + "@" + tid)
					for cid in chores_map.keys():
						var cpos: Vector3 = chores_map[cid]
						_assert_true(Vector2(v.x, v.z).distance_to(Vector2(cpos.x, cpos.z)) >= 0.85, "Waypoint >=0.85m clear of " + String(cid) + " in " + tid)
		var k_npcs: Array = HS.call("create_runtime_shift_npcs", NpcRoster.get_shift_npcs("kampung"), "kampung")
		k_npcs[0]["wait_s"] = 0.0
		var pos_before: Vector3 = k_npcs[0]["pos"]
		HS.call("step_shift_npcs", k_npcs, Vector3(10.0, 0.0, 10.0), 1.0, false)
		_assert_true(k_npcs[0]["pos"] != pos_before and bool(k_npcs[0]["is_walking"]), "Distant NPC walks along schedule")
		HS.call("step_shift_npcs", k_npcs, k_npcs[0]["pos"] + Vector3(0.5, 0.0, 0.0), 0.5, false)
		_assert_true(not bool(k_npcs[0]["is_walking"]), "Nearby NPC pauses cleanly in Idle to greet player")

	_assert_true(ResourceLoader.exists("res://src/core/household_dilemmas.gd"), "household_dilemmas.gd module exists")
	if ResourceLoader.exists("res://src/core/household_dilemmas.gd"):
		var HD := load("res://src/core/household_dilemmas.gd")
		var d_sv := Progression.create_player_save()
		_assert_true(d_sv.has("resolved_dilemmas"), "Save initializes resolved_dilemmas")
		_assert_true(not bool(HD.call("should_trigger", "kampung", 5.0, false, 1, false)), "Dilemma blocks early trigger (<10s)")
		_assert_true(not bool(HD.call("should_trigger", "kampung", 14.0, false, 1, true)), "Dilemma blocks trigger during UI/call/jemuran conflict")
		_assert_true(bool(HD.call("should_trigger", "kampung", 14.0, false, 1, false)), "Dilemma triggers cleanly mid-shift")
		for tid in ["kamar_kos", "kampung", "perumahan_36", "perumahan_45", "cluster_elite"]:
			var dl: Dictionary = HD.call("pick_for_tier", tid)
			_assert_true(not dl.is_empty() and (dl.get("choices", []) as Array).size() >= 2, "Every tier has dilemma >=2 choices: " + tid)
		var d_cs := MajikanCall.create_state(MajikanProfiles.get_profile("pak_agus_kampung"))
		var d_sh := ChoreEngine.create_shift("kampung", MajikanProfiles.get_profile("pak_agus_kampung"), 100, 3)
		var d_pick: Dictionary = HD.call("pick_for_tier", "kampung")
		var d_id := String(d_pick["id"])
		var r_first: Dictionary = HD.call("resolve_choice", d_sv, d_cs, d_sh, d_id, 0)
		_assert_true(bool(r_first["ok"]) and d_id in r_first["save"].get("resolved_dilemmas", []), "resolve_choice records dilemma_id")
		_assert_true(int(r_first["save"]["xp"]) > 0 and int(r_first["save"]["energy"]) >= 0 and int(r_first["save"]["balance_rp"]) >= 0, "resolve_choice clamps energy/balance >= 0 and awards first-time XP")
		var xp_once := int(r_first["save"]["xp"])
		var r_rep: Dictionary = HD.call("resolve_choice", r_first["save"], r_first["call_state"], r_first["shift"], d_id, 0)
		_assert_eq(int(r_rep["save"]["xp"]), xp_once, "Repeat dilemma choice grants 0 XP (no XP farm)")
		var d_rt := SaveStore.deserialize(SaveStore.serialize(r_first["save"]))
		_assert_true(d_id in d_rt.get("resolved_dilemmas", []), "SaveStore preserves resolved_dilemmas across round-trip")

	_assert_true(ResourceLoader.exists("res://src/core/cultural_notes.gd"), "cultural_notes.gd module exists")
	if ResourceLoader.exists("res://src/core/cultural_notes.gd"):
		var CN := load("res://src/core/cultural_notes.gd")
		var cn_id: Array = CN.call("get_notes", "id")
		var cn_en: Array = CN.call("get_notes", "en")
		_assert_true(cn_id.size() >= 8 and cn_en.size() >= 8, "Cultural Notes exposes >=8 entries in ID and EN")
		_assert_true(String(cn_id[0]["title"]) != String(cn_en[0]["title"]) or String(cn_id[0]["body"]) != String(cn_en[0]["body"]), "Cultural Notes cleanly localized ID/EN")

	# 48. Global Hit Phase 3: Kos Decorating Sandbox, Cozy Photo Mode & Agency Endgame
	_assert_true(ResourceLoader.exists("res://src/core/kos_decor.gd"), "kos_decor.gd module exists")
	if ResourceLoader.exists("res://src/core/kos_decor.gd"):
		var KD := load("res://src/core/kos_decor.gd")
		var kd_sv := Progression.create_player_save()
		_assert_true(kd_sv.has("unlocked_decor") and kd_sv.has("kos_decor_layout"), "Save initializes Kos decor fields")
		var slots: Array = KD.get_slot_positions() if KD.has_method("get_slot_positions") else KD.call("get_slots")
		_assert_eq(slots.size(), 4, "KosDecor defines 4 curated placement slots")
		var home_portals := [Vector2(0.45, 1.15), Vector2(0.08, 1.15), Vector2(-0.95, -0.85), Vector2(1.20, 0.95), Vector2(0.65, 0.95), Vector2(0.0, 0.35)]
		for sp in slots:
			var sv_p: Vector3 = sp
			_assert_true(sv_p.x >= -2.0 and sv_p.x <= 2.0 and sv_p.z >= -1.8 and sv_p.z <= 1.7, "Decor slot inside home walk_bounds")
			for hp in home_portals:
				_assert_true(Vector2(sv_p.x, sv_p.z).distance_to(hp) >= 0.70, "Decor slot >=0.70m clear of home portals & spawn")
		kd_sv["balance_rp"] = 500000
		var b_dec: Dictionary = KD.call("buy_decor", kd_sv, "decor_kucing")
		_assert_true(bool(b_dec["ok"]) and "decor_kucing" in b_dec["save"].get("unlocked_decor", []), "buy_decor unlocks decor_kucing")
		var b_dup: Dictionary = KD.call("buy_decor", b_dec["save"], "decor_kucing")
		_assert_true(not bool(b_dup["ok"]), "buy_decor blocks duplicate purchase")
		var mv_dec: Dictionary = KD.call("move_decor_next_slot", b_dec["save"], "decor_kucing")
		var rt_dec: Dictionary = KD.call("rotate_decor", mv_dec["save"], "decor_kucing")
		var lay_d: Dictionary = rt_dec["save"]["kos_decor_layout"].get("decor_kucing", {})
		_assert_true(int(lay_d.get("slot", -1)) != int(b_dec["save"]["kos_decor_layout"]["decor_kucing"]["slot"]) and int(lay_d.get("rot_deg", 0)) == 45, "move_decor_next_slot and rotate_decor update layout")
		var d_holder := Node3D.new()
		KD.call("spawn_decor_nodes", d_holder, rt_dec["save"])
		_assert_true(d_holder.find_child("_KosDecorRoot", false, false) != null, "spawn_decor_nodes attaches _KosDecorRoot")
		d_holder.free()
		var kd_rt := SaveStore.deserialize(SaveStore.serialize(rt_dec["save"]))
		_assert_true("decor_kucing" in kd_rt.get("unlocked_decor", []) and int(kd_rt.get("kos_decor_layout", {}).get("decor_kucing", {}).get("rot_deg", 0)) == 45, "SaveStore preserves Kos decor layout")

	_assert_true(ResourceLoader.exists("res://src/core/agency_ops.gd"), "agency_ops.gd module exists")
	if ResourceLoader.exists("res://src/core/agency_ops.gd"):
		var AO := load("res://src/core/agency_ops.gd")
		var ag_sv := Progression.create_player_save()
		ag_sv["balance_rp"] = 2000000
		_assert_true(ag_sv.has("hired_agency_arts"), "Save initializes hired_agency_arts")
		var early_hire: Dictionary = AO.call("hire_rookie", ag_sv, "art_nia")
		_assert_true(not bool(early_hire["ok"]), "Agency hiring blocked before epilogue unlocked")
		ag_sv["xp"] = 1600
		ag_sv["unlocked_wishlist"] = ["kirim_kampung", "hp_baru", "tabung_kontrakan", "motor_matic"]
		var ok_hire: Dictionary = AO.call("hire_rookie", ag_sv, "art_nia")
		_assert_true(bool(ok_hire["ok"]) and int(AO.call("get_agency_daily_income", ok_hire["save"])) >= 35000, "Hiring rookie post-epilogue grants >= Rp 35.000 daily income")
		var dup_hire: Dictionary = AO.call("hire_rookie", ok_hire["save"], "art_nia")
		_assert_true(not bool(dup_hire["ok"]), "Duplicate rookie hire blocked")
		var ag_sl := ArtLifeRhythm.sleep_in_bed(ok_hire["save"], [])
		_assert_true(int(ag_sl.get("passive_income_rp", 0)) >= 35000, "sleep_in_bed includes agency passive income")
		var ag_rt := SaveStore.deserialize(SaveStore.serialize(ok_hire["save"]))
		_assert_true("art_nia" in ag_rt.get("hired_agency_arts", []), "SaveStore preserves hired_agency_arts")

	_assert_true("func _set_photo_mode(" in mg_src, "main_game exposes _set_photo_mode")

	# 49. Round 9 Warm Cream & Teak Cozy UI/UX + Zero-Tofu Glyph Overhaul
	for bad_emoji in ["📷", "📸", "🌏", "📖", "🔒", "✨", "🏅", "📍", "📞", "🌧", "🌙"]:
		_assert_true(not (bad_emoji in mg_src), "Zero DejaVuSans-unsupported tofu glyph in main_game.gd: " + bad_emoji)
	_assert_true("Color(1.0, 0.973, 0.933" in mg_src or "#FFF8EE" in mg_src, "_modal_card uses Warm Cream (#FFF8EE) palette")
	_assert_true("func _open_kos_modal(tab: String" in mg_src, "_open_kos_modal supports segmented tab switching")
	_assert_true("func _open_wishlist_modal(tab: String" in mg_src, "_open_wishlist_modal supports segmented tab switching")
	_assert_true("and (_btn_modal_close == null or _btn_modal_close.visible)" in mg_src, "NOTIFICATION_WM_GO_BACK_REQUEST guards non-dismissible modals")
	_assert_true("func _find_first_enabled_button(" in mg_src, "_show_modal uses recursive focus fallback for nested modal buttons")

	# 50. Round 10 Total Warm Cream & Teak Cozy HUD, Header, Footer, Title, Onboarding & Phone OS Unification
	_assert_true("var _tr_row2: HBoxContainer" in mg_src or "_tr_row2 :=" in mg_src, "Header exposes responsive _tr_row2 for zero portrait collision")
	_assert_true("top_r_row.add_child(_btn_photo)" in mg_src, "Landscape top bar integrates _btn_photo inline without orphaned second row")
	_assert_true("tl_panel.add_theme_stylebox_override(\"panel\", _make_box(Color(1.0, 0.973, 0.933" in mg_src, "Top-left HUD panel uses Warm Cream & Teak palette")
	_assert_true("dock_scrim.add_theme_stylebox_override(\"panel\", _make_box(Color(1.0, 0.973, 0.933" in mg_src, "Footer action dock uses Warm Cream & Teak palette")
	_assert_true("screen_panel.add_theme_stylebox_override(\"panel\", _make_box(Color(1.0, 0.973, 0.933" in mg_src, "Phone OS screen uses Warm Cream & Teak palette")
	_assert_true("title_card.add_theme_stylebox_override(\"panel\", _make_box(Color(1.0, 0.973, 0.933" in mg_src, "Title screen card uses Warm Cream & Teak palette")
	_assert_true(not ("elif show_joy:" in mg_src), "Bottom-left courier toast skips <920 HP stacking branch")

	# 51. Round 11 No Stones Unturned: Dock HP, >=44px Touch Targets, Autowrap, Screen Polish & VRAM Lightmaps
	_assert_true(not ("_hp_bottom_left" in mg_src) and "[d_act[\"wrap\"], d_shift[\"wrap\"], d_car[\"wrap\"], d_ward[\"wrap\"], d_up[\"wrap\"], d_ph[\"wrap\"]]" in mg_src, "HP icon sits inside bottom-right dock without separate _hp_bottom_left panel")
	for small_sz in ["Vector2(0, 38)", "Vector2(88, 36)", "Vector2(96, 36)", "Vector2(90, 38)"]:
		_assert_true(not (small_sz in mg_src), "Zero sub-44px interactive button size: " + small_sz)
	_assert_true(not ("elif aid == \"log\":" in mg_src), "Phone OS Daily Log opens inline inside Phone OS instead of jumping out to modal")
	_assert_true("d_hdr.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART" in mg_src and "l1.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART" in mg_src, "Phone debt header and summary modal labels enable autowrap_mode")
	var lm_dir := DirAccess.open("res://assets/lightmaps")
	_assert_true(lm_dir != null, "lightmaps asset directory exists")
	if lm_dir != null:
		lm_dir.list_dir_begin()
		var lmf := lm_dir.get_next()
		while lmf != "":
			if lmf.ends_with(".png.import"):
				var imp_txt := FileAccess.get_file_as_string("res://assets/lightmaps/" + lmf)
				_assert_true("compress/mode=2" in imp_txt, "Lightmap uses VRAM compression (compress/mode=2): " + lmf)
			lmf = lm_dir.get_next()
		lm_dir.list_dir_end()

	# 52. Round 12 Maximum Realism Character & Variant A Onboarding/Guide UI
	var r12_ps := load("res://assets/models/char_art.glb") as PackedScene
	_assert_true(r12_ps != null, "Round 12 char_art.glb loads")
	if r12_ps != null:
		var r12_inst := r12_ps.instantiate()
		var has_starter_apron := false
		var hair_has_tex := false
		var body_waist_ys: Array = []
		var skirt_ys: Array = []
		var r12_q := [r12_inst]
		while r12_q.size() > 0:
			var rn = r12_q.pop_back()
			if rn is MeshInstance3D:
				var rmi := rn as MeshInstance3D
				var rn_l := rmi.name.to_lower()
				if "apron" in rn_l:
					has_starter_apron = true
				if rmi.mesh != null:
					for hs in range(rmi.mesh.get_surface_count()):
						var hm := rmi.get_active_material(hs)
						if hm is StandardMaterial3D:
							var hstd := hm as StandardMaterial3D
							var hn := hstd.resource_name.to_lower()
							if ("sculptedhair" in rn_l or "bob_with_bangs" in hn or "katherine" in hn or "hair" in hn) and hstd.albedo_texture != null:
								hair_has_tex = true
				if "daster" in rn_l and "skirt" in rn_l and rmi.mesh != null:
					for s in range(rmi.mesh.get_surface_count()):
						var sk_verts: PackedVector3Array = rmi.mesh.surface_get_arrays(s)[Mesh.ARRAY_VERTEX]
						for v in sk_verts:
							skirt_ys.append(v.z)
				elif ("mh_" in rn_l or "human" in rn_l) and rmi.mesh != null:
					for s in range(rmi.mesh.get_surface_count()):
						var bd_verts: PackedVector3Array = rmi.mesh.surface_get_arrays(s)[Mesh.ARRAY_VERTEX]
						for v in bd_verts:
							if v.y > 0.72 and v.y < 0.88 and absf(v.x) < 0.16:
								body_waist_ys.append(v.z)
			for ch in rn.get_children():
				r12_q.append(ch)
		_assert_true(not has_starter_apron, "Starter char_art.glb has no floating ArtApron/ApronPocket")
		_assert_true(hair_has_tex, "char_art SculptedHair preserves real hair strand albedo_texture")
		if body_waist_ys.size() > 0 and skirt_ys.size() > 0:
			var b_cy := 0.0
			for wz in body_waist_ys:
				b_cy += float(wz)
			b_cy /= float(body_waist_ys.size())
			var s_cy := 0.0
			for sz in skirt_ys:
				s_cy += float(sz)
			s_cy /= float(skirt_ys.size())
			_assert_true(absf(s_cy - b_cy) <= 0.040, "DasterSkirt center aligns within 4cm of body waist center (diff=%.3f)" % absf(s_cy - b_cy))
		r12_inst.free()

	var pc_src := FileAccess.get_file_as_string("res://src/scenes/player_controller.gd")
	_assert_true("\"batik\" in mname or \"daster\" in mname" in pc_src, "player_controller live-tints Batik Daster colors in 3D")
	_assert_true("Nama Panggilan ART" in mg_src and "Warna Kulit" in mg_src and "Warna Daster Batik" in mg_src, "Onboarding uses Variant A separated Skin & Batik Daster sections with labeled name field")
	_assert_true("hdr_pill.add_theme_stylebox_override(\"panel\", gold_pill)" not in mg_src, "Onboarding header title removes fake yellow button pill")
	_assert_true("ProgressBar.new()" in mg_src and "var pb_bar := ProgressBar.new()" in mg_src, "Guide modal renders Bank Desaku passbook progress bar")

	# 53. Automated 8-Suite QA Gate Helpers & Negative Failure Detection
	_assert_true(FileAccess.file_exists("res://tests/qa_metrics.gd"), "res://tests/qa_metrics.gd exists")
	var qa_sc := load("res://tests/qa_metrics.gd") as Script
	_assert_true(qa_sc != null, "res://tests/qa_metrics.gd compiles cleanly")
	if qa_sc != null:
		var qm: Object = qa_sc.new()
		_assert_true(qm.has_method("compute_contrast_ratio"), "qa_metrics exposes compute_contrast_ratio")
		_assert_true(qm.has_method("audit_lqa_texts"), "qa_metrics exposes audit_lqa_texts")
		_assert_true(qm.has_method("audit_control_layout"), "qa_metrics exposes audit_control_layout")
		_assert_true(qm.has_method("run_economy_monte_carlo"), "qa_metrics exposes run_economy_monte_carlo")
		_assert_true(qm.has_method("_min_text_contrast"), "qa_metrics exposes WCAG text contrast thresholds")
		_assert_eq(float(qm.call("_min_text_contrast", 13)), 4.5, "WCAG threshold is 4.5:1 for normal text")
		_assert_eq(float(qm.call("_min_text_contrast", 24)), 3.0, "WCAG threshold is 3:1 only for large text")
		var bad_ratio: float = float(qm.call("compute_contrast_ratio", Color(0.9, 0.9, 0.9), Color(1.0, 1.0, 1.0)))
		_assert_true(bad_ratio < 3.0, "Contrast checker catches low-contrast light-on-white pair (ratio=%.2f)" % bad_ratio)
		var lqa_bad: Array = qm.call("audit_lqa_texts", [{"text": "Biaya: Rp 0", "ctx": "shop"}], "id")
		_assert_true(lqa_bad.size() > 0, "LQA checker catches 'Biaya: Rp 0' regression instead of Gratis")
		var lqa_ok: Array = qm.call("audit_lqa_texts", [{"text": "Terkirim Rp 0 dari Rp 150.000", "ctx": "progress"}], "id")
		_assert_true(lqa_ok.size() == 0, "LQA checker allows legitimate progress 'Terkirim Rp 0'")
		_assert_true(qm.has_method("_collect_visible_texts"), "qa_metrics exposes the visible-text collector")
		var lqa_probe := Control.new()
		var shop_price_probe := Label.new()
		shop_price_probe.text = "Kopi — Rp 12.000"
		lqa_probe.add_child(shop_price_probe)
		var zero_balance_probe := Label.new()
		zero_balance_probe.text = "Rp 0"
		lqa_probe.add_child(zero_balance_probe)
		root.add_child(lqa_probe)
		await process_frame
		var collected_probe: Array = qm.call("_collect_visible_texts", lqa_probe, "shop", [zero_balance_probe])
		var probe_texts: Array = collected_probe.map(func(entry): return String(entry["text"]))
		_assert_eq(probe_texts.has("Rp 0"), false, "LQA phone scan excludes a legitimate zero balance from shop-price context")
		_assert_eq(probe_texts.has("Kopi — Rp 12.000"), true, "LQA phone scan still collects real shop price labels")
		root.remove_child(lqa_probe)
		lqa_probe.free()
		if qm is Node:
			(qm as Node).free()

	# 54. QA Closures: Full-Loop E2E, Audio PCM Audit, Vision Capture & Inward Onboarding Lerp Fix
	_assert_true(not ("Vector3(0.65, 1.36, 2.78)" in mg_src), "Onboarding _process camera lerp no longer drifts back to exterior sky position")
	_assert_true(FileAccess.file_exists("res://tests/capture_qa_scenes.gd"), "res://tests/capture_qa_scenes.gd exists")
	var cap_sc := load("res://tests/capture_qa_scenes.gd") as Script
	_assert_true(cap_sc != null, "res://tests/capture_qa_scenes.gd compiles cleanly")
	var cap_src := FileAccess.get_file_as_string("res://tests/capture_qa_scenes.gd")
	_assert_true(not ("window_move_to_foreground" in cap_src) and not ("WINDOW_FLAG_ALWAYS_ON_TOP" in cap_src), "QA capture scripts never raise their window above the desktop")
	if qa_sc != null:
		var qm2: Object = qa_sc.new()
		_assert_true(qm2.has_method("audit_audio_streams"), "qa_metrics exposes audit_audio_streams")
		_assert_true(qm2.has_method("run_full_loop_e2e"), "qa_metrics exposes run_full_loop_e2e")

	# 55. Round 13 Quality Overhaul: Emerald Chore Ring, Honorific Strip, Closer Diorama + Fog, Rating & Variant A Modals
	var ws_methods := []
	for md in (ArtWishlistStory as Script).get_script_method_list():
		ws_methods.append(String(md["name"]))
	_assert_true("strip_honorific" in ws_methods, "WishlistStory defines strip_honorific()")
	_assert_eq(ArtWishlistStory.strip_honorific("Mbak Sari"), "Sari", "strip_honorific strips 'Mbak '")
	_assert_eq(ArtWishlistStory.strip_honorific("Mas Budi"), "Budi", "strip_honorific strips 'Mas '")
	_assert_eq(ArtWishlistStory.strip_honorific("Mbak"), "Mbak", "strip_honorific preserves single-word 'Mbak'")
	_assert_eq(ArtWishlistStory.strip_honorific(""), "", "strip_honorific handles empty string")
	var op_r13 := ArtWishlistStory.get_intro_cutscene_beats("Mbak Sari", "id")
	_assert_true("Nak Sari" in String(op_r13[0]["text"]) and not ("Nak Mbak" in String(op_r13[0]["text"])), "Opening story uses 'Nak Sari' instead of 'Nak Mbak Sari'")
	var atm_methods := []
	for md in (ArtAtmosphere as Script).get_script_method_list():
		atm_methods.append(String(md["name"]))
	_assert_true("get_camera_offset" in atm_methods, "ArtAtmosphere defines get_camera_offset()")
	_assert_true(ArtAtmosphere.get_camera_offset("home").length() < 4.9, "Home diorama camera offset is tightened (< 4.9)")
	var env_r13 := Environment.new()
	var sky_r13 := Sky.new()
	sky_r13.sky_material = ProceduralSkyMaterial.new()
	env_r13.sky = sky_r13
	ArtAtmosphere.apply_lighting(null, null, env_r13, "pagi", "cerah", "home")
	_assert_true(env_r13.fog_enabled and env_r13.fog_mode == Environment.FOG_MODE_DEPTH and env_r13.fog_depth_begin >= 12.0, "Atmosphere uses distant depth fog (>=12m) so room & characters stay 100% crisp and vibrant")
	var hs_r13 := ChoreHotspotScene.new()
	hs_r13.setup("sweep", "Sapu", "Sweep", Vector3.ZERO)
	var hs_ring13 := hs_r13.get_child(0) as MeshInstance3D
	var hs_mat13 := hs_ring13.material_override as StandardMaterial3D if hs_ring13 != null else null
	_assert_true(hs_mat13 != null and hs_mat13.albedo_color.g > hs_mat13.albedo_color.r and hs_mat13.albedo_color.g > hs_mat13.albedo_color.b, "Chore hotspot ring uses green albedo matching 'lingkaran hijau'")
	hs_r13.free()
	_assert_true(not ("[Terkunci]" in mg_src) and not ("[Locked]" in mg_src), "main_game.gd removes raw [Terkunci]/[Locked] bracket prefixes")
	_assert_true(not ("Color(0.541, 0.475, 0.408)" in mg_src), "main_game.gd replaces low-contrast 0.541/0.475/0.408 button text color")
	_assert_true("_lbl_shift_event" in mg_src, "Shift checklist folds shift event into _lbl_shift_event")

	# 56. Round 14: Tactile Chore Mini-Loops (3 Archetypes + Safe Progression)
	var ce_methods := []
	for md in (ChoreEngine as Script).get_script_method_list():
		ce_methods.append(String(md["name"]))
	_assert_true("get_mini_loop_type" in ce_methods, "ChoreEngine defines get_mini_loop_type()")
	_assert_true("evaluate_mini_loop_hit" in ce_methods, "ChoreEngine defines evaluate_mini_loop_hit()")
	var ce_r14: Object = (ChoreEngine as Script).new()
	if "get_mini_loop_type" in ce_methods:
		_assert_eq(ce_r14.call("get_mini_loop_type", "sweep_floor"), "rhythm", "sweep_floor maps to rhythm archetype")
		_assert_eq(ce_r14.call("get_mini_loop_type", "wash_dishes"), "scrub", "wash_dishes maps to scrub archetype")
		_assert_eq(ce_r14.call("get_mini_loop_type", "cook_rice"), "scrub", "cook_rice maps to scrub archetype")
		_assert_eq(ce_r14.call("get_mini_loop_type", "iron_laundry"), "align", "iron_laundry maps to align archetype")
		_assert_eq(ce_r14.call("get_mini_loop_type", "make_bed"), "align", "make_bed maps to align archetype")
		_assert_eq(ce_r14.call("get_mini_loop_type", "water_plants"), "align", "water_plants maps to align archetype")
	if "evaluate_mini_loop_hit" in ce_methods:
		var r_hit_perf: Dictionary = ce_r14.call("evaluate_mini_loop_hit", "sweep_floor", {}, 0.50)
		_assert_true(bool(r_hit_perf.get("perfect", false)), "Rhythm hit at 0.50 center is perfect")
		_assert_true(int(r_hit_perf.get("bonus_rp", 0)) <= 1500, "Rhythm hit bonus is economy capped (<=1500)")
		var r_hit_miss: Dictionary = ce_r14.call("evaluate_mini_loop_hit", "sweep_floor", {}, 0.05)
		_assert_true(not bool(r_hit_miss.get("perfect", true)), "Rhythm hit at 0.05 edge is not perfect")
	if ce_r14 is Node:
		(ce_r14 as Node).free()

	_assert_true("not ui_cover and not modal_cover" in mg_src.split("if _active_chore_id != \"\":")[2].split("_chore_progress += delta")[0], "main_game pauses chore progress during active modals or calls")

	# 57. Round 15: Quality-Challenge Career Promotions (Gap G7)
	var ct_methods := []
	for md in (CareerTiers as Script).get_script_method_list():
		ct_methods.append(String(md["name"]))
	_assert_true("get_tier_challenge" in ct_methods, "CareerTiers defines get_tier_challenge()")
	_assert_true("is_challenge_met" in ct_methods, "CareerTiers defines is_challenge_met()")
	_assert_true("can_promote_to_tier" in ct_methods, "CareerTiers defines can_promote_to_tier()")

	var ct_r15: Object = (CareerTiers as Script).new()
	if "get_tier_challenge" in ct_methods:
		var ch_kos: Dictionary = ct_r15.call("get_tier_challenge", "kamar_kos")
		_assert_eq(String(ch_kos.get("challenge_id", "")), "none", "kamar_kos has no challenge requirement")
		var ch_kg: Dictionary = ct_r15.call("get_tier_challenge", "kampung")
		_assert_eq(String(ch_kg.get("challenge_id", "")), "shift_sempurna", "kampung requires shift_sempurna")
	if "is_challenge_met" in ct_methods and "can_promote_to_tier" in ct_methods:
		var save_base := {"xp": 100, "perfect_shifts_count": 0, "five_star_streak": 0, "balance_rp": 50000}
		_assert_true(not bool(ct_r15.call("is_challenge_met", "kampung", save_base)), "kampung challenge not met with 0 perfect shifts")
		_assert_true(not bool(ct_r15.call("can_promote_to_tier", "kampung", save_base)), "can_promote_to_tier blocked when challenge not met")
		_assert_true(CareerTiers.can_access_tier("kampung", 100), "can_access_tier remains true for backward compatibility")
		save_base["perfect_shifts_count"] = 1
		_assert_true(bool(ct_r15.call("is_challenge_met", "kampung", save_base)), "kampung challenge met with 1 perfect shift")
		_assert_true(bool(ct_r15.call("can_promote_to_tier", "kampung", save_base)), "can_promote_to_tier granted with 1 perfect shift and 100 XP")
	if ct_r15 is Node:
		(ct_r15 as Node).free()

	# SaveStore schema retention test
	var mock_raw := {
		"xp": 250,
		"perfect_shifts_count": 3,
		"five_star_streak": 2,
		"unlocked_challenges": ["shift_sempurna"],
	}
	var clean_sv: Dictionary = SaveStore.sanitize(mock_raw)
	_assert_eq(int(clean_sv.get("perfect_shifts_count", -1)), 3, "SaveStore retains perfect_shifts_count")
	_assert_eq(int(clean_sv.get("five_star_streak", -1)), 2, "SaveStore retains five_star_streak")
	_assert_true("shift_sempurna" in clean_sv.get("unlocked_challenges", []), "SaveStore retains unlocked_challenges")

	# Progression.evaluate_shift_quality_challenges state transitions
	var ev_sv1 := Progression.evaluate_shift_quality_challenges({"xp": 200, "perfect_shifts_count": 0, "five_star_streak": 0}, {"aborted": false, "fired": false, "penalties_rp": 0, "final_mood": 95})
	_assert_eq(int(ev_sv1.get("perfect_shifts_count", 0)), 1, "0-penalty shift increments perfect_shifts_count")
	_assert_eq(int(ev_sv1.get("five_star_streak", 0)), 1, "5-star shift (mood 95) increments five_star_streak")
	_assert_true("shift_sempurna" in ev_sv1.get("unlocked_challenges", []), "shift_sempurna unlocked in save")

	var ev_sv2 := Progression.evaluate_shift_quality_challenges(ev_sv1, {"aborted": false, "fired": false, "penalties_rp": 0, "final_mood": 90})
	_assert_eq(int(ev_sv2.get("five_star_streak", 0)), 2, "consecutive 5-star shift increments streak to 2")
	_assert_true(CareerTiers.can_promote_to_tier("perumahan_36", ev_sv2), "perumahan_36 unlocked after 2 consecutive 5-star shifts")

	var ev_sv3 := Progression.evaluate_shift_quality_challenges(ev_sv2, {"aborted": false, "fired": true, "penalties_rp": 5000, "final_mood": 20})
	_assert_eq(int(ev_sv3.get("five_star_streak", 0)), 0, "fired shift resets five_star_streak to 0")

	# 58. Round 16: Event Counterplay Upgrades & Dilemmas (Gap G3)
	_assert_true(Progression.KOS_UPGRADES.has("gembok_ganda"), "Progression defines gembok_ganda")
	_assert_true(Progression.KOS_UPGRADES.has("tandon_air"), "Progression defines tandon_air")
	_assert_true(Progression.KOS_UPGRADES.has("genset_mini"), "Progression defines genset_mini")

	var HD := load("res://src/core/household_dilemmas.gd")
	var hd_dilemmas: Dictionary = HD.get("DILEMMAS") if HD != null else {}
	_assert_true(hd_dilemmas.has("dilemma_kos_intruder"), "HouseholdDilemmas defines dilemma_kos_intruder")
	_assert_true(hd_dilemmas.has("dilemma_air_mati"), "HouseholdDilemmas defines dilemma_air_mati")
	_assert_true(hd_dilemmas.has("dilemma_mati_listrik"), "HouseholdDilemmas defines dilemma_mati_listrik")

	var sv_cp_locked := {"unlocked_kos_upgrades": [], "resolved_dilemmas": ["dilemma_kampung_gosong"], "day": 0}
	var picked_kg: Dictionary = HD.call("pick_for_tier", "kampung", sv_cp_locked) if HD != null else {}
	_assert_eq(String(picked_kg.get("id", "")), "dilemma_air_mati", "pick_for_tier selects unresolved dilemma_air_mati first in the rotated pool")

	# Test choice 2 (counterplay) guard without upgrade
	var res_locked: Dictionary = HD.call("resolve_choice", sv_cp_locked, {"trust": 50, "mood": 60}, {}, "dilemma_air_mati", 2) if HD != null else {}
	_assert_true(not bool(res_locked.get("ok", true)), "resolve_choice rejects counterplay choice without required upgrade")

	# Test choice 2 with upgrade
	var sv_cp_unlocked := {"unlocked_kos_upgrades": ["tandon_air"], "resolved_dilemmas": [], "balance_rp": 10000, "xp": 0}
	var res_unlocked: Dictionary = HD.call("resolve_choice", sv_cp_unlocked, {"trust": 50, "mood": 60}, {}, "dilemma_air_mati", 2) if HD != null else {}
	_assert_true(bool(res_unlocked.get("ok", false)), "resolve_choice allows counterplay choice with required upgrade")
	_assert_true(int(res_unlocked.get("delta_rp", 0)) >= 25000, "counterplay choice awards >= 25000 Rp bonus on first time")

	# 59. Round 17: RT Group Chat Feed (Gap G5)
	_assert_true(ResourceLoader.exists("res://src/core/rt_chat_feed.gd"), "rt_chat_feed.gd module exists")
	var RTC := load("res://src/core/rt_chat_feed.gd")
	var rtc_methods := []
	if RTC != null:
		for md in (RTC as Script).get_script_method_list():
			rtc_methods.append(String(md["name"]))
	_assert_true("get_daily_feed" in rtc_methods, "RTChatFeed defines get_daily_feed()")
	_assert_true("get_quick_replies" in rtc_methods, "RTChatFeed defines get_quick_replies()")

	var rtc_inst: Object = (RTC as Script).new() if RTC != null else null
	if rtc_inst != null and "get_daily_feed" in rtc_methods:
		var feed_d1: Array = rtc_inst.call("get_daily_feed", 1, "kamar_kos", "id")
		_assert_true(feed_d1.size() >= 3, "Day 1 RT chat feed contains at least 3 messages")
		var m0: Dictionary = feed_d1[0]
		_assert_true(m0.has("sender_name") and m0.has("text") and m0.has("time"), "Chat message contains sender_name, text, and time")
		var replies: Array = rtc_inst.call("get_quick_replies", 1, "id")
		_assert_true(replies.size() >= 2, "RTChatFeed provides at least 2 quick replies")
		if rtc_inst is Node:
			(rtc_inst as Node).free()

	# SaveStore schema retention test for rt_chat_reacted_day
	var mock_chat_raw := {"rt_chat_reacted_day": 5}
	var clean_chat_sv: Dictionary = SaveStore.sanitize(mock_chat_raw)
	_assert_eq(int(clean_chat_sv.get("rt_chat_reacted_day", -1)), 5, "SaveStore retains rt_chat_reacted_day")

	# 60. Round 18: Staged Neighbor Quests (Gap G4) & Village Pulse Ticker (Gap G11)
	_assert_true(ResourceLoader.exists("res://src/core/neighbor_quests.gd"), "neighbor_quests.gd module exists")
	var NQ := load("res://src/core/neighbor_quests.gd")
	var nq_methods := []
	if NQ != null:
		for md in (NQ as Script).get_script_method_list():
			nq_methods.append(String(md["name"]))
	_assert_true("get_active_quest_for_npc" in nq_methods, "NeighborQuests defines get_active_quest_for_npc()")
	_assert_true("resolve_quest" in nq_methods, "NeighborQuests defines resolve_quest()")
	_assert_true("get_village_ticker_headline" in nq_methods, "NeighborQuests defines get_village_ticker_headline()")

	var nq_inst: Object = (NQ as Script).new() if NQ != null else null
	if nq_inst != null and "get_active_quest_for_npc" in nq_methods and "resolve_quest" in nq_methods:
		var sv_init := {"energy": 100, "xp": 0, "mood": 60, "balance_rp": 0, "day": 1, "completed_neighbor_quests": [], "neighbor_quest_dates": {}}
		var q_rt1: Dictionary = nq_inst.call("get_active_quest_for_npc", "pak_rt", sv_init)
		_assert_eq(String(q_rt1.get("id", "")), "quest_rt_data", "Pak RT active quest is quest_rt_data")

		# Low energy guard test
		sv_init["energy"] = 2
		var res_low_e: Dictionary = nq_inst.call("resolve_quest", sv_init, "quest_rt_data", 0)
		_assert_true(not bool(res_low_e.get("ok", true)), "resolve_quest rejects when energy < cost")

		# Sufficient energy test
		sv_init["energy"] = 100
		var res_ok: Dictionary = nq_inst.call("resolve_quest", sv_init, "quest_rt_data", 0)
		_assert_true(bool(res_ok.get("ok", false)), "resolve_quest succeeds with energy")
		var sv_after: Dictionary = res_ok.get("save", {})
		_assert_true("quest_rt_data" in sv_after.get("completed_neighbor_quests", []), "quest_rt_data recorded in completed_neighbor_quests")
		_assert_eq(int(sv_after.get("energy", 100)), 95, "5 energy deducted from player save")

		# Same-day cooldown test (cannot take another quest from pak_rt on same day)
		var q_rt_sameday: Dictionary = nq_inst.call("get_active_quest_for_npc", "pak_rt", sv_after)
		_assert_true(q_rt_sameday.is_empty(), "Pak RT offers no more quests on same day")

		# Decline branch test
		var res_dec: Dictionary = nq_inst.call("resolve_quest", sv_init, "quest_rt_data", 1)
		_assert_true(bool(res_dec.get("ok", false)) and bool(res_dec.get("declined", false)), "resolve_quest handles decline branch cleanly")

		# Ticker headline test
		var tick_id: String = nq_inst.call("get_village_ticker_headline", 1, "id")
		_assert_true(tick_id.length() > 10, "Village pulse headline is non-empty")

		if nq_inst is Node:
			(nq_inst as Node).free()

	# SaveStore schema retention test for completed_neighbor_quests and neighbor_quest_dates
	var mock_nq_raw := {
		"completed_neighbor_quests": ["quest_rt_data"],
		"neighbor_quest_dates": {"pak_rt": 1},
	}
	var clean_nq_sv: Dictionary = SaveStore.sanitize(mock_nq_raw)
	_assert_true("quest_rt_data" in clean_nq_sv.get("completed_neighbor_quests", []), "SaveStore retains completed_neighbor_quests")
	_assert_eq(int((clean_nq_sv.get("neighbor_quest_dates", {}) as Dictionary).get("pak_rt", -1)), 1, "SaveStore retains neighbor_quest_dates")

	# 61. Round 19: Majikan Family Preferences (Gap G2) & Phone OS Apps: Kalender, Ulasan, Papan (Gap G8)
	_assert_true(ResourceLoader.exists("res://src/core/majikan_reviews.gd"), "majikan_reviews.gd module exists")
	var MR := load("res://src/core/majikan_reviews.gd")
	var mr_methods := []
	if MR != null:
		for md in (MR as Script).get_script_method_list():
			mr_methods.append(String(md["name"]))
	_assert_true("generate_shift_review" in mr_methods, "MajikanReviews defines generate_shift_review()")
	_assert_true("compute_weekly_report" in mr_methods, "MajikanReviews defines compute_weekly_report()")
	_assert_true("get_shift_calendar" in mr_methods, "MajikanReviews defines get_shift_calendar()")
	_assert_true("get_local_leaderboard" in mr_methods, "MajikanReviews defines get_local_leaderboard()")

	var mr_inst: Object = (MR as Script).new() if MR != null else null
	if mr_inst != null and "generate_shift_review" in mr_methods and "compute_weekly_report" in mr_methods:
		# Shift review generation
		var rev: Dictionary = mr_inst.call("generate_shift_review", "ibu_kos_melati", 80, 1.0, 1, "id")
		_assert_true(int(rev.get("stars", 0)) >= 4, "High mood & 100% clean yields >= 4 stars")
		_assert_true(String(rev.get("comment", "")).length() > 5, "Shift review comment is non-empty")

		# Weekly report computation with empty state
		var rep_empty: Dictionary = mr_inst.call("compute_weekly_report", [], 7, "id")
		_assert_eq(int(rep_empty.get("shift_count", -1)), 0, "Empty reviews compute 0 shifts without crash")

		# Weekly report computation with reviews
		var sample_revs := [
			{"stars": 5, "author": "Ibu Melati", "comment": "Bagus sekali", "day": 1},
			{"stars": 4, "author": "Pak Agus", "comment": "Rapi", "day": 2},
		]
		var rep_full: Dictionary = mr_inst.call("compute_weekly_report", sample_revs, 7, "id")
		_assert_eq(int(rep_full.get("shift_count", 0)), 2, "Weekly report counts 2 shifts")
		_assert_true(float(rep_full.get("avg_stars", 0.0)) >= 4.0, "Average stars computed correctly")

		# Shift calendar 7 days
		var cal: Array = mr_inst.call("get_shift_calendar", 1, "kamar_kos", "id")
		_assert_eq(cal.size(), 7, "Shift calendar returns 7 days")

		# Local leaderboard ranking
		var mock_save_p := {"xp": 1250, "total_shifts_completed": 8, "trust_stars": 5}
		var lboard: Array = mr_inst.call("get_local_leaderboard", mock_save_p, "id")
		_assert_true(lboard.size() >= 4, "Leaderboard returns at least 4 ranks")
		var found_player := false
		for entry in lboard:
			if bool((entry as Dictionary).get("is_player", false)):
				found_player = true
				break
		_assert_true(found_player, "Player is present in leaderboard standings")

		if mr_inst is Node:
			(mr_inst as Node).free()

	# SaveStore schema retention and capping for employer_reviews and weekly_reports
	var mock_rev_raw := {
		"employer_reviews": [
			{"stars": 5}, {"stars": 4}, {"stars": 5}, {"stars": 5}, {"stars": 4},
			{"stars": 5}, {"stars": 4}, {"stars": 5}, {"stars": 5}, {"stars": 4},
			{"stars": 3}, {"stars": 2} # 12 items, must cap to 10
		],
		"weekly_reports": [
			{"week": 1}, {"week": 2}
		]
	}
	var clean_rev_sv: Dictionary = SaveStore.sanitize(mock_rev_raw)
	var cl_revs: Array = clean_rev_sv.get("employer_reviews", [])
	_assert_eq(cl_revs.size(), 10, "SaveStore caps employer_reviews to 10")
	var cl_reps: Array = clean_rev_sv.get("weekly_reports", [])
	_assert_eq(cl_reps.size(), 2, "SaveStore retains weekly_reports")

	# 62. Round 20: Wet-Ground Sheen (Gap G6) & Share Card Exporter (Gap G9)
	_assert_true(ResourceLoader.exists("res://src/core/share_card.gd"), "share_card.gd module exists")
	var SC := load("res://src/core/share_card.gd")
	var sc_methods := []
	if SC != null:
		for md in (SC as Script).get_script_method_list():
			sc_methods.append(String(md["name"]))
	_assert_true("generate_card_image" in sc_methods, "ShareCard defines generate_card_image()")
	_assert_true("export_png_buffer" in sc_methods, "ShareCard defines export_png_buffer()")

	var sc_inst: Object = (SC as Script).new() if SC != null else null
	if sc_inst != null and "generate_card_image" in sc_methods and "export_png_buffer" in sc_methods:
		var mock_save_sc := {
			"player_name": "Mbak Sari",
			"starter_style": "cepol",
			"skin_hex": "#B87A4B",
			"outfit_color_hex": "#4E7D63",
			"active_tier_id": "perumahan_36",
			"total_shifts_completed": 12,
			"balance_rp": 450000,
			"total_earnings_rp": 850000,
			"trust_stars": 5,
			"day": 8,
		}
		var card_img: Image = sc_inst.call("generate_card_image", mock_save_sc, "id")
		_assert_true(card_img != null and not card_img.is_empty(), "Generated card image is valid")
		_assert_eq(card_img.get_width() if card_img != null else 0, 512, "Card image width is 512")
		_assert_eq(card_img.get_height() if card_img != null else 0, 640, "Card image height is 640")

		var png_buf: PackedByteArray = sc_inst.call("export_png_buffer", mock_save_sc, "id")
		_assert_true(png_buf.size() > 100, "PNG buffer has valid payload size")
		# PNG Magic number 0x89, 0x50, 0x4E, 0x47
		_assert_true(png_buf.size() >= 4 and png_buf[0] == 0x89 and png_buf[1] == 0x50 and png_buf[2] == 0x4E and png_buf[3] == 0x47, "PNG buffer has PNG signature")

		if sc_inst is Node:
			(sc_inst as Node).free()

	# 63. Round 21: Contextual Street Dialogue (Day/Night/Rain) & Alive Ambience Soundscape
	var nb_s := load("res://src/core/neighborhood.gd") as Script
	var nb_methods: Array = []
	if nb_s != null:
		for md in nb_s.get_script_method_list():
			nb_methods.append(String(md["name"]))
	_assert_true("get_contextual_dialogue" in nb_methods, "Neighborhood defines get_contextual_dialogue()")

	# Rain dialogue test
	var dlg_rain_id: String = nb_s.call("get_contextual_dialogue", "pak_rt", 480, "hujan", "id") if (nb_s != null and "get_contextual_dialogue" in nb_methods) else ""
	_assert_true("hujan" in dlg_rain_id.to_lower() or "becek" in dlg_rain_id.to_lower() or "payung" in dlg_rain_id.to_lower() or "genangan" in dlg_rain_id.to_lower(), "Pak RT rain dialogue is contextual")
	var dlg_rain_en: String = nb_s.call("get_contextual_dialogue", "pak_rt", 480, "hujan", "en") if (nb_s != null and "get_contextual_dialogue" in nb_methods) else ""
	_assert_true("rain" in dlg_rain_en.to_lower() or "puddle" in dlg_rain_en.to_lower() or "umbrella" in dlg_rain_en.to_lower() or "wet" in dlg_rain_en.to_lower(), "Pak RT rain dialogue in EN is contextual")

	# Morning vs Night dialogue test
	var dlg_morn_id: String = nb_s.call("get_contextual_dialogue", "ibu_melati", 360, "cerah", "id") if (nb_s != null and "get_contextual_dialogue" in nb_methods) else "" # 06:00
	_assert_true("pagi" in dlg_morn_id.to_lower() or "sarapan" in dlg_morn_id.to_lower() or "subuh" in dlg_morn_id.to_lower(), "Ibu Melati morning dialogue references morning/breakfast")
	var dlg_night_id: String = nb_s.call("get_contextual_dialogue", "ibu_melati", 1260, "cerah", "id") if (nb_s != null and "get_contextual_dialogue" in nb_methods) else "" # 21:00
	_assert_true("malam" in dlg_night_id.to_lower() or "istirahat" in dlg_night_id.to_lower() or "tidur" in dlg_night_id.to_lower(), "Ibu Melati night dialogue references evening/rest")

	# claim_tip backward compatibility test
	var mock_sv_tip := {"tips_claimed": {}}
	var res_tip3: Dictionary = nb_s.call("claim_tip", mock_sv_tip, "pak_rt", "day_1") if nb_s != null else {}
	_assert_true(bool(res_tip3.get("claimed", false)), "claim_tip works with 3 arguments (backward compatible)")
	var res_tip6: Dictionary = nb_s.call("claim_tip", mock_sv_tip, "pak_rt", "day_2", 360, "hujan", "en") if nb_s != null else {}
	_assert_true(bool(res_tip6.get("claimed", false)), "claim_tip works with 6 arguments")

	# AudioSynth generator tests
	var as_s := load("res://src/core/audio_synth.gd") as Script
	var as_methods: Array = []
	if as_s != null:
		for md in as_s.get_script_method_list():
			as_methods.append(String(md["name"]))
	_assert_true("make_wet_footstep" in as_methods, "AudioSynth defines make_wet_footstep()")
	_assert_true("make_rooster_crow" in as_methods, "AudioSynth defines make_rooster_crow()")
	_assert_true("make_cat_meow" in as_methods, "AudioSynth defines make_cat_meow()")

	var wav_wet: AudioStreamWAV = as_s.call("make_wet_footstep") if (as_s != null and "make_wet_footstep" in as_methods) else null
	_assert_true(wav_wet != null and wav_wet.data.size() > 500, "make_wet_footstep produces non-empty audio")
	_assert_eq(wav_wet.format if wav_wet != null else -1, AudioStreamWAV.FORMAT_16_BITS, "make_wet_footstep uses 16-bit PCM")

	var wav_roost: AudioStreamWAV = as_s.call("make_rooster_crow") if (as_s != null and "make_rooster_crow" in as_methods) else null
	_assert_true(wav_roost != null and wav_roost.data.size() > 5000, "make_rooster_crow produces valid morning crow")

	var wav_cat: AudioStreamWAV = as_s.call("make_cat_meow") if (as_s != null and "make_cat_meow" in as_methods) else null
	_assert_true(wav_cat != null and wav_cat.data.size() > 2000, "make_cat_meow produces valid cat meow")

	# 64. Round 22: Citizen Affinity Meter (Dimensi 2) & Off-Shift Foraging Side-Hustle (Dimensi 4)
	var sf_s := load("res://src/core/side_foraging.gd") as Script
	_assert_true(sf_s != null, "SideForaging script loads successfully")

	# Affinity tests
	var test_sv := Progression.create_player_save()
	_assert_true(test_sv.has("citizen_affinity"), "Progression.create_player_save initializes citizen_affinity")
	_assert_true(test_sv.has("daily_gathered_spots"), "Progression.create_player_save initializes daily_gathered_spots")

	_assert_eq(nb_s.call("get_affinity", test_sv, "pak_rt") if nb_s != null else -1, 0, "Default affinity is 0")
	var t_baru: Dictionary = nb_s.call("get_affinity_tier", 10, "id") if nb_s != null else {}
	_assert_eq(String(t_baru.get("tier_id", "")), "warga_baru", "0-24 affinity is warga_baru")
	_assert_eq(float(t_baru.get("tip_mult", 0.0)), 1.0, "warga_baru tip_mult is 1.0")

	var t_akrab: Dictionary = nb_s.call("get_affinity_tier", 65, "id") if nb_s != null else {}
	_assert_eq(String(t_akrab.get("tier_id", "")), "akrab", "50-74 affinity is akrab")
	_assert_eq(float(t_akrab.get("tip_mult", 0.0)), 1.15, "akrab tip_mult is 1.15")

	var t_keluarga: Dictionary = nb_s.call("get_affinity_tier", 90, "en") if nb_s != null else {}
	_assert_eq(String(t_keluarga.get("tier_id", "")), "keluarga", "75-100 affinity is keluarga")
	_assert_eq(float(t_keluarga.get("tip_mult", 0.0)), 1.25, "keluarga tip_mult is 1.25")
	_assert_true("family" in String(t_keluarga.get("label", "")).to_lower(), "keluarga label localized in EN")

	var sv_aff: Dictionary = nb_s.call("add_affinity", test_sv, "pak_rt", 15) if nb_s != null else test_sv
	_assert_eq(nb_s.call("get_affinity", sv_aff, "pak_rt") if nb_s != null else -1, 15, "add_affinity increases score")
	var sv_cap: Dictionary = nb_s.call("add_affinity", sv_aff, "pak_rt", 200) if nb_s != null else sv_aff
	_assert_eq(nb_s.call("get_affinity", sv_cap, "pak_rt") if nb_s != null else -1, 100, "add_affinity clamps to 100")

	# Foraging spot tests
	var sv_forage := Progression.create_player_save()
	sv_forage["energy"] = 10
	sv_forage["day"] = 3
	var can_rongsok: Dictionary = sf_s.call("can_gather", sv_forage, "rongsok") if sf_s != null else {}
	_assert_true(bool(can_rongsok.get("ok", false)), "Can gather rongsok with sufficient energy")

	var sv_no_nrg := sv_forage.duplicate(true)
	sv_no_nrg["energy"] = 1
	var can_no_nrg: Dictionary = sf_s.call("can_gather", sv_no_nrg, "rongsok") if sf_s != null else {}
	_assert_true(not bool(can_no_nrg.get("ok", true)), "Cannot gather rongsok with low energy")

	var g_res: Dictionary = sf_s.call("perform_gather", sv_forage, "rongsok", "id") if sf_s != null else {}
	_assert_true(bool(g_res.get("ok", false)), "perform_gather rongsok succeeds")
	var sv_after: Dictionary = g_res.get("save", {})
	_assert_true(int(sv_after.get("balance_rp", 0)) > int(sv_forage.get("balance_rp", 0)), "rongsok rewards balance_rp")
	_assert_true(int(sv_after.get("energy", 0)) < int(sv_forage.get("energy", 0)), "rongsok expends energy")

	# Cooldown test on same day
	var can_again: Dictionary = sf_s.call("can_gather", sv_after, "rongsok") if sf_s != null else {}
	_assert_true(not bool(can_again.get("ok", true)), "Cannot gather same spot twice in one day")

	# Herbal spot test
	var h_res: Dictionary = sf_s.call("perform_gather", sv_forage, "herbal", "id") if sf_s != null else {}
	_assert_true(bool(h_res.get("ok", false)), "perform_gather herbal succeeds")
	var sv_herbal: Dictionary = h_res.get("save", {})
	_assert_true(int(sv_herbal.get("mood", 0)) >= int(sv_forage.get("mood", 0)), "herbal restores mood")

	# SaveStore sanitization test
	var dirty_aff_sv := {
		"citizen_affinity": {"pak_rt": 85, "bang_ojek": 150, "invalid": "text"},
		"daily_gathered_spots": {"rongsok": 3, "fake": "foo"}
	}
	var clean_aff_sv: Dictionary = SaveStore.sanitize(dirty_aff_sv)
	_assert_eq(int(clean_aff_sv["citizen_affinity"].get("pak_rt", 0)), 85, "sanitize preserves valid affinity")
	_assert_eq(int(clean_aff_sv["citizen_affinity"].get("bang_ojek", 0)), 100, "sanitize clamps overflow affinity to 100")
	_assert_true(not clean_aff_sv["citizen_affinity"].has("invalid"), "sanitize strips invalid affinity value")
	_assert_eq(int(clean_aff_sv["daily_gathered_spots"].get("rongsok", 0)), 3, "sanitize preserves valid gathered spot")
	_assert_true(not clean_aff_sv["daily_gathered_spots"].has("fake"), "sanitize strips non-integer spot day")

	# 65. Round 23: Dimensi 5 — Spontaneous Street Incidents
	var si_script := load("res://src/core/street_incidents.gd") as Script
	_assert_true(si_script != null, "street_incidents.gd loads successfully")
	var si_obj: Object = si_script.new() if si_script != null else null
	if si_obj != null:
		var inc_reg: Dictionary = si_script.get("INCIDENTS") if "INCIDENTS" in si_script else {}
		_assert_true(inc_reg.has("pemadaman_pln"), "INCIDENTS defines pemadaman_pln")
		_assert_true(inc_reg.has("kerja_bakti"), "INCIDENTS defines kerja_bakti")
		_assert_true(inc_reg.has("gerobak_sayur"), "INCIDENTS defines gerobak_sayur")
		_assert_true(inc_reg.has("arisan_pkk"), "INCIDENTS defines arisan_pkk")

		# Deterministic daily incident
		var inc_day2: Dictionary = si_script.call("get_daily_incident", 2, "cerah")
		_assert_true(not inc_day2.is_empty(), "get_daily_incident returns valid incident on Day 2")

		# Active check with anti-farming guard
		var is_act: bool = si_script.call("is_incident_active", inc_day2, 600, "street", 2, 0)
		_assert_true(is_act, "is_incident_active true during trigger window on street")

		var is_farm: bool = si_script.call("is_incident_active", inc_day2, 600, "street", 2, 2)
		_assert_true(not is_farm, "is_incident_active false if already resolved today")

		var is_wrong_mode: bool = si_script.call("is_incident_active", inc_day2, 600, "home", 2, 0)
		_assert_true(not is_wrong_mode, "is_incident_active false outside street mode")

		# Resolve choice with energy guard
		var sv_inc := Progression.create_player_save()
		sv_inc["energy"] = 2
		sv_inc["day"] = 2
		var res_low: Dictionary = si_script.call("resolve_choice", sv_inc, "kerja_bakti", "help", 2)
		_assert_true(not bool(res_low.get("ok", true)), "resolve_choice rejects if energy < cost")
		_assert_eq(String(res_low.get("reason", "")), "low_energy", "Reason is low_energy")

		sv_inc["energy"] = 20
		var res_ok: Dictionary = si_script.call("resolve_choice", sv_inc, "kerja_bakti", "help", 2)
		_assert_true(bool(res_ok.get("ok", false)), "resolve_choice succeeds with sufficient energy")
		var sv_inc_after: Dictionary = res_ok.get("save", {})
		_assert_eq(int(sv_inc_after.get("last_incident_day", 0)), 2, "last_incident_day updated to 2")
		_assert_true(int(sv_inc_after.get("balance_rp", 0)) > int(sv_inc.get("balance_rp", 0)), "kerja_bakti rewards money")

		# Counterplay test with genset_mini
		var sv_no_genset := Progression.create_player_save()
		sv_no_genset["day"] = 3
		sv_no_genset["mood"] = 60
		var r_no_g: Dictionary = si_script.call("resolve_choice", sv_no_genset, "pemadaman_pln", "endure", 3)
		var sv_after_no_g: Dictionary = r_no_g.get("save", {})
		_assert_true(int(sv_after_no_g.get("mood", 0)) < 60, "pemadaman_pln without genset reduces mood")

		var sv_with_genset := Progression.create_player_save()
		sv_with_genset["day"] = 3
		sv_with_genset["mood"] = 60
		sv_with_genset["unlocked_kos_upgrades"] = ["genset_mini"]
		var r_g: Dictionary = si_script.call("resolve_choice", sv_with_genset, "pemadaman_pln", "endure", 3)
		var sv_after_g: Dictionary = r_g.get("save", {})
		_assert_true(int(sv_after_g.get("mood", 0)) >= 60, "pemadaman_pln with genset_mini prevents mood drop")

		(si_obj as Node).free() if si_obj is Node else null

	# Sanitization test
	var dirty_inc_sv := {
		"last_incident_day": "5",
		"resolved_street_incidents": ["2:kerja_bakti", "2:kerja_bakti", 123, "3:pemadaman_pln"]
	}
	var clean_inc_sv: Dictionary = SaveStore.sanitize(dirty_inc_sv)
	_assert_eq(int(clean_inc_sv.get("last_incident_day", 0)), 5, "sanitize converts last_incident_day to int")
	var r_list: Array = clean_inc_sv.get("resolved_street_incidents", [])
	_assert_eq(r_list.size(), 2, "sanitize deduplicates and filters non-string incident entries")

	# 66. Indonesian Skin Tones & Shading Calibration
	var default_save := Progression.create_player_save()
	_assert_eq(String(default_save.get("skin_hex", "")), "#CA8E5E", "Default player skin is canonical Sawo Matang #CA8E5E")

	# Legacy hex migrations
	var leg_b8 := SaveStore.sanitize({"skin_hex": "#B87A4B"})
	_assert_eq(String(leg_b8.get("skin_hex", "")), "#CA8E5E", "Legacy #B87A4B migrates to #CA8E5E")

	var leg_c6 := SaveStore.sanitize({"skin_hex": "#C68B59"})
	_assert_eq(String(leg_c6.get("skin_hex", "")), "#CA8E5E", "Legacy #C68B59 migrates to #CA8E5E")

	var leg_fair := SaveStore.sanitize({"skin_hex": "#D49E72"})
	_assert_eq(String(leg_fair.get("skin_hex", "")), "#EBB894", "Legacy fair #D49E72 migrates to #EBB894")

	var leg_deep := SaveStore.sanitize({"skin_hex": "#8F5733"})
	_assert_eq(String(leg_deep.get("skin_hex", "")), "#A86C42", "Legacy deep #8F5733 migrates to #A86C42")

	# 67. Browser Fluidity & Vibrant Tropical Indonesian Grading
	var env_test := Environment.new()
	env_test.tonemap_mode = Environment.TONE_MAPPER_AGX
	ArtAtmosphere.apply_lighting(null, null, env_test, "siang", "cerah", "home")
	_assert_eq(env_test.tonemap_mode, Environment.TONE_MAPPER_AGX, "Atmosphere preserves AgX tonemapper without runtime recompile")
	_assert_true(env_test.adjustment_saturation >= 1.25, "Atmosphere siang saturation boosted to >= 1.25 for tropical vibrancy")

	var env_pagi := Environment.new()
	ArtAtmosphere.apply_lighting(null, null, env_pagi, "pagi", "cerah", "home")
	_assert_true(env_pagi.adjustment_saturation >= 1.22, "Atmosphere pagi saturation boosted to >= 1.22")

	var env_sore := Environment.new()
	ArtAtmosphere.apply_lighting(null, null, env_sore, "sore", "cerah", "home")
	_assert_true(env_sore.adjustment_saturation >= 1.24, "Atmosphere sore saturation boosted to >= 1.24")

	var sh_code := FileAccess.get_file_as_string("res://shaders/hd_sharpen.gdshader")
	_assert_true(not ("warm_tint" in sh_code), "hd_sharpen does not use muddy warm_tint desaturation")

	# 68. Narrative & Event Depth: 30 dilemmas, 10 quest arcs, 10 incidents, 10 missions, 18 chat days
	var HD2 := load("res://src/core/household_dilemmas.gd") as Script
	var all_dilemmas: Dictionary = HD2.get("DILEMMAS") if HD2 != null else {}
	_assert_eq(all_dilemmas.size(), 30, "Household dilemmas expand to 30 entries (six per career tier)")
	var tier_dilemma_counts := {"kamar_kos": 0, "kampung": 0, "perumahan_36": 0, "perumahan_45": 0, "cluster_elite": 0}
	var dilemma_errors: Array = []
	for raw_did in all_dilemmas:
		var did2 := String(raw_did)
		var d2: Dictionary = all_dilemmas[raw_did]
		if String(d2.get("id", "")) != did2:
			dilemma_errors.append("id mismatch: " + did2)
		var tier2 := String(d2.get("tier_id", ""))
		if tier_dilemma_counts.has(tier2):
			tier_dilemma_counts[tier2] += 1
		else:
			dilemma_errors.append("unknown tier: " + did2)
		for field in ["speaker_id", "title_id", "title_en", "prompt_id", "prompt_en"]:
			if String(d2.get(field, "")).is_empty():
				dilemma_errors.append("missing %s: %s" % [field, did2])
		var d_choices: Array = d2.get("choices", [])
		if d_choices.size() < 2:
			dilemma_errors.append("fewer than 2 choices: " + did2)
		for choice in d_choices:
			for field in ["label_id", "label_en", "outcome_id", "outcome_en"]:
				if String(choice.get(field, "")).is_empty():
					dilemma_errors.append("choice missing %s: %s" % [field, did2])
			var req_up2 := String(choice.get("required_upgrade", ""))
			if req_up2 != "" and not Progression.KOS_UPGRADES.has(req_up2):
				dilemma_errors.append("unknown required_upgrade %s: %s" % [req_up2, did2])
	_assert_eq(dilemma_errors.size(), 0, "Every dilemma has unique id, valid tier, bilingual copy and upgrade guards: %s" % str(dilemma_errors.slice(0, 4)))
	_assert_eq(int(tier_dilemma_counts["kamar_kos"]), 6, "kamar_kos has six dilemmas")
	_assert_eq(int(tier_dilemma_counts["kampung"]), 6, "kampung has six dilemmas")
	_assert_eq(int(tier_dilemma_counts["perumahan_36"]), 6, "perumahan_36 has six dilemmas")
	_assert_eq(int(tier_dilemma_counts["perumahan_45"]), 6, "perumahan_45 has six dilemmas")
	_assert_eq(int(tier_dilemma_counts["cluster_elite"]), 6, "cluster_elite has six dilemmas")
	_assert_true(all_dilemmas.has("dilemma_kos_kamar_mandi") and all_dilemmas.has("dilemma_kampung_bola_gang") and all_dilemmas.has("dilemma_p36_sampah") and all_dilemmas.has("dilemma_p45_kebaya") and all_dilemmas.has("dilemma_elite_rapor"), "Five new original tier dilemmas extend the pool")

	var NQ2 := load("res://src/core/neighbor_quests.gd") as Script
	var all_arcs: Dictionary = NQ2.get("QUEST_ARCS") if NQ2 != null else {}
	_assert_eq(all_arcs.size(), 10, "Neighbor quests expand to 10 three-stage arcs")
	var quest_ids2: Array = []
	var quest_errors: Array = []
	for raw_npc in all_arcs:
		var arc2: Array = all_arcs[raw_npc]
		if arc2.size() != 3:
			quest_errors.append("not three stages: " + String(raw_npc))
		for idx_a in range(arc2.size()):
			var q2: Dictionary = arc2[idx_a]
			var qid2 := String(q2.get("id", ""))
			if qid2.is_empty() or qid2 in quest_ids2:
				quest_errors.append("missing/duplicate quest id: " + qid2)
			quest_ids2.append(qid2)
			if int(q2.get("stage", 0)) != idx_a + 1:
				quest_errors.append("stage order mismatch: " + qid2)
			for field in ["title_id", "title_en", "prompt_id", "prompt_en", "outcome_id", "outcome_en"]:
				if String(q2.get(field, "")).is_empty():
					quest_errors.append("%s missing %s" % [qid2, field])
			if int(q2.get("energy_cost", -1)) < 0 or int(q2.get("reward_xp", -1)) < 0:
				quest_errors.append("negative cost/reward: " + qid2)
	_assert_eq(quest_errors.size(), 0, "Every quest arc has 3 ordered bilingual stages with valid rewards: %s" % str(quest_errors.slice(0, 4)))
	_assert_eq(quest_ids2.size(), 30, "Ten quest arcs expose 30 playable stages")
	var nq_chain := Progression.create_player_save()
	nq_chain["day"] = 1
	nq_chain["energy"] = 100
	_assert_eq(String(NQ2.call("get_active_quest_for_npc", "mbak_dewi", nq_chain).get("id", "")), "quest_dewi_latihan", "New Mbak Dewi arc starts at interview practice")
	var nq_chain_r1: Dictionary = NQ2.call("resolve_quest", nq_chain, "quest_dewi_latihan", 0)
	nq_chain = nq_chain_r1["save"]
	nq_chain["day"] = 2
	_assert_eq(String(NQ2.call("get_active_quest_for_npc", "mbak_dewi", nq_chain).get("id", "")), "quest_dewi_seragam", "New Mbak Dewi arc advances to stage 2 on the next day")
	nq_chain = (NQ2.call("resolve_quest", nq_chain, "quest_dewi_seragam", 0) as Dictionary)["save"]
	nq_chain["day"] = 3
	_assert_eq(String(NQ2.call("get_active_quest_for_npc", "mbak_dewi", nq_chain).get("id", "")), "quest_dewi_rekomendasi", "New Mbak Dewi arc advances to stage 3 on the next day")

	var SI2 := load("res://src/core/street_incidents.gd") as Script
	var all_incidents: Dictionary = SI2.get("INCIDENTS") if SI2 != null else {}
	_assert_eq(all_incidents.size(), 10, "Street incidents expand to 10 entries")
	var incident_errors: Array = []
	for raw_iid in all_incidents:
		var iid2 := String(raw_iid)
		var inc2: Dictionary = all_incidents[raw_iid]
		if String(inc2.get("id", "")) != iid2:
			incident_errors.append("id mismatch: " + iid2)
		for field in ["name_id", "name_en", "desc_id", "desc_en"]:
			if String(inc2.get(field, "")).is_empty():
				incident_errors.append("%s missing %s" % [iid2, field])
		var wa2: Dictionary = inc2.get("wa_post", {})
		if String(wa2.get("text_id", "")).is_empty() or String(wa2.get("text_en", "")).is_empty():
			incident_errors.append("unlocalized wa_post: " + iid2)
		var tw2: Array = inc2.get("trigger_window", [])
		if tw2.size() != 2 or int(tw2[0]) < 0 or int(tw2[1]) > 1440 or int(tw2[0]) >= int(tw2[1]):
			incident_errors.append("invalid trigger window: " + iid2)
		var i_choices: Array = inc2.get("choices", [])
		if i_choices.size() < 2:
			incident_errors.append("fewer than 2 choices: " + iid2)
		for choice in i_choices:
			if String(choice.get("id", "")).is_empty() or String(choice.get("label_id", "")).is_empty() or String(choice.get("label_en", "")).is_empty():
				incident_errors.append("missing choice localization: " + iid2)
	_assert_eq(incident_errors.size(), 0, "Every street incident has a window, bilingual post/copy and >=2 choices: %s" % str(incident_errors.slice(0, 4)))
	var rotation_ids: Array = []
	for day_rot in range(2, 12):
		var rot_inc: Dictionary = SI2.call("get_daily_incident", day_rot, "cerah")
		if not rotation_ids.has(String(rot_inc.get("id", ""))):
			rotation_ids.append(String(rot_inc.get("id", "")))
	_assert_eq(rotation_ids.size(), 10, "Ten-day incident rotation covers all ten street events")

	_assert_eq(ArtRetention.MISSIONS_POOL.size(), 10, "Daily mission pool expands to 10 configs")
	var mission_ids2: Array = []
	var valid_mission_events := ["shifts", "neighbors", "calls", "boosts", "chores"]
	var mission_errors: Array = []
	for mcfg in ArtRetention.MISSIONS_POOL:
		var mid2 := String(mcfg.get("id", ""))
		if mid2.is_empty() or mid2 in mission_ids2:
			mission_errors.append("bad mission id: " + mid2)
		mission_ids2.append(mid2)
		if not (String(mcfg.get("event", "")) in valid_mission_events):
			mission_errors.append("unsupported event: " + mid2)
		if String(mcfg.get("label_id", "")).is_empty() or String(mcfg.get("label_en", "")).is_empty():
			mission_errors.append("unlocalized: " + mid2)
		if int(mcfg.get("target", 0)) <= 0 or int(mcfg.get("rp", 0)) <= 0 or int(mcfg.get("xp", 0)) <= 0:
			mission_errors.append("invalid target/reward: " + mid2)
	_assert_eq(mission_errors.size(), 0, "Every mission uses a supported counter with positive bilingual rewards: %s" % str(mission_errors.slice(0, 4)))

	var RTC2 := load("res://src/core/rt_chat_feed.gd") as Script
	var scheduled2: Array = RTC2.get_script_constant_map().get("SCHEDULED_MESSAGES", []) if RTC2 != null else []
	var members2: Dictionary = RTC2.get("MEMBERS") if RTC2 != null else {}
	_assert_eq(scheduled2.size(), 18, "Neighborhood group chat expands to 18 daily threads")
	var feed_day18: Array = RTC2.call("get_daily_feed", 18, "kamar_kos", "en") if RTC2 != null else []
	_assert_true(feed_day18.size() >= 3 and String((feed_day18[0] as Dictionary).get("text", "")) != "", "Day 18 chat thread localizes to English")
	var feed_errors: Array = []
	for day_idx in range(scheduled2.size()):
		var day_thread: Array = scheduled2[day_idx]
		if day_thread.size() < 3:
			feed_errors.append("thread %d has fewer than 3 messages" % (day_idx + 1))
		for msg in day_thread:
			if not members2.has(String(msg.get("sender", ""))):
				feed_errors.append("unknown sender in thread %d" % (day_idx + 1))
			if String(msg.get("id", "")).is_empty() or String(msg.get("en", "")).is_empty():
				feed_errors.append("unlocalized message in thread %d" % (day_idx + 1))
		var quick2: Array = RTC2.call("get_quick_replies", day_idx + 1, "id")
		if quick2.size() < 2:
			feed_errors.append("thread %d needs at least 2 quick replies" % (day_idx + 1))
	_assert_eq(feed_errors.size(), 0, "All 18 feed threads have >=3 localized messages and matching replies: %s" % str(feed_errors.slice(0, 4)))
	_assert_true("RTChatFeed.MEMBERS.size()" in mg_src and "Grup Warga RT 04 · %d Anggota" in mg_src, "Chat header member count derives from the member roster")
	_assert_true(all_dilemmas.size() + all_arcs.size() + all_incidents.size() + ArtRetention.MISSIONS_POOL.size() >= 52, "Narrative event pipeline reaches the 52-entry parity floor before counting chat threads")

	# 69. Daily Practice: 14 original activities across 8 new mechanics (20 playable entries total)
	var HA := load("res://src/core/home_activities.gd") as Script
	var activities: Dictionary = HA.get("ACTIVITIES") if HA != null else {}
	_assert_eq(activities.size(), 14, "Daily Practice exposes 14 original household activities")
	var activity_errors: Array = []
	var new_mechanics: Array = []
	var activity_id_list: Array = []
	var valid_skills := ["sweeping", "tidiness", "cooking", "laundry"]
	for raw_aid in activities:
		var aid2 := String(raw_aid)
		var act2: Dictionary = activities[raw_aid]
		activity_id_list.append(aid2)
		if String(act2.get("id", "")) != aid2:
			activity_errors.append("id mismatch " + aid2)
		if not (String(act2.get("skill", "")) in valid_skills):
			activity_errors.append("invalid skill " + aid2)
		for field in ["title_id", "title_en", "desc_id", "desc_en"]:
			if String(act2.get(field, "")).is_empty():
				activity_errors.append("%s missing %s" % [aid2, field])
		if int(act2.get("reward_skill_xp", 0)) <= 0 or int(act2.get("reward_mood", 0)) <= 0:
			activity_errors.append("missing reward " + aid2)
		var mech2 := String(act2.get("mechanic", ""))
		if not (mech2 in new_mechanics):
			new_mechanics.append(mech2)
		if not (HA.get("MECHANIC_INFO") as Dictionary).has(mech2):
			activity_errors.append("no mechanic hint " + aid2)
		match mech2:
			"sequence":
				var seq_rounds: Array = act2.get("rounds", [])
				if seq_rounds.size() < 2:
					activity_errors.append("sequence needs 2 rounds " + aid2)
				for r_idx in range(seq_rounds.size()):
					var sr: Dictionary = seq_rounds[r_idx]
					var sid_steps: Array = sr.get("steps_id", [])
					var sen_steps: Array = sr.get("steps_en", [])
					if sid_steps.size() < 4 or sid_steps.size() != sen_steps.size():
						activity_errors.append("bad sequence steps " + aid2)
					var seen_steps: Array = []
					for step_lbl in sid_steps:
						if String(step_lbl).is_empty() or String(step_lbl) in seen_steps:
							activity_errors.append("duplicate/empty step " + aid2)
						seen_steps.append(String(step_lbl))
					if not bool(HA.call("sequence_answer_ok", aid2, r_idx, sid_steps)):
						activity_errors.append("correct sequence rejected " + aid2)
					var wrong_seq: Array = sid_steps.duplicate()
					if wrong_seq.size() >= 2:
						var tmp_step: Variant = wrong_seq[0]
						wrong_seq[0] = wrong_seq[1]
						wrong_seq[1] = tmp_step
					if bool(HA.call("sequence_answer_ok", aid2, r_idx, wrong_seq)):
						activity_errors.append("wrong sequence accepted " + aid2)
			"sort", "pick":
				var or_rounds: Array = act2.get("rounds", [])
				if or_rounds.size() < 2:
					activity_errors.append("rounds need at least 2 " + aid2)
				for r_idx in range(or_rounds.size()):
					var rr: Dictionary = or_rounds[r_idx]
					var opts_i: Array = rr.get("options_id", [])
					var opts_e: Array = rr.get("options_en", [])
					var ans_i := int(rr.get("answer", -1))
					if opts_i.size() < 2 or opts_i.size() != opts_e.size() or ans_i < 0 or ans_i >= opts_i.size():
						activity_errors.append("bad options/answer " + aid2)
					if String(rr.get("item_id" if mech2 == "sort" else "question_id", "")).is_empty():
						activity_errors.append("missing prompt " + aid2)
					if not bool(HA.call("round_answer_ok", aid2, r_idx, ans_i)):
						activity_errors.append("correct answer rejected " + aid2)
					if bool(HA.call("round_answer_ok", aid2, r_idx, (ans_i + 1) % opts_i.size())):
						activity_errors.append("wrong answer accepted " + aid2)
			"count":
				if int(act2.get("target", 0)) <= 0 or String(act2.get("unit_id", "")).is_empty() or String(act2.get("unit_en", "")).is_empty():
					activity_errors.append("invalid count data " + aid2)
			"match":
				var pids: Array = act2.get("pairs_id", [])
				var pens: Array = act2.get("pairs_en", [])
				if pids.size() < 3 or pids.size() != pens.size():
					activity_errors.append("invalid match pairs " + aid2)
			"target":
				if int(act2.get("rounds", 0)) <= 0 or (act2.get("items_id", []) as Array).size() < 5 or (act2.get("items_id", []) as Array).size() != (act2.get("items_en", []) as Array).size():
					activity_errors.append("invalid target data " + aid2)
			"stop", "hold":
				if int(act2.get("rounds", 0)) <= 0:
					activity_errors.append("missing timing rounds " + aid2)
			_:
				activity_errors.append("unknown mechanic %s on %s" % [mech2, aid2])
	_assert_eq(activity_errors.size(), 0, "Every practice activity has valid bilingual data, rewards and answer keys: %s" % str(activity_errors.slice(0, 5)))
	_assert_eq(new_mechanics.size(), 8, "Daily Practice adds 8 new input mechanics")
	var all_mechanics: Array = new_mechanics.duplicate()
	for chore_loop in ChoreEngine.CHORE_MINI_LOOPS.values():
		if not (String(chore_loop) in all_mechanics):
			all_mechanics.append(String(chore_loop))
	_assert_eq(all_mechanics.size(), 11, "Six chores + 14 practices cover 11 distinct mechanics")
	_assert_true(ChoreEngine.CHORES.size() + activities.size() >= 20, "Playable activity vocabulary reaches the 20-entry floor")

	var practice_sv := Progression.create_player_save()
	practice_sv["mood"] = 50
	var practice_first: Dictionary = HA.call("record_result", practice_sv, "dust_target", true, "2026-12-27")
	_assert_true(bool(practice_first.get("ok", false)) and bool(practice_first.get("rewarded", false)), "First successful practice grants a reward")
	_assert_eq(int(practice_first["save"]["skill_xp"]["sweeping"]), 8, "dust_target adds its defined sweeping XP")
	_assert_eq(int(practice_first["save"]["mood"]), 53, "dust_target adds its defined mood reward")
	_assert_eq((HA.call("get_completed_today", practice_first["save"], "2026-12-27") as Array).size(), 1, "Completed practice is listed for today")
	var practice_dup: Dictionary = HA.call("record_result", practice_first["save"], "dust_target", true, "2026-12-27")
	_assert_true(not bool(practice_dup.get("rewarded", true)), "Same practice cannot reward twice in one day")
	var practice_next: Dictionary = HA.call("record_result", practice_first["save"], "dust_target", true, "2026-12-28")
	_assert_true(bool(practice_next.get("rewarded", false)), "Practice rewards reset on the next day")
	var practice_fail: Dictionary = HA.call("record_result", practice_sv, "dust_target", false, "2026-12-27")
	_assert_true(not bool(practice_fail.get("rewarded", true)) and int(practice_fail["save"].get("mood", 0)) == 50, "Failed practice grants no reward and does not mutate the save")
	_assert_eq((HA.call("get_completed_today", practice_first["save"], "2026-12-28") as Array).size(), 0, "Yesterday's completions do not carry into today")
	var practice_saved: Dictionary = SaveStore.deserialize(SaveStore.serialize(practice_first["save"]))
	_assert_eq((HA.call("get_completed_today", practice_saved, "2026-12-27") as Array).size(), 1, "SaveStore preserves practice completion ids")
	var dirty_practice: Dictionary = SaveStore.sanitize({"practice_log": {"date": "2026-12-27", "ids": ["dust_target", "bogus_activity", "dust_target"]}})
	_assert_eq((dirty_practice["practice_log"]["ids"] as Array).size(), 1, "SaveStore filters unknown and duplicate practice ids")

	# 70. Daily Practice scene playthrough: drive every activity to completion
	var pg_ps := load("res://scenes/main_game.tscn") as PackedScene
	_assert_true(pg_ps != null, "main_game scene loads for practice playthrough")
	if pg_ps != null:
		var pg_inst := pg_ps.instantiate()
		pg_inst._skip_onboarding = true
		root.add_child(pg_inst)
		await process_frame
		pg_inst._save = Progression.create_player_save()
		pg_inst._save["onboarding_done"] = true
		pg_inst._save["guide_seen"] = true
		pg_inst._save["tutorial_step"] = 4
		pg_inst._refresh_hud()
		var driven_mechanics: Array = []
		for raw_pid2 in HA.get("ACTIVITIES").keys():
			var pid2 := String(raw_pid2)
			var p_act: Dictionary = HA.get("ACTIVITIES")[raw_pid2]
			var p_mech := String(p_act.get("mechanic", ""))
			if not (p_mech in driven_mechanics):
				driven_mechanics.append(p_mech)
			pg_inst._open_practice_activity(pid2, false)
			_assert_true(bool(pg_inst._practice_active), "Practice overlay opens for " + pid2)
			var drive_guard := 0
			while not bool(pg_inst._practice_state.get("finished", false)) and drive_guard < 30:
				drive_guard += 1
				match p_mech:
					"target":
						pg_inst._practice_target_press(int(pg_inst._practice_state["target_index"]))
					"sequence":
						var expected_step := String((pg_inst._practice_state["correct_steps"] as Array)[int(pg_inst._practice_state["progress"])])
						if pg_inst._practice_fold_board != null and is_instance_valid(pg_inst._practice_fold_board):
							pg_inst._practice_fold_step_pressed(expected_step)
						elif pg_inst._practice_scene_board != null and is_instance_valid(pg_inst._practice_scene_board):
							pg_inst._practice_order_step_pressed(expected_step)
						else:
							var step_btn: Button = null
							for pbtn in pg_inst._practice_buttons:
								if pbtn is Button and pbtn.text == expected_step and not bool(pbtn.get_meta("used_step", false)):
									step_btn = pbtn
									break
							_assert_true(step_btn != null, "Practice sequence button exists for " + pid2)
							if step_btn != null:
								pg_inst._practice_sequence_press(expected_step, step_btn)
							else:
								break
					"sort", "pick":
						pg_inst._practice_choice_press(int((p_act["rounds"][int(pg_inst._practice_round_index)] as Dictionary)["answer"]))
					"count":
						pg_inst._practice_count_change(int(pg_inst._practice_state["target"]))
						pg_inst._practice_count_confirm()
					"stop":
						pg_inst._practice_state["value"] = 0.50
						pg_inst._practice_stop_press()
					"hold":
						pg_inst._practice_hold_start()
						pg_inst._practice_state["charge"] = 0.70
						pg_inst._practice_hold_release()
					"match":
						var matched_now: Array = pg_inst._practice_state.get("matched", [])
						var match_labels: Array = pg_inst._practice_state["labels"]
						var pair_found := false
						for pair_lbl in p_act["pairs_id"]:
							var pair_indices: Array = []
							for mi in range(match_labels.size()):
								if String(match_labels[mi]) == String(pair_lbl) and not (mi in matched_now) and not (mi in pair_indices):
									pair_indices.append(mi)
							if pair_indices.size() >= 2:
								pg_inst._practice_match_press(int(pair_indices[0]))
								pg_inst._practice_match_press(int(pair_indices[1]))
								pair_found = true
								break
						if not pair_found:
							break
			_assert_true(bool(pg_inst._practice_state.get("finished", false)), "Practice playthrough completes " + pid2)
			pg_inst._close_practice_activity()
		_assert_eq(driven_mechanics.size(), 8, "Practice playthrough exercises all 8 new mechanics")
		var p_log: Dictionary = pg_inst._save.get("practice_log", {})
		_assert_eq((p_log.get("ids", []) as Array).size(), 14, "Practice playthrough records all 14 daily rewards")
		for skill_name in Progression.SKILL_KEYS:
			_assert_true(int((pg_inst._save.get("skill_xp", {}) as Dictionary).get(skill_name, 0)) > 0, "Practice playthrough grows skill: " + String(skill_name))
		pg_inst._open_practice_activity("fold_sequence", false)
		pg_inst._practice_feedback.text = "Stale previous round"
		pg_inst._render_practice_round()
		_assert_eq(pg_inst._practice_feedback.text, "", "A new practice round clears the previous round's feedback")
		pg_inst._close_practice_activity()
		root.remove_child(pg_inst)
		pg_inst.queue_free()
		await process_frame

	# 71. Room upgrade catalog: 15 purchasable facilities with valid effects
	_assert_eq(Progression.KOS_UPGRADES.size(), 15, "Kos facilities expand to 15 upgrades")
	var upgrade_errors: Array = []
	for raw_upid in Progression.KOS_UPGRADES:
		var upid := String(raw_upid)
		var up_cfg: Dictionary = Progression.KOS_UPGRADES[raw_upid]
		if String(up_cfg.get("id", "")) != upid:
			upgrade_errors.append("id mismatch " + upid)
		if int(up_cfg.get("cost_rp", 0)) <= 0:
			upgrade_errors.append("non-positive cost " + upid)
		if String(up_cfg.get("label_id", "")).is_empty() or String(up_cfg.get("label_en", "")).is_empty():
			upgrade_errors.append("unlocalized label " + upid)
		if int(up_cfg.get("energy_bonus", 0)) < 0 or int(up_cfg.get("mood_bonus", 0)) < 0 or float(up_cfg.get("tip_bonus_pct", 0.0)) < 0.0:
			upgrade_errors.append("invalid bonus " + upid)
		var up_counter := String(up_cfg.get("counter_event_id", ""))
		if up_counter != "" and not all_dilemmas.has(up_counter):
			upgrade_errors.append("unknown counter event " + upid)
	_assert_eq(upgrade_errors.size(), 0, "Every kos upgrade has a unique id, bilingual label and non-negative effects: %s" % str(upgrade_errors.slice(0, 4)))
	var up_before := Progression.create_player_save()
	up_before["balance_rp"] = 200000
	var up_energy_before := Progression.get_max_energy(up_before)
	var up_mood_before := Progression.get_mood_bonus(up_before)
	var up_tip_before := Progression.get_tip_bonus_multiplier(up_before)
	var up_buy := Progression.buy_kos_upgrade(up_before, "setrika_uap")
	_assert_true(bool(up_buy.get("ok", false)), "New upgrade setrika_uap can be purchased")
	_assert_true(Progression.get_max_energy(up_buy["save"]) > up_energy_before, "New upgrade raises max energy")
	_assert_true(Progression.get_mood_bonus(up_buy["save"]) > up_mood_before, "New upgrade adds mood bonus")
	_assert_true(Progression.get_tip_bonus_multiplier(up_buy["save"]) > up_tip_before, "New upgrade adds tip multiplier")
	var up_rt: Dictionary = SaveStore.deserialize(SaveStore.serialize(up_buy["save"]))
	_assert_true("setrika_uap" in up_rt.get("unlocked_kos_upgrades", []), "SaveStore preserves new upgrade ids")

	# 72. Audio catalog: 126 original synthesized cues across music, ambience, foley and voices
	var music_ids: Array = AudioSynth.get_music_theme_ids()
	var ambience_ids: Array = AudioSynth.get_ambience_ids()
	var foley_ids: Array = AudioSynth.get_foley_cue_ids()
	var voice_ids: Array = AudioSynth.get_voice_ids()
	var legacy_foley_ids: Array = AudioSynth.get_legacy_foley_ids()
	_assert_eq(music_ids.size(), 6, "Audio catalog has 6 music themes")
	_assert_eq(ambience_ids.size(), 8, "Audio catalog has 8 layered ambience loops")
	_assert_eq(foley_ids.size(), 46, "Audio catalog adds 46 new foley/UI cues")
	_assert_eq(legacy_foley_ids.size(), 18, "Audio catalog retains 18 legacy foley/world cues")
	_assert_eq(voice_ids.size(), 48, "Audio catalog provides 48 character reaction barks")
	_assert_true(music_ids.size() + ambience_ids.size() + foley_ids.size() + legacy_foley_ids.size() + voice_ids.size() >= 124, "Audio catalog reaches the 124-cue parity floor")
	var music_errors: Array = []
	for raw_mid in music_ids:
		var mid := String(raw_mid)
		var m_stream := AudioSynth.make_music_theme(mid)
		if m_stream == null or (m_stream as AudioStreamWAV).data.size() < 1000 or (m_stream as AudioStreamWAV).loop_mode != AudioStreamWAV.LOOP_FORWARD or _wav_peak(m_stream) <= 0:
			music_errors.append(mid)
	_assert_eq(music_errors.size(), 0, "All 6 music themes synthesize non-silent seamless-loop PCM: %s" % str(music_errors))
	var ambience_errors: Array = []
	for raw_aid in ambience_ids:
		var aid := String(raw_aid)
		var a_stream := AudioSynth.make_ambience_loop(aid)
		if a_stream == null or (a_stream as AudioStreamWAV).data.size() < AudioSynth.SAMPLE_RATE or (a_stream as AudioStreamWAV).loop_mode != AudioStreamWAV.LOOP_FORWARD or _wav_peak(a_stream) <= 0:
			ambience_errors.append(aid)
	_assert_eq(ambience_errors.size(), 0, "All 8 ambience beds synthesize non-silent seamless-loop PCM: %s" % str(ambience_errors))
	var foley_errors: Array = []
	for raw_fid in foley_ids:
		var fid := String(raw_fid)
		var f_stream := AudioSynth.make_foley(fid)
		if f_stream == null or (f_stream as AudioStreamWAV).data.size() < 200 or _wav_peak(f_stream) <= 0:
			foley_errors.append(fid)
	_assert_eq(foley_errors.size(), 0, "All 46 new foley/UI cues synthesize non-silent PCM: %s" % str(foley_errors.slice(0, 5)))
	var voice_errors: Array = []
	for raw_vid in voice_ids:
		var vid := String(raw_vid)
		var parts := vid.split("|")
		var v_stream := AudioSynth.make_voice_bark(String(parts[0]), String(parts[1]))
		if v_stream == null or (v_stream as AudioStreamWAV).data.size() < 200 or _wav_peak(v_stream) <= 0:
			voice_errors.append(vid)
	_assert_eq(voice_errors.size(), 0, "All 48 character reaction barks synthesize non-silent PCM: %s" % str(voice_errors.slice(0, 5)))

	# 73. Interactive story chapters: choices, one-time rewards and save validation
	var story_chapters2: Array = ArtWishlistStory.get_all_story_chapters()
	_assert_eq(ArtWishlistStory.CHAPTER_CHOICES.size(), 10, "All 10 main story chapters expose a decision")
	var chapter_choice_ids: Array = []
	var chapter_choice_errors: Array = []
	var valid_neighbor_ids: Array = []
	for neighbor in Neighborhood.NEIGHBORS:
		valid_neighbor_ids.append(String(neighbor["id"]))
	for chapter in story_chapters2:
		var chapter_id := String(chapter["id"])
		var chapter_choices: Array = ArtWishlistStory.get_chapter_choices(chapter_id)
		if chapter_choices.size() < 2:
			chapter_choice_errors.append("fewer than 2 choices: " + chapter_id)
		for choice in chapter_choices:
			var choice_id := String(choice.get("id", ""))
			if choice_id.is_empty() or choice_id in chapter_choice_ids:
				chapter_choice_errors.append("missing/duplicate choice id: " + chapter_id)
			chapter_choice_ids.append(choice_id)
			for field in ["label_id", "label_en", "outcome_id", "outcome_en"]:
				if String(choice.get(field, "")).is_empty():
					chapter_choice_errors.append("%s choice missing %s" % [chapter_id, field])
			if int(choice.get("xp", 0)) < 0 or int(choice.get("mood", 0)) < 0:
				chapter_choice_errors.append("negative story reward: " + chapter_id)
			var aff_npc := String(choice.get("affinity_npc", ""))
			if aff_npc != "" and not (aff_npc in valid_neighbor_ids):
				chapter_choice_errors.append("unknown affinity npc: " + chapter_id)
	_assert_eq(chapter_choice_errors.size(), 0, "Every chapter decision has unique IDs, bilingual labels/outcomes and valid rewards: %s" % str(chapter_choice_errors.slice(0, 4)))
	var story_sv2 := Progression.create_player_save()
	story_sv2["mood"] = 50
	var choice_res := ArtWishlistStory.resolve_chapter_choice(story_sv2, "ch_kamar_kos", 0)
	_assert_true(bool(choice_res.get("ok", false)), "Chapter 1 choice resolves cleanly")
	_assert_eq(int(choice_res["save"]["mood"]), 56, "Chapter 1 first choice grants +6 mood")
	_assert_eq(String(choice_res["save"]["chapter_choices"].get("ch_kamar_kos", "")), "ch1_call_home", "Chapter choice ID is stored")
	var choice_dup := ArtWishlistStory.resolve_chapter_choice(choice_res["save"], "ch_kamar_kos", 1)
	_assert_true(not bool(choice_dup.get("ok", true)) and String(choice_dup.get("reason", "")) == "already_chosen", "Completed chapter decision cannot reward twice")
	var choice_invalid := ArtWishlistStory.resolve_chapter_choice(story_sv2, "missing_chapter", 0)
	_assert_true(not bool(choice_invalid.get("ok", true)), "Unknown chapter choice is rejected")
	var choice_rt: Dictionary = SaveStore.deserialize(SaveStore.serialize(choice_res["save"]))
	_assert_eq(String((choice_rt.get("chapter_choices", {}) as Dictionary).get("ch_kamar_kos", "")), "ch1_call_home", "SaveStore preserves chapter choices")
	var dirty_story_choices: Dictionary = SaveStore.sanitize({"chapter_choices": {"ch_kamar_kos": "bogus_choice", "bogus_chapter": "ch1_call_home"}})
	_assert_eq((dirty_story_choices.get("chapter_choices", {}) as Dictionary).size(), 0, "SaveStore drops invalid chapter choices")

	# 74. Every new neighbor arc and street spawn is reachable in the social roster
	var neighbor_ids2: Array = []
	for neighbor2 in Neighborhood.NEIGHBORS:
		neighbor_ids2.append(String(neighbor2["id"]))
	_assert_true(neighbor_ids2.has("ibu_tini"), "Ibu Tini is a named social neighbor with tips and greetings")
	var street_ids: Array = []
	var spawn_roster_errors: Array = []
	for career_tier in CareerTiers.TIERS:
		var tier_cfg: Dictionary = NpcRoster.get_street_config(String(career_tier["id"]))
		for street_npc in tier_cfg.get("street_npcs", []):
			var npc_id := String(street_npc.get("id", ""))
			if not (npc_id in street_ids):
				street_ids.append(npc_id)
			if not (npc_id in neighbor_ids2):
				spawn_roster_errors.append("street spawn missing social entry: " + npc_id)
	_assert_eq(spawn_roster_errors.size(), 0, "Every street-spawned NPC has a named social entry: %s" % str(spawn_roster_errors))
	var unreachable_arcs: Array = []
	for arc_npc in NQ2.get("QUEST_ARCS").keys():
		if not (String(arc_npc) in street_ids):
			unreachable_arcs.append(String(arc_npc))
	_assert_eq(unreachable_arcs.size(), 0, "Every staged neighbor arc is reachable from a street spawn: %s" % str(unreachable_arcs))
	_assert_true(neighbor_ids2.has("adik_bima") and neighbor_ids2.has("ibu_tini"), "Bima and Ibu Tini are both available for daily neighbor interactions")

	# 75. Career milestones: 5 tiers + 5 certifications with real requirements and rewards
	var Certs := load("res://src/core/certifications.gd") as Script
	var cert_data: Array = Certs.get("CERTIFICATIONS") if Certs != null else []
	_assert_eq(cert_data.size(), 5, "Career certification ladder adds 5 milestones")
	_assert_eq(CareerTiers.TIERS.size() + cert_data.size(), 10, "Tiers plus certifications form 10 visible career milestones")
	var cert_errors: Array = []
	var cert_ids: Array = []
	for cert in cert_data:
		var cert_id := String(cert.get("id", ""))
		if cert_id.is_empty() or cert_id in cert_ids:
			cert_errors.append("missing/duplicate id: " + cert_id)
		cert_ids.append(cert_id)
		for field in ["title_id", "title_en", "desc_id", "desc_en"]:
			if String(cert.get(field, "")).is_empty():
				cert_errors.append("%s missing %s" % [cert_id, field])
		var reqs: Array = cert.get("requirements", [])
		if reqs.is_empty():
			cert_errors.append("no requirements: " + cert_id)
		for req in reqs:
			if String(req.get("label_id", "")).is_empty() or String(req.get("label_en", "")).is_empty():
				cert_errors.append("unlocalized requirement: " + cert_id)
		if int(cert.get("reward_rp", 0)) <= 0 or int(cert.get("reward_xp", 0)) <= 0:
			cert_errors.append("missing reward: " + cert_id)
	_assert_eq(cert_errors.size(), 0, "Every certification has unique IDs, bilingual requirements and real rewards: %s" % str(cert_errors.slice(0, 4)))

	var cert_sv := Progression.create_player_save()
	_assert_true(not bool(Certs.call("claim", cert_sv, "cert_housekeeping").get("ok", true)), "Locked certification cannot be claimed")
	cert_sv["skill_xp"] = {"sweeping": 30, "tidiness": 30, "cooking": 30, "laundry": 30}
	cert_sv["perfect_shifts_count"] = 2
	cert_sv["completed_shifts"] = 8
	cert_sv["mood"] = 60
	var cert_energy_before := Progression.get_max_energy(cert_sv)
	var cert_tip_before := Progression.get_tip_bonus_multiplier(cert_sv)
	var cert_balances_before := int(cert_sv["balance_rp"])
	var cert_xp_before := int(cert_sv["xp"])
	var cert_claim: Dictionary = Certs.call("claim", cert_sv, "cert_housekeeping")
	_assert_true(bool(cert_claim.get("ok", false)), "cert_housekeeping can be claimed once requirements are met")
	cert_sv = cert_claim["save"]
	_assert_eq(int(cert_sv["balance_rp"]), cert_balances_before + 50000, "Certification pays its one-time cash reward")
	_assert_eq(int(cert_sv["xp"]), cert_xp_before + 30, "Certification awards its one-time XP")
	_assert_true("cert_housekeeping" in cert_sv.get("claimed_certifications", []), "Certification id is stored")
	_assert_true(not bool(Certs.call("claim", cert_sv, "cert_housekeeping").get("ok", true)), "Certification cannot be claimed twice")
	var cert_sv2: Dictionary = cert_claim["save"]
	cert_sv2["perfect_shifts_count"] = 2
	var cert_kitchen: Dictionary = Certs.call("claim", cert_sv2, "cert_kitchen")
	_assert_true(bool(cert_kitchen.get("ok", true)), "Second certification unlocks independently")
	_assert_true(Progression.get_max_energy(cert_kitchen["save"]) > cert_energy_before, "Certification energy bonus raises max energy")
	_assert_true(Progression.get_tip_bonus_multiplier(cert_kitchen["save"]) > cert_tip_before, "Certification tip bonus raises tip multiplier")
	var cert_rt: Dictionary = SaveStore.deserialize(SaveStore.serialize(cert_kitchen["save"]))
	_assert_true("cert_kitchen" in cert_rt.get("claimed_certifications", []), "SaveStore preserves claimed certifications")
	var dirty_certs: Dictionary = SaveStore.sanitize({"claimed_certifications": ["cert_kitchen", "bogus_cert", "cert_kitchen"]})
	_assert_eq((dirty_certs.get("claimed_certifications", []) as Array).size(), 1, "SaveStore filters invalid and duplicate certifications")
	var cert_status_list: Array = Certs.call("get_all", cert_kitchen["save"])
	var claimed_cert_count := 0
	for cert_status in cert_status_list:
		if bool(cert_status.get("claimed", false)):
			claimed_cert_count += 1
	_assert_eq(claimed_cert_count, 2, "Claimed certifications remain visibly marked in the status list")

	# 76. Employer households: 5 more named employers with portraits, schedules, hooks and selectable contracts
	var all_profiles: Array = MajikanProfiles.PROFILES
	_assert_eq(all_profiles.size(), 10, "Employer roster expands from 5 to 10 named households")
	_assert_eq(Neighborhood.NEIGHBORS.size() + all_profiles.size(), 25, "Named neighbor and employer cast reaches the 25-character parity floor")
	var profile_ids: Array = []
	var profile_errors: Array = []
	var profile_tier_counts := {}
	var ReviewsScript := load("res://src/core/majikan_reviews.gd") as Script
	var review_prefs: Dictionary = ReviewsScript.get("EMPLOYER_PREFERENCES") if ReviewsScript != null else {}
	for profile in all_profiles:
		var prof_id := String(profile.get("id", ""))
		if profile_ids.has(prof_id):
			profile_errors.append("duplicate profile id: " + prof_id)
		profile_ids.append(prof_id)
		var tier_id := String(profile.get("tier_id", ""))
		profile_tier_counts[tier_id] = int(profile_tier_counts.get(tier_id, 0)) + 1
		for field in ["name", "portrait_id", "greeting_id", "greeting_en", "story_hook_id", "story_hook_en", "schedule_id", "schedule_en"]:
			if String(profile.get(field, "")).is_empty():
				profile_errors.append("%s missing %s" % [prof_id, field])
		if not ArtPortraits.CHARACTER_STYLES.has(String(profile.get("portrait_id", ""))):
			profile_errors.append("%s missing portrait style" % prof_id)
		if not review_prefs.has(prof_id):
			profile_errors.append("%s missing review preference" % prof_id)
		if not MajikanProfiles.get_personality(String(profile.get("personality", ""))).has("label_en"):
			profile_errors.append("%s missing personality label" % prof_id)
		var base_npcs: Array = NpcRoster.get_shift_npcs(tier_id)
		var family_npcs: Array = NpcRoster.get_shift_npcs_for_profile(profile)
		if family_npcs.size() != base_npcs.size():
			profile_errors.append("%s shift family size mismatch" % prof_id)
		if int(profile.get("base_pay_rp", 0)) <= 0:
			profile_errors.append("%s has no base pay" % prof_id)
	_assert_eq(profile_errors.size(), 0, "Every employer has a unique portrait, schedule, greeting, story hook and review voice: %s" % str(profile_errors.slice(0, 4)))
	for tier_id in ["kamar_kos", "kampung", "perumahan_36", "perumahan_45", "cluster_elite"]:
		_assert_eq(int(profile_tier_counts.get(tier_id, 0)), 2, "Each career tier offers two named employer households: " + tier_id)
	var helper_new_prof := MajikanProfiles.get_profile("keluarga_santoso_elite")
	var santoso_family := NpcRoster.get_shift_npcs_for_profile(helper_new_prof)
	_assert_eq(String(santoso_family[0].get("label_en", "")), "Ibu Santoso", "New employer household uses profile-specific family labels")
	_assert_true(ArtPortraits.get_portrait("pak_santoso", "neutral") != null, "New employer portrait style renders")
	var select_sv := Progression.create_player_save()
	var select_same_tier := Progression.select_employer_profile(select_sv, "keluarga_endang_kos")
	_assert_true(bool(select_same_tier.get("ok", false)) and String(select_same_tier["save"]["active_profile_id"]) == "keluarga_endang_kos", "Alternative employer is selectable inside the active tier")
	var select_wrong_tier := Progression.select_employer_profile(select_sv, "keluarga_hartono_36")
	_assert_true(not bool(select_wrong_tier.get("ok", true)) and String(select_wrong_tier.get("reason", "")) == "wrong_tier", "Employer selection rejects a different tier")
	var select_rt: Dictionary = SaveStore.deserialize(SaveStore.serialize(select_same_tier["save"]))
	_assert_eq(String(select_rt.get("active_profile_id", "")), "keluarga_endang_kos", "SaveStore preserves new active employer ids")
	_assert_true("active_prof.get(\"portrait_id\"" in mg_src, "Employer call banner uses profile portrait_id instead of name substring fallback")

	# 77. Privacy & Data Center: truthful disclosures, bilingual copy and UI wiring
	var PrivacyCls := preload("res://src/core/privacy_center.gd")
	var privacy_sections: Array = PrivacyCls.SECTIONS
	_assert_eq(privacy_sections.size(), 8, "Privacy & Data Center covers eight disclosure topics")
	var privacy_errors: Array = []
	var privacy_en := ""
	var privacy_id := ""
	for raw_privacy_section in privacy_sections:
		var ps: Dictionary = raw_privacy_section
		for field in ["title_id", "title_en", "body_id", "body_en"]:
			if String(ps.get(field, "")).strip_edges().is_empty():
				privacy_errors.append("missing " + field)
		if String(ps.get("body_en", "")).length() < 60 or String(ps.get("body_id", "")).length() < 60:
			privacy_errors.append("body too short: " + String(ps.get("title_en", "")))
		privacy_en += String(ps.get("title_en", "")) + " " + String(ps.get("body_en", "")) + " "
		privacy_id += String(ps.get("title_id", "")) + " " + String(ps.get("body_id", "")) + " "
	_assert_eq(privacy_errors.size(), 0, "Every privacy section has substantive bilingual copy: %s" % str(privacy_errors))
	var privacy_en_low := privacy_en.to_lower()
	var privacy_id_low := privacy_id.to_lower()
	_assert_true("analytics is off by default" in privacy_en_low and "analitik nonaktif secara bawaan" in privacy_id_low, "Privacy center discloses that analytics is opt-in and off by default")
	_assert_true("does not request access to contacts, location, microphone, camera or gallery" in privacy_en_low and "tidak meminta akses kontak, lokasi, mikrofon, kamera, atau galeri" in privacy_id_low, "Privacy center states which device permissions are not requested")
	_assert_true("processes no real payments and shows no ads" in privacy_en_low and "tidak memproses pembayaran nyata dan tidak menampilkan iklan" in privacy_id_low, "Privacy center does not claim unbuilt ads or purchases")
	_assert_true("delete the online account after password confirmation" in privacy_en_low and "menghapus akun daring dengan konfirmasi kata sandi" in privacy_id_low, "Privacy center points to the real export, consent and deletion controls")
	_assert_true("PrivacyCenter.SECTIONS" in mg_src and "btn_privacy.pressed.connect(_open_privacy_center_modal)" in mg_src, "Privacy center is rendered from the shared bilingual source and reachable from Settings")

	# 78. Character locomotion: grounded walk speed, stride sync and acceleration
	_assert_true(absf(CharacterMotion.natural_walk_speed() - CharacterMotion.WALK_SOURCE_SPEED_MPS * CharacterMotion.MODEL_SCALE) < 0.0001, "Character natural walk speed uses the measured clip speed and model scale")
	var full_walk_rate := CharacterMotion.walk_animation_rate(CharacterMotion.PLAYER_WALK_SPEED_MPS)
	_assert_true(absf(full_walk_rate * CharacterMotion.natural_walk_speed() - CharacterMotion.PLAYER_WALK_SPEED_MPS) < 0.001, "Full-speed walking matches animation ground speed without foot sliding")
	_assert_true(is_equal_approx(CharacterMotion.walk_animation_rate(3.4), CharacterMotion.WALK_ANIM_RATE_MAX), "Extreme over-speed clamps the walk playback instead of runaway sliding")
	var loco_accel := CharacterMotion.step_horizontal_velocity(Vector3.ZERO, Vector3(CharacterMotion.PLAYER_WALK_SPEED_MPS, 0.0, 0.0), 0.05)
	_assert_true(absf(loco_accel.x - 0.6) < 0.001, "Player velocity ramps up under acceleration instead of snapping to full speed")
	var loco_decel := CharacterMotion.step_horizontal_velocity(Vector3(CharacterMotion.PLAYER_WALK_SPEED_MPS, 0.0, 0.0), Vector3.ZERO, 0.05)
	_assert_true(loco_decel.x > 0.0 and loco_decel.x < CharacterMotion.PLAYER_WALK_SPEED_MPS, "Player velocity eases down under deceleration instead of snapping to zero")
	var loco_pc = PlayerCtrlCls.new()
	_assert_true(is_equal_approx(loco_pc.move_speed, CharacterMotion.PLAYER_WALK_SPEED_MPS), "Player default speed is the grounded target speed")
	loco_pc.free()
	var loco_char_scene := load("res://assets/models/char_art.glb") as PackedScene
	var loco_char := loco_char_scene.instantiate()
	var loco_ap := _find_anim_player(loco_char)
	var loco_walk: Animation = loco_ap.get_animation("Walk") if loco_ap != null else null
	_assert_true(loco_walk != null and absf(loco_walk.length - CharacterMotion.WALK_CYCLE_SECONDS) < 0.002, "Exported Walk clip duration matches the locomotion timing constant")
	loco_char.free()
	_assert_true("step_horizontal_velocity" in pc_src and "_update_walk_animation_rate" in pc_src and "speed_scale" in pc_src, "Player controller accelerates and synchronizes Walk animation playback")
	var patrol_src := FileAccess.get_file_as_string("res://src/core/street_patrols.gd")
	_assert_true("CharacterMotion.walk_animation_rate" in patrol_src and "ap.speed_scale" in patrol_src, "Street NPC walk animation speed follows their patrol speed")
	_assert_true("CharacterMotion.MODEL_SCALE" in mg_src and "walk_footstep_interval" in mg_src, "Main scene shares the character scale and animation-derived footstep cadence")
	var gesture_scene := load("res://assets/models/char_art.glb") as PackedScene
	var gesture_char := gesture_scene.instantiate()
	var gesture_ap := _find_anim_player(gesture_char)
	var gesture_added := CharacterGestures.ensure_wave_animation(gesture_ap)
	_assert_true(gesture_added and gesture_ap.has_animation("Wave"), "A dedicated Wave gesture is generated from the character rig")
	_assert_true(gesture_ap != null and absf(gesture_ap.get_animation("Wave").length - CharacterGestures.WAVE_LENGTH) < 0.001, "Wave clip has the intended greeting length")
	var gesture_after_first := gesture_ap.get_animation_list().size()
	var gesture_again := CharacterGestures.ensure_wave_animation(gesture_ap)
	_assert_true(gesture_again and gesture_ap.get_animation_list().size() == gesture_after_first, "Wave generation is idempotent")
	var wave_upper_tracks := 0
	var wave_lower_tracks := 0
	for wave_track in range(gesture_ap.get_animation("Wave").get_track_count()):
		var wave_path := str(gesture_ap.get_animation("Wave").track_get_path(wave_track))
		if wave_path.ends_with(":upperarm_r"):
			wave_upper_tracks += 1
		if wave_path.ends_with(":lowerarm_r"):
			wave_lower_tracks += 1
	_assert_eq(wave_upper_tracks, 1, "Wave drives exactly one right-shoulder track")
	_assert_eq(wave_lower_tracks, 1, "Wave drives exactly one right-forearm track")
	gesture_char.free()
	var wave_pc = PlayerCtrlCls.new()
	wave_pc.load_outfit("starter_kasual", "res://assets/models/char_art.glb", "#4E7D63", "#8F5733")
	_assert_true(wave_pc.play_wave() and String(wave_pc.get("_current_anim")) == "Wave", "Player can trigger the Wave gesture")
	_assert_true(int(wave_pc.get("_gesture_until_msec")) > Time.get_ticks_msec(), "Wave holds the gesture state long enough to finish")
	wave_pc.free()
	_assert_true("player.play_greeting()" in mg_src and "_play_npc_greeting(npc)" in mg_src, "Street and shift conversations trigger greetings from both participants")
	var patrol_gesture_src := FileAccess.get_file_as_string("res://src/core/street_patrols.gd")
	_assert_true("gesture_until_msec" in patrol_gesture_src, "Street patrols pause locomotion animation while a greeting plays")

	# 79. Turn-in-place, lean, face-to-face conversation staging and Talk
	_assert_true(is_zero_approx(CharacterMotion.turn_alignment_speed_scale(-1.0)) and CharacterMotion.turn_alignment_speed_scale(1.0) > 0.99, "Sharp reversals pivot before accelerating and aligned movement reaches full speed")
	_assert_true(CharacterMotion.turn_response_rate(-1.0) > CharacterMotion.turn_response_rate(1.0), "Off-axis movement rotates faster before acceleration resumes")
	_assert_true(CharacterMotion.forward_lean(CharacterMotion.PLAYER_WALK_SPEED_MPS, CharacterMotion.PLAYER_WALK_SPEED_MPS) > 0.0 and is_zero_approx(CharacterMotion.forward_lean(0.0, CharacterMotion.PLAYER_WALK_SPEED_MPS)), "Player leans subtly into forward motion and settles when stopping")
	_assert_true(CharacterMotion.turn_lean(0.1) < 0.0 and absf(CharacterMotion.turn_lean(10.0)) <= CharacterMotion.TURN_LEAN_LIMIT_RADIANS + 0.0001, "Turn lean follows the turn direction and clamps its angle")
	_assert_true("turn_alignment_speed_scale" in pc_src and "_apply_model_lean" in pc_src and "face_point" in pc_src, "Player controller uses pivot, lean and idle facing state")
	var greet_pc = PlayerCtrlCls.new()
	greet_pc.position = Vector3.ZERO
	greet_pc.load_outfit("starter_kasual", "res://assets/models/char_art.glb", "#4E7D63", "#8F5733")
	greet_pc.face_point(Vector3(1.0, 0.0, 0.0))
	_assert_true(bool(greet_pc.get("_idle_face_active")) and absf(float(greet_pc.get("_idle_face_yaw")) - PI * 0.5) < 0.001, "Conversation staging turns the player toward the neighbor")
	_assert_true(greet_pc.play_greeting() and String(greet_pc.get("_current_anim")) == "Wave", "Greeting begins with a wave")
	_assert_true(String(greet_pc.get("_queued_gesture_name")) == "Talk" and int(greet_pc.get("_queued_gesture_at_msec")) == int(greet_pc.get("_gesture_until_msec")), "Wave queues a Talk gesture for the greeting conversation")
	_assert_true(int(greet_pc.get("_gesture_until_msec")) - Time.get_ticks_msec() <= int(round(CharacterGestures.WAVE_LENGTH * 1000.0)) - 80, "Wave overlaps the Talk handoff so there is no blank end-of-clip frame")
	greet_pc.free()
	_assert_true("player.face_point(npc_pos)" in mg_src and "_stage_conversation(npc)" in mg_src, "Street and shift conversations face both participants before greeting")
	var shift_gesture_src := FileAccess.get_file_as_string("res://src/core/household_schedules.gd")
	_assert_true("gesture_until_msec" in shift_gesture_src and "and not gesture_active" in shift_gesture_src, "Shift household schedules do not overwrite Wave/Talk greeting animations")
	var npc_greeting_fn := mg_src.split("func _run_npc_greeting")[1].split("func _stage_conversation")[0]
	_assert_true("GREETING_HANDOFF_SECONDS" in npc_greeting_fn and 'ap.current_animation == ""' in npc_greeting_fn, "Shift and street NPCs hand off Wave to Talk early and return to Idle after a non-looping Talk clip")

	# 80. Blocking UI hierarchy and phone navigation clarity
	var call_banner_fn := mg_src.split("func _refresh_call_banner")[1].split("func ")[0]
	_assert_true("blocking_layer" in call_banner_fn and "_modal_backdrop != null and _modal_backdrop.visible" in call_banner_fn and "_phone_os_wrap != null and _phone_os_wrap.visible" in call_banner_fn and "_dialogue_bar != null and _dialogue_bar.visible" in call_banner_fn, "Call banner is suppressed beneath blocking modal, phone and dialogue layers")
	_assert_true("_phone_os_nav_home" not in mg_src and "nav.alignment = BoxContainer.ALIGNMENT_END" in mg_src and "_phone_os_nav_back.visible = (_phone_os_app != \"home\")" in mg_src, "Phone navigation removes duplicate Back/Home targets and keeps a context-only Back action")
	var skills_page_fn := mg_src.split('elif _phone_os_app == "skills":')[1].split('elif _phone_os_app == "achievements":')[0]
	_assert_true("_phone_skills_tab" in skills_page_fn and "Daily Practice" in skills_page_fn and "practice_section.visible" in skills_page_fn and "_reset_phone_scroll_top" in mg_src, "Skills app separates progress and Daily Practice into visible first-level tabs and resets scroll on switch")

	# 81. Activity boards, skill identity and visible timing targets
	var practice_build_fn := mg_src.split("func _build_practice_overlay")[1].split("func _practice_skill_name")[0]
	_assert_true("_practice_header" in practice_build_fn and "_practice_side" in practice_build_fn and "_practice_badge" in practice_build_fn, "Daily Practice uses an activity-board header, skill badge and skill-path rail")
	_assert_true("minf(1040.0" in mg_src and "_practice_side.visible = canvas_sz.x >= 1000.0 and canvas_sz.y >= 560.0" in mg_src, "Activity board expands across landscape screens and drops the side rail on compact layouts")
	_assert_true("PracticeGauge.new()" in mg_src and "gauge.zone_start = 0.42" in mg_src and "gauge.zone_start = 0.55" in mg_src, "Timing practices render a dedicated gauge with their visible success zone")
	_assert_true("_apply_practice_style" in mg_src and "_practice_skill_style" in mg_src and "_refresh_practice_side" in mg_src, "Daily Practice applies skill-specific styling and live skill progress")
	_assert_true("_practice_dust_board.set_pulse(timer)" in mg_src and "set_pulse" in FileAccess.get_file_as_string("res://src/ui/dust_hunt_board.gd"), "Glowing dust target uses a tactile pulse instead of a static highlight")
	var gauge_test = PracticeGaugeScene.new()
	gauge_test.value = 1.5
	_assert_true(is_equal_approx(gauge_test.value, 1.0), "Practice timing gauge clamps its value to the visible track")
	gauge_test.zone_start = 0.55
	gauge_test.zone_end = 0.85
	gauge_test.show_fill = true
	_assert_true(is_equal_approx(gauge_test.zone_start, 0.55) and is_equal_approx(gauge_test.zone_end, 0.85) and gauge_test.show_fill, "Practice timing gauge exposes its zone and hold-fill configuration")
	gauge_test.free()

	# 82. Flagship brand identity and cinematic title cover
	var title_build_fn := mg_src.split("func _build_title_overlay")[1].split("func _title_camera_pose")[0]
	_assert_true("logo_art_flagship" in title_build_fn and "_title_scrim" in title_build_fn and "_title_brand" in title_build_fn, "Title screen uses a dedicated original wordmark, brand layer and cinematic scrim")
	_assert_true('logo.texture = Portraits.get_ui_icon("logo_art_simulator")' not in title_build_fn, "Legacy plaque logo is no longer the title cover")
	_assert_true("_title_wrap.modulate.a = 0.0" in mg_src and "tween_property(_title_wrap, \"modulate:a\", 1.0" in mg_src, "Title fades in on its first presentation")
	_assert_true("func _update_title_camera" in mg_src and "_update_title_camera(delta)" in mg_src and "if _title_wrap != null and _title_wrap.visible:" in mg_src, "Title owns a cinematic camera that does not drift back to gameplay framing")
	var home_mode_fn := mg_src.split("func _enter_home_mode() -> void:")[1].split("func ")[0]
	var street_mode_fn := mg_src.split("func _enter_street_mode(from_mode: String = \"home\") -> void:")[1].split("func ")[0]
	var shift_mode_fn := mg_src.split("func _start_shift(force_low_energy: bool = false) -> void:")[1].split("func ")[0]
	_assert_true("cam.fov = TITLE_FOV" in mg_src and "const GAMEPLAY_FOV := 68.0" in mg_src and "cam.fov = GAMEPLAY_FOV" in home_mode_fn and "cam.fov = GAMEPLAY_FOV" in street_mode_fn and "cam.fov = GAMEPLAY_FOV" in shift_mode_fn, "Title locks its cinematic FOV while home, street and shift explicitly restore gameplay FOV")
	var title_open_fn := mg_src.split("func _open_title_screen() -> void:")[1].split("func _open_save_slots_modal")[0]
	_assert_true("wave_timer.tween_interval(0.38)" in title_open_fn and "player.play_wave()" in title_open_fn, "Title hero greets the player with a one-time wave during the first reveal")
	_assert_true('_title_hero_light.name = "TitleHeroLight"' in mg_src and "_title_hero_light.visible = _title_wrap != null and _title_wrap.visible" in mg_src, "A dedicated hero light warms the title cover without leaking into gameplay")
	var brand_font = load("res://assets/fonts/Fraunces-Semibold.ttf")
	_assert_true(brand_font is Font, "Bundled Fraunces brand font loads")
	_assert_true(ResourceLoader.exists("res://assets/fonts/Fraunces-Display.ttf") and FileAccess.file_exists("res://assets/fonts/Fraunces-OFL.txt"), "Brand display font and its OFL license are bundled")
	_assert_true('_modal_title.add_theme_font_override("font", _get_brand_font())' in mg_src and '_ob_title.add_theme_font_override("font", _get_brand_font())' in mg_src, "Modal and onboarding headings use the branded display face")
	var wordmark = load("res://assets/ui/logo_art_flagship.png") as Texture2D
	_assert_true(wordmark != null and wordmark.get_width() >= 900 and wordmark.get_height() >= 600, "Flagship wordmark is a high-resolution original asset")

	# 83. Living interior camera and finished studio backdrop
	var hero_camera_fn := mg_src.split("func _home_hero_camera_allowed() -> bool:")[1].split("func ")[0]
	_assert_true("const HOME_HERO_FOV := 56.0" in mg_src and "const HOME_HERO_CAM_OFFSET := Vector3(2.0, 2.1, 2.62)" in mg_src and "const HOME_HERO_IDLE_SECONDS := 2.2" in mg_src, "Home hub has a dedicated idle storybook camera")
	_assert_true("player.velocity.length() <= 0.04" in hero_camera_fn and "_modal_backdrop != null and _modal_backdrop.visible" in hero_camera_fn and "_dialogue_bar != null and _dialogue_bar.visible" in hero_camera_fn and "_phone_os_wrap != null and _phone_os_wrap.visible" in hero_camera_fn, "Idle hero camera yields to movement and every blocking interface")
	_assert_true("cam_offset = cam_offset.lerp(HOME_HERO_CAM_OFFSET, _home_hero_blend)" in mg_src and "cam_fov_target = lerpf(GAMEPLAY_FOV, HOME_HERO_FOV, _home_hero_blend)" in mg_src and "cam.fov = lerpf(cam.fov, cam_fov_target, minf(1.0, delta * 6.0))" in mg_src, "Home camera eases between navigation framing and storybook framing")
	var studio_env := Environment.new()
	var studio_sky_mat := ProceduralSkyMaterial.new()
	var studio_sky := Sky.new()
	studio_sky.sky_material = studio_sky_mat
	studio_env.sky = studio_sky
	ArtAtmosphere.apply_lighting(null, null, studio_env, "siang", "cerah", "home")
	_assert_true(studio_sky_mat.ground_bottom_color.r < 0.2 and studio_sky_mat.ground_bottom_color.g < 0.2 and studio_sky_mat.ground_bottom_color.b < 0.2, "Interior home and shift stages use the warm studio-charcoal backdrop")
	ArtAtmosphere.apply_lighting(null, null, studio_env, "siang", "cerah", "street")
	_assert_true(studio_sky_mat.ground_bottom_color.g > 0.28, "Street keeps its lush outdoor ground instead of the studio backdrop")

	# 84. Signature tactile activity: laundry drag-to-basket board
	var laundry_board = LaundrySortBoardScene.new()
	laundry_board.size = Vector2(720.0, 310.0)
	laundry_board.call("configure", "Kemeja putih", "White shirt", ["Whites", "Colors"])
	var basket_targets := [-1]
	laundry_board.sorted.connect(func(index): basket_targets[0] = index)
	laundry_board.call("_emit_sort", 1)
	_assert_eq(int(basket_targets[0]), 1, "Laundry board emits the answered basket index")
	var left_basket: Rect2 = laundry_board.call("_basket_rect", 0)
	var right_basket: Rect2 = laundry_board.call("_basket_rect", 1)
	_assert_true(left_basket.end.x < right_basket.position.x and left_basket.get_area() > 30000.0, "Laundry baskets are large, distinct drop targets")
	_assert_eq(int(laundry_board.call("_basket_at", left_basket.get_center())), 0, "Laundry board resolves the left basket drop")
	_assert_eq(int(laundry_board.call("_basket_at", right_basket.get_center())), 1, "Laundry board resolves the right basket drop")
	laundry_board.free()
	var laundry_src := FileAccess.get_file_as_string("res://src/ui/laundry_sort_board.gd")
	_assert_true("InputEventMouseMotion" in laundry_src and "InputEventKey" in laundry_src and "_release_pointer" in laundry_src and "sorted.emit(answer_index)" in laundry_src, "Laundry board handles real pointer dragging, tap targets and keyboard sorting")
	_assert_true("LaundrySortBoardScene.new()" in mg_src and '_practice_activity_id == "laundry_sort"' in mg_src, "Laundry Sort renders the tactile board while retaining shared answer logic")

	# 85. Shared type, control and spacing ratios
	_assert_true(UiScale.TYPE_CAPTION == 12 and UiScale.TYPE_BODY == 14 and UiScale.TYPE_LABEL == 16 and UiScale.TYPE_SUBHEAD == 20 and UiScale.TYPE_TITLE == 24 and UiScale.TYPE_DISPLAY == 32, "UI type ramp resolves to the shared 12/14/16/20/24/32 scale")
	_assert_true(UiScale.TYPE_CAPTION < UiScale.TYPE_BODY and UiScale.TYPE_BODY < UiScale.TYPE_LABEL and UiScale.TYPE_LABEL < UiScale.TYPE_SUBHEAD and UiScale.TYPE_SUBHEAD < UiScale.TYPE_TITLE and UiScale.TYPE_TITLE < UiScale.TYPE_DISPLAY, "UI type tiers increase strictly")
	_assert_true(UiScale.BUTTON_SM >= UiScale.TOUCH_MIN and UiScale.BUTTON_MD > UiScale.BUTTON_SM and UiScale.BUTTON_LG > UiScale.BUTTON_MD and UiScale.BUTTON_PRIMARY > UiScale.BUTTON_LG, "Button heights follow a strict touch-safe control scale")
	_assert_true(UiScale.SPACE_0 == 0 and UiScale.SPACE_1 == 4 and UiScale.SPACE_2 == 8 and UiScale.SPACE_3 == 12 and UiScale.SPACE_4 == 16 and UiScale.SPACE_5 == 24 and UiScale.SPACE_6 == 32 and UiScale.SPACE_7 == 48, "UI spacing grid is stable at 0/4/8/12/16/24/32/48")
	_assert_true(UiScale.RADIUS_SM == 10 and UiScale.RADIUS_MD == 14 and UiScale.RADIUS_LG == 18 and UiScale.RADIUS_XL == 24 and UiScale.RADIUS_PILL > UiScale.RADIUS_XL, "UI corners use a shared 10/14/18/24 scale plus a full-pill token")
	var literal_size_re := RegEx.new()
	literal_size_re.compile('add_theme_font_size_override\\("font_size",\\s*[0-9]+\\)')
	_assert_true(literal_size_re.search(mg_src) == null and mg_src.count("UiScale.TYPE_") >= 180, "Every direct UI font-size override uses the shared type tokens")
	_assert_true("UiScale.TYPE_BODY" in laundry_src and "UiScale.TYPE_CAPTION" in laundry_src, "Laundry board typography uses the shared type tokens")
	_assert_true("badge_wrap: bool = false" in mg_src and "badge_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART" in mg_src and "btn, null, true)" in mg_src, "Career badges wrap inside their cards so the bigger type ramp cannot widen the modal")
	_assert_true("UiScale.RADIUS_PILL" in mg_src and "UiScale.SPACE_0" in mg_src and "float(UiScale.TOUCH_MIN)" in mg_src, "Cards, pills and controls use the shared radius, spacing and touch tokens")
	_assert_true("UiScale.RADIUS_LG" in laundry_src and "UiScale.RADIUS_SM" in laundry_src, "Drawn activity cards and baskets use the shared corner tokens")
	_assert_true("UiScale.ICON_SM" in mg_src and "UiScale.ICON_MD" in mg_src and "UiScale.ICON_LG" in mg_src and "UiScale.ICON_XL" in mg_src, "Symbol icons use the shared 16/24/32/64 scale")

	# 86. Signature tactile memory game: sock-card board
	var sock_source := FileAccess.get_file_as_string("res://src/ui/sock_match_board.gd")
	var sock_board = SockMatchBoardScene.new()
	sock_board.size = Vector2(690.0, 292.0)
	var sock_labels := ["Kaus kaki garis", "Kaus kaki polos", "Kaus kaki olahraga", "Kaus kaki wol", "Kaus kaki garis", "Kaus kaki polos", "Kaus kaki olahraga", "Kaus kaki wol"]
	sock_board.call("configure", sock_labels, [0, 1, 2, 3, 0, 1, 2, 3])
	_assert_eq(int(sock_board.call("card_count")), 8, "Sock board configures all eight memory cards")
	var sock_rects: Array = sock_board.call("card_rects")
	var sock_min_side := 9999.0
	var sock_inside := true
	for raw_rect in sock_rects:
		var sock_rect: Rect2 = raw_rect
		sock_min_side = minf(sock_min_side, minf(sock_rect.size.x, sock_rect.size.y))
		sock_inside = sock_inside and sock_rect.position.x >= 0.0 and sock_rect.position.y >= 0.0 and sock_rect.end.x <= sock_board.size.x and sock_rect.end.y <= sock_board.size.y
	_assert_true(sock_rects.size() == 8 and sock_min_side >= 44.0 and sock_inside, "Sock cards are touch-safe and stay fully inside the board")
	var first_sock_center: Vector2 = sock_rects[0].get_center()
	_assert_eq(int(sock_board.call("_card_index_at", first_sock_center)), 0, "Sock board hit-testing resolves the tapped card")
	sock_board.size = Vector2(420.0, 292.0)
	sock_board.call("configure", sock_labels, [0, 1, 2, 3, 0, 1, 2, 3])
	var compact_rects: Array = sock_board.call("card_rects")
	var compact_min_side := 9999.0
	var compact_inside := true
	for raw_rect in compact_rects:
		var compact_rect: Rect2 = raw_rect
		compact_min_side = minf(compact_min_side, minf(compact_rect.size.x, compact_rect.size.y))
		compact_inside = compact_inside and compact_rect.position.x >= 0.0 and compact_rect.position.y >= 0.0 and compact_rect.end.x <= sock_board.size.x and compact_rect.end.y <= sock_board.size.y
	_assert_true(compact_rects.size() == 8 and compact_min_side >= 44.0 and compact_inside, "Sock cards reflow to a touch-safe three-column grid on narrow surfaces")
	sock_board.call("face_up", 1)
	_assert_true(bool(sock_board.call("is_face_up", 1)) and not bool(sock_board.call("is_matched", 1)), "Sock card reveals independently before matching")
	sock_board.call("mark_matched", 1)
	sock_board.call("face_down", 1)
	_assert_true(bool(sock_board.call("is_matched", 1)) and bool(sock_board.call("is_face_up", 1)), "Matched sock cards stay face up")
	_assert_true("card_pressed.emit(index)" in sock_source and "InputEventKey" in sock_source and "InputEventMouseButton" in sock_source, "Sock board supports pointer taps and keyboard activation")
	_assert_true("SockMatchBoardScene.new()" in mg_src and "board.card_pressed.connect(_practice_match_press)" in mg_src, "Sock Match renders the drawn card board while keeping the shared matching logic")
	_assert_true("func _practice_match_mark_matched" in mg_src and "_practice_match_board" in mg_src, "Memory match updates drawn card states without replacing the matching rules")

	# 87. Character life: additive head/neck gaze over the existing animation rigs
	var life_src := FileAccess.get_file_as_string("res://src/scenes/character_life.gd")
	var gaze_scene := load("res://assets/models/char_art.glb") as PackedScene
	var gaze_model := gaze_scene.instantiate() as Node3D
	root.add_child(gaze_model)
	await process_frame
	var gaze_life = CharacterLife.attach_to(gaze_model)
	await process_frame
	await process_frame
	_assert_true(gaze_life != null and bool(gaze_life.call("has_look_rig")), "Character life builds a head/neck look-at rig and eye target")
	var gaze_skeleton := gaze_life.get("_skeleton") as Skeleton3D
	var gaze_head_idx := gaze_skeleton.find_bone("head")
	var gaze_yaw := [0.0]
	var gaze_modifier := gaze_life.get("_head_look") as LookAtModifier3D
	gaze_modifier.modification_processed.connect(func():
		var gaze_fwd: Vector3 = gaze_skeleton.get_bone_global_pose(gaze_head_idx).basis.z.normalized()
		gaze_yaw[0] = rad_to_deg(atan2(gaze_fwd.x, gaze_fwd.z))
	)
	var gaze_eye := gaze_life.call("get_eye_target") as Node3D
	var gaze_target := Marker3D.new()
	root.add_child(gaze_target)
	gaze_target.global_position = gaze_eye.global_position + Vector3(0.45, 0.0, 1.0)
	gaze_life.call("look_at_eye", gaze_target)
	await create_timer(0.7).timeout
	_assert_true(float(gaze_yaw[0]) > 8.0 and float(gaze_yaw[0]) < 40.0, "Character life turns the head toward a nearby eye target")
	_assert_true(bool(gaze_life.call("has_look_target")), "Character life records its current eye target")
	gaze_life.call("clear_look_target")
	await create_timer(0.7).timeout
	_assert_true(absf(float(gaze_yaw[0])) < 8.0, "Character life returns to the animated gaze when the target clears")
	_assert_true("LookAtModifier3D" in life_src and "use_angle_limitation = true" in life_src and "relative = true" in life_src, "Character life uses engine-native limited, additive look-at modifiers")
	_assert_true("CharacterLife.attach_to(_model_root)" in pc_src and "func get_character_life" in pc_src, "Player models attach and expose the character-life layer")
	_assert_true("CharacterLife.attach_to(inst)" in mg_src and "func _update_character_gaze" in mg_src and "_update_character_gaze()" in mg_src, "NPC spawning and the main loop attach and drive character gaze")
	root.remove_child(gaze_model)
	gaze_model.queue_free()
	root.remove_child(gaze_target)
	gaze_target.queue_free()
	await process_frame

	# 88. Conversation camera: framed two-shot for staged NPC greetings
	var cam_game = (load("res://scenes/main_game.tscn") as PackedScene).instantiate()
	cam_game._skip_onboarding = true
	root.add_child(cam_game)
	for _i in range(4):
		await process_frame
	cam_game._finish_onboarding()
	cam_game._dlg_queue.clear()
	cam_game._dlg_on_done = Callable()
	if cam_game._dialogue_bar != null:
		cam_game._dialogue_bar.visible = false
	if cam_game._modal_backdrop != null:
		cam_game._modal_backdrop.visible = false
	if cam_game._title_wrap != null:
		cam_game._title_wrap.visible = false
	if cam_game._onboarding_wrap != null:
		cam_game._onboarding_wrap.visible = false
	if cam_game._tutorial_panel != null:
		cam_game._tutorial_panel.visible = false
	if cam_game._spotlight_wrap != null:
		cam_game._spotlight_wrap.visible = false
	cam_game._save["guide_seen"] = true
	cam_game._refresh_hud()
	await process_frame
	var cam_npc := {"id": "qa_cam_npc", "label_id": "Ibu", "label_en": "Ibu", "model_path": "res://assets/models/char_ibu.glb", "pos": cam_game.player.position + Vector3(0.55, 0.0, 0.65), "rot_y": 0.0, "anim": "Idle"}
	cam_game._spawn_npcs([cam_npc])
	for _i in range(3):
		await process_frame
	cam_game.player.velocity = Vector3.ZERO
	cam_game._stage_conversation(cam_npc)
	await create_timer(0.6).timeout
	var cam_pose: Dictionary = cam_game.call("_conversation_camera_pose")
	var cam_npc_node: Node3D = cam_npc.get("node", null) as Node3D
	_assert_true(bool(cam_game.call("_conversation_camera_allowed")) and float(cam_game.get("_conversation_camera_blend")) > 0.2, "Conversation camera activates and eases into a two-shot for a staged NPC greeting")
	_assert_true(cam_pose.has("position") and cam_pose.has("look") and cam_npc_node != null, "Conversation camera resolves a two-shot pose around the pair")
	if cam_pose.has("position") and cam_npc_node != null:
		var cam_mid: Vector3 = (cam_game.player.position + cam_npc_node.position) * 0.5
		var cam_horizontal: Vector3 = cam_pose["position"] - cam_mid
		cam_horizontal.y = 0.0
		_assert_true(cam_horizontal.length() > 2.0 and cam_horizontal.length() < 3.0, "Conversation camera stays close to the participants")
		_assert_true(absf(float((cam_pose["look"] as Vector3).y - (cam_mid.y + 1.10))) < 0.05, "Conversation camera looks at the pair's upper-body midpoint")
	if cam_game._tutorial_panel != null:
		cam_game._tutorial_panel.visible = true
		_assert_true(not bool(cam_game.call("_conversation_camera_allowed")), "Conversation camera yields to tutorial overlays")
		cam_game._tutorial_panel.visible = false
	if cam_game._spotlight_wrap != null:
		cam_game._spotlight_wrap.visible = true
		_assert_true(not bool(cam_game.call("_conversation_camera_allowed")), "Conversation camera yields to spotlight tutorials")
		cam_game._spotlight_wrap.visible = false
	cam_game._save["reduce_motion"] = true
	_assert_true(not bool(cam_game.call("_conversation_camera_allowed")), "Conversation camera yields to Reduce Motion")
	cam_game._save["reduce_motion"] = false
	cam_game.player.velocity = Vector3(1.0, 0.0, 0.0)
	_assert_true(not bool(cam_game.call("_conversation_camera_allowed")), "Conversation camera yields when the player moves")
	cam_game.player.velocity = Vector3.ZERO
	cam_game.set("_conversation_camera_until_msec", 0)
	cam_game.set("_conversation_camera_blend", 0.0)
	var hero_baseline := bool(cam_game.call("_home_hero_camera_allowed"))
	cam_game._save["reduce_motion"] = true
	var hero_reduced := bool(cam_game.call("_home_hero_camera_allowed"))
	_assert_true(hero_baseline and not hero_reduced, "Idle storybook camera yields to Reduce Motion")
	cam_game._save["reduce_motion"] = false
	_assert_true(not bool(cam_game.call("_conversation_camera_allowed")), "Conversation camera expires with the greeting window")
	var cam_stage_src := mg_src.split("func _stage_conversation")[1].split("func ")[0]
	_assert_true("_conversation_camera_until_msec" in cam_stage_src and "func _conversation_camera_allowed" in mg_src and "func _conversation_camera_pose" in mg_src, "Staged conversations own the camera window and resolve their own pose")
	_assert_true("conversation_cover" in mg_src and "cam_fov_target = lerpf(cam_fov_target, _conversation_cam_fov, _conversation_camera_blend)" in mg_src, "Conversation camera composes with camera FOV and suppresses world prompts")
	cam_game._save["locale"] = "id"
	cam_game._refresh_hud()
	cam_game._open_practice_activity("dust_target", false)
	await process_frame
	_assert_eq(cam_game._practice_kicker.text, "LATIHAN HARIAN", "Practice header starts in the active locale")
	cam_game._save["locale"] = "en"
	cam_game._refresh_hud()
	_assert_eq(cam_game._practice_kicker.text, "DAILY PRACTICE", "Practice header re-localizes live without a restart")
	_assert_eq(cam_game._practice_side_kicker.text, "SKILL PATH", "Practice side rail re-localizes live without a restart")
	cam_game._close_practice_activity()
	await process_frame
	var portal_label: Label3D = null
	for portal_node_value in cam_game._portal_nodes:
		if not is_instance_valid(portal_node_value):
			continue
		var portal_node := portal_node_value as Node
		if portal_node.has_meta("label_id") and portal_node.has_meta("label_en"):
			portal_label = portal_node.find_child("_Label3D", false, false) as Label3D
			if portal_label != null:
				break
	if portal_label != null:
		cam_game._save["locale"] = "id"
		cam_game._refresh_hud()
		var portal_id_text := portal_label.text
		cam_game._save["locale"] = "en"
		cam_game._refresh_hud()
		_assert_true(portal_label.text != portal_id_text and portal_label.text != "", "World portal labels re-localize live")
	cam_game._save["locale"] = "id"
	cam_game._refresh_hud()
	var mode_pad := InputEventJoypadButton.new()
	mode_pad.device = 0
	mode_pad.button_index = JOY_BUTTON_B
	mode_pad.pressed = true
	cam_game.call("_input", mode_pad)
	_assert_eq(String(cam_game.get("_input_mode")), "gamepad", "Gamepad input switches prompt mode")
	cam_game.call("_refresh_dialogue_hint")
	_assert_eq(cam_game._dlg_next.text, "A: LANJUT ▸", "Dialogue hint uses gamepad A wording")
	var mode_key := InputEventKey.new()
	mode_key.keycode = KEY_W
	mode_key.pressed = true
	cam_game.call("_input", mode_key)
	_assert_eq(String(cam_game.get("_input_mode")), "keyboard", "Keyboard input switches prompt mode back")
	cam_game._save["locale"] = "en"
	cam_game.call("_refresh_dialogue_hint")
	_assert_eq(cam_game._dlg_next.text, "SPACE / CLICK TO CONTINUE ▸", "Keyboard dialogue hint offers Space and click")
	var mode_touch := InputEventScreenTouch.new()
	mode_touch.index = 0
	mode_touch.pressed = true
	cam_game.call("_input", mode_touch)
	_assert_eq(String(cam_game.get("_input_mode")), "touch", "Touch input switches prompt mode")
	cam_game.call("_refresh_dialogue_hint")
	_assert_eq(cam_game._dlg_next.text, "TAP TO CONTINUE ▸", "Touch dialogue hint uses tap wording")
	cam_game._save["locale"] = "id"
	root.remove_child(cam_game)
	cam_game.queue_free()
	await process_frame

	# 89. Signature tactile activity: fridge-shelf vs bin board
	var fridge_board = FridgeSortBoardScene.new()
	fridge_board.size = Vector2(720.0, 310.0)
	fridge_board.call("configure", "Ayam mentah dingin", "Chilled raw chicken", ["Keep", "Discard"])
	var fridge_answers := [-1]
	fridge_board.sorted.connect(func(index): fridge_answers[0] = index)
	fridge_board.call("_emit_sort", 1)
	_assert_eq(int(fridge_answers[0]), 1, "Fridge board emits the answered zone index")
	var keep_zone: Rect2 = fridge_board.call("_zone_rect", 0)
	var bin_zone: Rect2 = fridge_board.call("_zone_rect", 1)
	# Drag the food card from its home position and drop it over the bin.
	var fridge_home: Rect2 = fridge_board.call("_item_home_rect")
	fridge_answers[0] = -1
	fridge_board.call("_start_pointer", fridge_home.get_center())
	fridge_board.call("_move_pointer", bin_zone.get_center())
	fridge_board.call("_release_pointer", bin_zone.get_center())
	_assert_eq(int(fridge_answers[0]), 1, "Fridge board drag-and-drop emits the bin when the card is dropped there")
	fridge_answers[0] = -1
	fridge_board.call("_start_pointer", keep_zone.get_center())
	_assert_eq(int(fridge_answers[0]), 0, "Fridge board tap on the shelf zone sorts without dragging")
	_assert_true(keep_zone.end.x < bin_zone.position.x and keep_zone.get_area() > 20000.0 and bin_zone.get_area() > 20000.0, "Fridge Keep and Discard zones are large, distinct drop targets")
	_assert_eq(int(fridge_board.call("_zone_at", keep_zone.get_center())), 0, "Fridge board resolves the shelf drop")
	_assert_eq(int(fridge_board.call("_zone_at", bin_zone.get_center())), 1, "Fridge board resolves the bin drop")
	var fridge_kinds := {}
	for raw_food in ["Ayam mentah dingin", "Sayur layu berlendir", "Sisa nasi 4 hari", "Telur retak", "Wortel keras"]:
		fridge_board.call("configure", raw_food, raw_food, ["Keep", "Discard"])
		fridge_kinds[String(fridge_board.call("_food_kind"))] = true
	_assert_eq(fridge_kinds.size(), 5, "Each fridge item gets its own drawn food illustration")
	fridge_board.size = Vector2(420.0, 310.0)
	fridge_board.call("configure", "Wortel keras", "Firm carrot", ["Keep", "Discard"])
	var compact_keep: Rect2 = fridge_board.call("_zone_rect", 0)
	var compact_bin: Rect2 = fridge_board.call("_zone_rect", 1)
	_assert_true(minf(compact_keep.size.x, compact_keep.size.y) >= 44.0 and minf(compact_bin.size.x, compact_bin.size.y) >= 44.0 and compact_keep.end.x <= 420.0 and compact_bin.end.x <= 420.0 and compact_bin.end.y <= 310.0, "Fridge zones stay touch-safe and inside the board on narrow surfaces")
	var fridge_src := FileAccess.get_file_as_string("res://src/ui/fridge_sort_board.gd")
	_assert_true("InputEventMouseMotion" in fridge_src and "InputEventKey" in fridge_src and "_release_pointer" in fridge_src and "sorted.emit(answer_index)" in fridge_src, "Fridge board handles real pointer dragging, tap targets and keyboard sorting")
	_assert_true("UiScale.TYPE_BODY" in fridge_src and "UiScale.TYPE_CAPTION" in fridge_src and "UiScale.RADIUS_LG" in fridge_src and "UiScale.RADIUS_SM" in fridge_src, "Fridge board typography and corners use the shared scale tokens")
	_assert_true("FridgeSortBoardScene.new()" in mg_src and '_practice_activity_id == "fridge_sort"' in mg_src and "fridge_board.sorted.connect(_practice_choice_press)" in mg_src, "Fridge Sort renders the tactile board while retaining shared answer logic")
	fridge_board.free()

	# 90. Signature tactile activity: drawn dust-hunt room
	var dust_board = DustHuntBoardScene.new()
	root.add_child(dust_board)
	dust_board.size = Vector2(720.0, 320.0)
	var dust_labels := ["Under the table", "Corner cupboard", "Behind the door", "Shelf edge", "Under the chair", "Between rug folds"]
	dust_board.call("configure", dust_labels, 3)
	var dust_hits := [-1]
	dust_board.target_pressed.connect(func(index): dust_hits[0] = index)
	dust_board.call("_emit_target", 2)
	_assert_eq(int(dust_hits[0]), 2, "Dust Hunt board emits the tapped hiding spot")
	_assert_eq(int(dust_board.call("_spot_at", dust_board.call("_spot_center", 0))), 0, "Dust Hunt board hit-tests the under-table dust")
	_assert_eq(int(dust_board.call("_spot_at", dust_board.call("_spot_center", 5))), 5, "Dust Hunt board hit-tests the rug-fold dust")
	var dust_inside := true
	var dust_min_side := 9999.0
	var dust_centers: Array = []
	for spot_i in range(6):
		var spot_rect: Rect2 = dust_board.call("_spot_rect", spot_i)
		dust_inside = dust_inside and spot_rect.position.x >= 0.0 and spot_rect.position.y >= 0.0 and spot_rect.end.x <= dust_board.size.x and spot_rect.end.y <= dust_board.size.y
		dust_min_side = minf(dust_min_side, minf(spot_rect.size.x, spot_rect.size.y))
		dust_centers.append(dust_board.call("_spot_center", spot_i))
	_assert_true(dust_min_side >= 44.0 and dust_inside, "Dust Hunt hiding spots are touch-safe and inside the room")
	var dust_distinct := true
	for a_i in range(dust_centers.size()):
		for b_i in range(a_i + 1, dust_centers.size()):
			var a_pos: Vector2 = dust_centers[a_i]
			var b_pos: Vector2 = dust_centers[b_i]
			if a_pos.distance_to(b_pos) < 48.0:
				dust_distinct = false
	_assert_true(dust_distinct, "Dust Hunt spots stay visually and interactively distinct")
	dust_board.call("set_state", 3, 1, 3, [0])
	_assert_true(bool(dust_board.call("is_found", 0)) and not bool(dust_board.call("is_found", 3)), "Dust Hunt tracks cleaned spots without marking the current target")
	dust_board.size = Vector2(300.0, 320.0)
	var compact_dust_inside := true
	var compact_dust_min := 9999.0
	for spot_i in range(6):
		var c_rect: Rect2 = dust_board.call("_spot_rect", spot_i)
		compact_dust_inside = compact_dust_inside and c_rect.position.x >= 0.0 and c_rect.position.y >= 0.0 and c_rect.end.x <= 300.0 and c_rect.end.y <= 320.0
		compact_dust_min = minf(compact_dust_min, minf(c_rect.size.x, c_rect.size.y))
	_assert_true(compact_dust_inside and compact_dust_min >= 44.0, "Dust Hunt room keeps touch-safe, contained spots on a narrow surface")
	var dust_right := InputEventKey.new()
	dust_right.keycode = KEY_RIGHT
	dust_right.pressed = true
	dust_board.call("_gui_input", dust_right)
	_assert_eq(int(dust_board.get("_cursor")), 1, "Dust Hunt arrow key moves the keyboard cursor")
	var dust_enter := InputEventKey.new()
	dust_enter.keycode = KEY_ENTER
	dust_enter.pressed = true
	dust_hits[0] = -1
	dust_board.call("_gui_input", dust_enter)
	_assert_eq(int(dust_hits[0]), 1, "Dust Hunt Enter activates the focused hiding spot")
	var dust_four := InputEventKey.new()
	dust_four.keycode = KEY_4
	dust_four.pressed = true
	dust_hits[0] = -1
	dust_board.call("_gui_input", dust_four)
	_assert_eq(int(dust_hits[0]), 3, "Dust Hunt number keys jump straight to a hiding spot")
	var dust_src := FileAccess.get_file_as_string("res://src/ui/dust_hunt_board.gd")
	_assert_true("InputEventMouseButton" in dust_src and "InputEventKey" in dust_src and "target_pressed.emit(index)" in dust_src and "SPOT_KEYS" in dust_src, "Dust Hunt supports pointer taps, keyboard digits, arrow navigation and Enter")
	_assert_true("UiScale.TYPE_CAPTION" in dust_src and "UiScale.RADIUS_LG" in dust_src and "UiScale.RADIUS_PILL" in dust_src, "Dust Hunt board typography and corners use the shared tokens")
	_assert_true("DustHuntBoardScene.new()" in mg_src and "dust_board.target_pressed.connect(_practice_target_press)" in mg_src and "_practice_dust_board.set_state" in mg_src, "Dust Hunt renders the drawn room board while keeping the shared target logic")
	_assert_true("func _practice_next_target_index" in mg_src and "found.append(index)" in mg_src, "Dust Hunt retires cleaned spots and never re-targets them")
	root.remove_child(dust_board)
	dust_board.queue_free()
	await process_frame

	# 91. Adaptive music: synchronized vertical stems, crossfades and context mixing
	var layer_ids: Array = AudioSynth.get_music_layer_ids()
	_assert_eq(layer_ids.size(), 2, "Music exposes motion and sparkle layers per theme")
	var layer_errors: Array = []
	var layer_length_mismatch: Array = []
	for raw_mid2 in music_ids:
		var theme2 := String(raw_mid2)
		var base2: AudioStreamWAV = AudioSynth.make_music_theme(theme2)
		var layer_map2: Dictionary = AudioSynth.make_music_layers(theme2)
		if layer_map2.size() != layer_ids.size():
			layer_errors.append("layer count " + theme2)
			continue
		for raw_lid in layer_ids:
			var lid2 := String(raw_lid)
			var lstream_value: Variant = layer_map2.get(lid2, null)
			var lstream := lstream_value as AudioStreamWAV
			if lstream == null or lstream.data.size() < 200 or lstream.loop_mode != AudioStreamWAV.LOOP_FORWARD or _wav_peak(lstream) <= 0:
				layer_errors.append(theme2 + ":" + lid2)
				continue
			if base2 != null and lstream.data.size() != base2.data.size():
				layer_length_mismatch.append(theme2 + ":" + lid2)
	_assert_eq(layer_errors.size(), 0, "All 6 themes synthesize non-silent motion and sparkle stems: %s" % str(layer_errors))
	_assert_eq(layer_length_mismatch.size(), 0, "Every music stem matches its base theme's sample length for synchronized looping")
	var music_director = AdaptiveMusic.new()
	root.add_child(music_director)
	await process_frame
	music_director.set_process(false)
	_assert_eq((music_director.get_base_streams() as Dictionary).size(), 6, "Adaptive music director builds all six base themes")
	var sync_errors: Array = []
	var sync_map: Dictionary = music_director.get_sync_streams()
	for raw_mid3 in music_ids:
		var theme3 := String(raw_mid3)
		var sync_value: Variant = sync_map.get(theme3, null)
		if not (sync_value is AudioStreamSynchronized):
			sync_errors.append(theme3)
			continue
		var sync_stream := sync_value as AudioStreamSynchronized
		if sync_stream.stream_count != 3 or sync_stream.get_sync_stream(0) == null:
			sync_errors.append(theme3)
			continue
		for layer_i in range(layer_ids.size()):
			if sync_stream.get_sync_stream(1 + layer_i) == null:
				sync_errors.append(theme3 + ":" + String(layer_ids[layer_i]))
	_assert_eq(sync_errors.size(), 0, "Each theme is wired as base + motion + sparkle synchronized layers")
	music_director.set_enabled(true)
	music_director.set_theme("cozy")
	_assert_eq(String(music_director.get_current_theme()), "cozy", "Music starts immediately from silence")
	music_director.set_theme("work")
	_assert_true(bool(music_director.is_fading()), "Theme change begins a crossfade")
	music_director.call("_process", 0.8)
	_assert_true(bool(music_director.is_fading()) and String(music_director.get_current_theme()) == "cozy", "Crossfade keeps the old theme active mid-fade")
	music_director.call("_process", 1.2)
	_assert_true(not bool(music_director.is_fading()) and String(music_director.get_current_theme()) == "work", "Crossfade handoff completes to the new theme")
	music_director.set_mix(0.0, 0.0)
	music_director.call("_process", 4.0)
	var mix_zero: Dictionary = music_director.get_mix_current()
	_assert_true(float(mix_zero.get("motion", 0.0)) < -50.0 and float(mix_zero.get("sparkle", 0.0)) < -50.0, "Zero energy and sparkle fade the adaptive stems out")
	music_director.set_mix(1.0, 1.0)
	music_director.call("_process", 4.0)
	var mix_full: Dictionary = music_director.get_mix_current()
	_assert_true(absf(float(mix_full.get("motion", -80.0))) < 0.5 and absf(float(mix_full.get("sparkle", -80.0))) < 0.5, "Full energy and sparkle bring the stems to full level")
	music_director.set_mix(0.5, 0.5)
	var mix_half: Dictionary = music_director.get_mix_target()
	_assert_true(float(mix_half.get("motion", 0.0)) < 0.0 and float(mix_half.get("motion", 0.0)) > -6.0 and float(mix_half.get("sparkle", 0.0)) < 0.0, "Mid energy maps to a softer stem mix")
	music_director.set_enabled(false)
	_assert_eq(String(music_director.get_current_theme()), "", "Disabling music stops and clears the active theme")
	root.remove_child(music_director)
	music_director.queue_free()
	await process_frame
	var adaptive_src := FileAccess.get_file_as_string("res://src/core/adaptive_music.gd")
	_assert_true("AudioStreamSynchronized" in adaptive_src and "set_sync_stream_volume" in adaptive_src and "CROSSFADE_SECONDS" in adaptive_src, "Adaptive music director crossfades and mixes synchronized stems")
	_assert_true("AdaptiveMusic.new()" in mg_src and "func _update_adaptive_music" in mg_src and "_music.set_theme(_pick_music_theme_id())" in mg_src and "_music.set_mix(energy, sparkle)" in mg_src, "Main game drives adaptive theme and stem mixing from gameplay context")

	# 92. Accessibility and localization: Reduce Motion + live text refresh
	var rm_save: Dictionary = SaveStore.sanitize({"reduce_motion": true})
	_assert_true(bool(rm_save.get("reduce_motion", false)), "SaveStore preserves reduce_motion")
	var rm_default: Dictionary = SaveStore.sanitize({})
	_assert_true(not bool(rm_default.get("reduce_motion", true)), "SaveStore defaults reduce_motion off")
	var rm_new_save: Dictionary = Progression.create_player_save()
	_assert_true(rm_new_save.has("reduce_motion") and not bool(rm_new_save["reduce_motion"]), "New saves include reduce_motion off")
	_assert_true("Reduce Camera Motion: On" in mg_src and "reduce_motion" in mg_src and "func _reduce_motion_enabled" in mg_src, "Settings exposes the Reduce Motion toggle")
	_assert_true("if _reduce_motion_enabled():" in mg_src and "if not _reduce_motion_enabled():" in mg_src, "Reduce Motion gates camera punch, conversation and title sway")
	_assert_true("func _refresh_practice_header_texts" in mg_src and "_practice_kicker" in mg_src and "_practice_side_kicker" in mg_src, "Practice kickers are stored and re-localized live")
	_assert_true("func _refresh_world_label_texts" in mg_src and "_refresh_world_label_texts()" in mg_src and "holder.set_meta(\"label_id\"" in mg_src, "Portal and NPC world labels re-localize live")

	# 93. Signature tactile activity: drawn shirt-folding sequence
	var fold_board = FoldSequenceBoardScene.new()
	root.add_child(fold_board)
	fold_board.size = Vector2(720.0, 324.0)
	var fold_labels := ["Button the shirt", "Fold left sleeve", "Fold right sleeve", "Fold left side", "Fold in half"]
	fold_board.call("configure", fold_labels)
	_assert_eq(int(fold_board.call("step_count")), 5, "Fold Sequence board configures all five folding steps")
	var fold_picks := [""]
	fold_board.step_pressed.connect(func(label): fold_picks[0] = String(label))
	fold_board.call("_emit_step", 1)
	_assert_eq(String(fold_picks[0]), "Fold left sleeve", "Fold Sequence board emits the chosen step label")
	var fold_rects: Array = fold_board.call("card_rects")
	var fold_inside := true
	var fold_min_side := 9999.0
	for raw_fold_rect in fold_rects:
		var fold_rect: Rect2 = raw_fold_rect
		fold_inside = fold_inside and fold_rect.position.x >= 0.0 and fold_rect.position.y >= 0.0 and fold_rect.end.x <= fold_board.size.x and fold_rect.end.y <= fold_board.size.y
		fold_min_side = minf(fold_min_side, minf(fold_rect.size.x, fold_rect.size.y))
	_assert_true(fold_rects.size() == 5 and fold_min_side >= 44.0 and fold_inside, "Fold step cards are touch-safe and inside the board")
	var fold_third_center: Vector2 = (fold_rects[2] as Rect2).get_center()
	_assert_eq(int(fold_board.call("_card_index_at", fold_third_center)), 2, "Fold board hit-testing resolves the tapped step card")
	fold_board.call("set_progress", 3, ["Button the shirt", "Fold left sleeve", "Fold right sleeve"])
	_assert_true(int(fold_board.call("get_progress")) == 3 and bool(fold_board.call("is_step_done", 0)) and not bool(fold_board.call("is_step_done", 3)), "Fold board tracks the folded stage and checked cards")
	var fold_right := InputEventKey.new()
	fold_right.keycode = KEY_RIGHT
	fold_right.pressed = true
	fold_board.call("_gui_input", fold_right)
	_assert_eq(int(fold_board.get("_cursor")), 1, "Fold board arrow key moves the keyboard cursor")
	var fold_enter := InputEventKey.new()
	fold_enter.keycode = KEY_ENTER
	fold_enter.pressed = true
	fold_picks[0] = ""
	fold_board.call("_gui_input", fold_enter)
	_assert_eq(String(fold_picks[0]), "Fold left sleeve", "Fold board Enter activates the focused step")
	var fold_four := InputEventKey.new()
	fold_four.keycode = KEY_4
	fold_four.pressed = true
	fold_picks[0] = ""
	fold_board.call("_gui_input", fold_four)
	_assert_eq(String(fold_picks[0]), "Fold left side", "Fold board number keys jump to a step")
	fold_board.size = Vector2(300.0, 324.0)
	var compact_fold_rects: Array = fold_board.call("card_rects")
	var compact_fold_inside := true
	var compact_fold_min := 9999.0
	for raw_compact_rect in compact_fold_rects:
		var compact_rect: Rect2 = raw_compact_rect
		compact_fold_inside = compact_fold_inside and compact_rect.position.x >= 0.0 and compact_rect.position.y >= 0.0 and compact_rect.end.x <= 300.0 and compact_rect.end.y <= 324.0
		compact_fold_min = minf(compact_fold_min, minf(compact_rect.size.x, compact_rect.size.y))
	_assert_true(compact_fold_rects.size() == 5 and compact_fold_min >= 44.0 and compact_fold_inside, "Fold cards reflow to a touch-safe grid on narrow surfaces")
	var fold_src := FileAccess.get_file_as_string("res://src/ui/fold_sequence_board.gd")
	_assert_true("step_pressed.emit(String(steps[index]))" in fold_src and "InputEventKey" in fold_src and "InputEventMouseButton" in fold_src and "_card_index_at" in fold_src, "Fold board supports pointer taps, hover, arrow navigation, number keys and Enter")
	_assert_true("UiScale.TYPE_BODY" in fold_src and "UiScale.TYPE_CAPTION" in fold_src and "UiScale.RADIUS_LG" in fold_src and "UiScale.RADIUS_MD" in fold_src, "Fold board typography and corners use the shared tokens")
	_assert_true("FoldSequenceBoardScene.new()" in mg_src and "fold_board.step_pressed.connect(_practice_fold_step_pressed)" in mg_src and "func _practice_fold_step_pressed" in mg_src and "_practice_fold_board.set_progress" in mg_src, "Fold Sequence renders the drawn board while retaining shared progression and completion rules")
	root.remove_child(fold_board)
	fold_board.queue_free()
	await process_frame

	# 94. Signature tactile activity: drawn stain-treatment choice board
	var stain_ha = load("res://src/core/home_activities.gd")
	var stain_def: Dictionary = (stain_ha.get("ACTIVITIES") as Dictionary).get("stain_pick", {})
	var stain_rounds: Array = stain_def.get("rounds", [])
	var stain_kinds: Array = []
	for raw_stain_round in stain_rounds:
		stain_kinds.append(String((raw_stain_round as Dictionary).get("stain", "")))
	_assert_true(stain_kinds.size() == 3 and String(stain_kinds[0]) == "oil" and String(stain_kinds[1]) == "blood" and String(stain_kinds[2]) == "ink", "Stain Pick rounds declare oil, blood and ink stains")
	var stain_board = StainPickBoardScene.new()
	root.add_child(stain_board)
	stain_board.size = Vector2(720.0, 316.0)
	var stain_options := ["Hot water only", "Dish soap & warm water", "Chlorine bleach directly"]
	stain_board.call("configure", stain_options, "oil")
	_assert_eq(int(stain_board.call("option_count")), 3, "Stain board configures all three treatment options")
	var stain_picks := [-1]
	stain_board.chosen.connect(func(index): stain_picks[0] = int(index))
	stain_board.call("_emit_choice", 1)
	_assert_eq(int(stain_picks[0]), 1, "Stain board emits the chosen treatment")
	var stain_rects: Array = stain_board.call("option_rects")
	var stain_inside := true
	var stain_min_side := 9999.0
	for raw_stain_rect in stain_rects:
		var stain_rect: Rect2 = raw_stain_rect
		stain_inside = stain_inside and stain_rect.position.x >= 0.0 and stain_rect.position.y >= 0.0 and stain_rect.end.x <= stain_board.size.x and stain_rect.end.y <= stain_board.size.y
		stain_min_side = minf(stain_min_side, minf(stain_rect.size.x, stain_rect.size.y))
	_assert_true(stain_rects.size() == 3 and stain_min_side >= 44.0 and stain_inside, "Stain treatment cards are touch-safe and inside the board")
	var stain_third_center: Vector2 = (stain_rects[2] as Rect2).get_center()
	_assert_eq(int(stain_board.call("_option_index_at", stain_third_center)), 2, "Stain board hit-testing resolves the tapped treatment")
	var stain_right := InputEventKey.new()
	stain_right.keycode = KEY_RIGHT
	stain_right.pressed = true
	stain_board.call("_gui_input", stain_right)
	_assert_eq(int(stain_board.get("_cursor")), 1, "Stain board arrow key moves the keyboard cursor")
	var stain_enter := InputEventKey.new()
	stain_enter.keycode = KEY_ENTER
	stain_enter.pressed = true
	stain_picks[0] = -1
	stain_board.call("_gui_input", stain_enter)
	_assert_eq(int(stain_picks[0]), 1, "Stain board Enter selects the focused treatment")
	var stain_three := InputEventKey.new()
	stain_three.keycode = KEY_3
	stain_three.pressed = true
	stain_picks[0] = -1
	stain_board.call("_gui_input", stain_three)
	_assert_eq(int(stain_picks[0]), 2, "Stain board number keys select a treatment directly")
	stain_board.size = Vector2(300.0, 316.0)
	var compact_stain_rects: Array = stain_board.call("option_rects")
	var compact_stain_inside := true
	var compact_stain_min := 9999.0
	for raw_compact_stain in compact_stain_rects:
		var compact_stain_rect: Rect2 = raw_compact_stain
		compact_stain_inside = compact_stain_inside and compact_stain_rect.position.x >= 0.0 and compact_stain_rect.position.y >= 0.0 and compact_stain_rect.end.x <= 300.0 and compact_stain_rect.end.y <= 316.0
		compact_stain_min = minf(compact_stain_min, minf(compact_stain_rect.size.x, compact_stain_rect.size.y))
	_assert_true(compact_stain_rects.size() == 3 and compact_stain_min >= 44.0 and compact_stain_inside, "Stain cards stack into touch-safe rows on narrow surfaces")
	var stain_src := FileAccess.get_file_as_string("res://src/ui/stain_pick_board.gd")
	_assert_true("chosen.emit(index)" in stain_src and "InputEventKey" in stain_src and "InputEventMouseButton" in stain_src and "_option_index_at" in stain_src, "Stain board supports pointer taps, hover, arrow navigation, number keys and Enter")
	_assert_true("UiScale.TYPE_BODY" in stain_src and "UiScale.TYPE_CAPTION" in stain_src and "UiScale.RADIUS_LG" in stain_src and "UiScale.RADIUS_MD" in stain_src, "Stain board typography and corners use the shared tokens")
	_assert_true("StainPickBoardScene.new()" in mg_src and '_practice_activity_id == "stain_pick"' in mg_src and "stain_board.chosen.connect(_practice_choice_press)" in mg_src, "Stain Pick renders the drawn board while retaining shared answer logic")
	root.remove_child(stain_board)
	stain_board.queue_free()
	await process_frame

	# 94b. Drawn spice-bowl choice board replaces the last cooking text buttons
	var spice_ha = load("res://src/core/home_activities.gd")
	var spice_def: Dictionary = (spice_ha.get("ACTIVITIES") as Dictionary).get("spice_pick", {})
	var spice_rounds: Array = spice_def.get("rounds", [])
	_assert_true(spice_rounds.size() == 3, "Spice Pick keeps its three aroma rounds")
	var spice_board = SpicePickBoardScene.new()
	root.add_child(spice_board)
	spice_board.size = Vector2(720.0, 300.0)
	var spice_options := ["Turmeric", "Pepper", "Cinnamon"]
	spice_board.call("configure", spice_options)
	_assert_eq(int(spice_board.call("option_count")), 3, "Spice board configures all three spice options")
	var spice_picks := [-1]
	spice_board.chosen.connect(func(index): spice_picks[0] = int(index))
	spice_board.call("_emit_choice", 1)
	_assert_eq(int(spice_picks[0]), 1, "Spice board emits the chosen spice")
	var spice_rects: Array = spice_board.call("option_rects")
	var spice_inside := true
	var spice_min_side := 9999.0
	for raw_spice_rect in spice_rects:
		var spice_rect: Rect2 = raw_spice_rect
		spice_inside = spice_inside and spice_rect.position.x >= 0.0 and spice_rect.position.y >= 0.0 and spice_rect.end.x <= spice_board.size.x and spice_rect.end.y <= spice_board.size.y
		spice_min_side = minf(spice_min_side, minf(spice_rect.size.x, spice_rect.size.y))
	_assert_true(spice_rects.size() == 3 and spice_min_side >= 44.0 and spice_inside, "Spice bowls are touch-safe and inside the board")
	var spice_third_center: Vector2 = (spice_rects[2] as Rect2).get_center()
	_assert_eq(int(spice_board.call("_option_index_at", spice_third_center)), 2, "Spice board hit-testing resolves the tapped bowl")
	var spice_right := InputEventKey.new()
	spice_right.keycode = KEY_RIGHT
	spice_right.pressed = true
	spice_board.call("_gui_input", spice_right)
	_assert_eq(int(spice_board.get("_cursor")), 1, "Spice board arrow key moves the keyboard cursor")
	var spice_enter := InputEventKey.new()
	spice_enter.keycode = KEY_ENTER
	spice_enter.pressed = true
	spice_picks[0] = -1
	spice_board.call("_gui_input", spice_enter)
	_assert_eq(int(spice_picks[0]), 1, "Spice board Enter selects the focused spice")
	var spice_three := InputEventKey.new()
	spice_three.keycode = KEY_3
	spice_three.pressed = true
	spice_picks[0] = -1
	spice_board.call("_gui_input", spice_three)
	_assert_eq(int(spice_picks[0]), 2, "Spice board number keys select a spice directly")
	spice_board.size = Vector2(300.0, 300.0)
	var compact_spice_rects: Array = spice_board.call("option_rects")
	var compact_spice_inside := true
	var compact_spice_min := 9999.0
	for raw_compact_spice in compact_spice_rects:
		var compact_spice_rect: Rect2 = raw_compact_spice
		compact_spice_inside = compact_spice_inside and compact_spice_rect.position.x >= 0.0 and compact_spice_rect.position.y >= 0.0 and compact_spice_rect.end.x <= 300.0 and compact_spice_rect.end.y <= 300.0
		compact_spice_min = minf(compact_spice_min, minf(compact_spice_rect.size.x, compact_spice_rect.size.y))
	_assert_true(compact_spice_rects.size() == 3 and compact_spice_min >= 44.0 and compact_spice_inside, "Spice bowls stack into touch-safe rows on narrow surfaces")
	var spice_kinds: Array = []
	for spice_label in ["Turmeric", "Pepper", "Cinnamon", "Candlenut", "Shrimp paste", "Ginger & lime", "Nutmeg"]:
		spice_kinds.append(String(spice_board.call("_spice_kind", String(spice_label))))
	_assert_eq(spice_kinds, ["turmeric", "pepper", "cinnamon", "candlenut", "shrimp_paste", "ginger_lime", "nutmeg"], "Every named spice routes to its own drawn bowl contents")
	var spice_src := FileAccess.get_file_as_string("res://src/ui/spice_pick_board.gd")
	_assert_true("chosen.emit(index)" in spice_src and "InputEventKey" in spice_src and "InputEventMouseButton" in spice_src and "_option_index_at" in spice_src, "Spice board supports pointer taps, hover, arrow navigation, number keys and Enter")
	_assert_true("UiScale.TYPE_BODY" in spice_src and "UiScale.TYPE_CAPTION" in spice_src and "UiScale.RADIUS_LG" in spice_src and "UiScale.RADIUS_MD" in spice_src, "Spice board typography and corners use the shared tokens")
	_assert_true("SpicePickBoardScene.new()" in mg_src and '_practice_activity_id == "spice_pick"' in mg_src and "spice_board.chosen.connect(_practice_choice_press)" in mg_src, "Spice Pick renders the drawn board while retaining shared answer logic")
	_assert_true("_practice_spice_board = null" in mg_src and "func _practice_board_focus_only" in mg_src, "Spice board clears with the stage and receives board-only focus")
	root.remove_child(spice_board)
	spice_board.queue_free()
	await process_frame

	# 94c. Drawn counting board replaces the +/-/Confirm buttons in table and rice counting
	var count_ha = load("res://src/core/home_activities.gd")
	var count_table_def: Dictionary = (count_ha.get("ACTIVITIES") as Dictionary).get("table_count", {})
	var count_rice_def: Dictionary = (count_ha.get("ACTIVITIES") as Dictionary).get("rice_count", {})
	_assert_true(int(count_table_def.get("target", 0)) == 6 and int(count_rice_def.get("target", 0)) == 4, "Count practices keep targets of six plates and four cups")
	var count_board = CountBoardScene.new()
	root.add_child(count_board)
	count_board.size = Vector2(720.0, 300.0)
	count_board.call("configure", "table", 6, 6, "Target: 6 plates", "Confirm")
	_assert_eq(int(count_board.call("slot_count")), 6, "Table board renders six plate slots")
	_assert_eq(int(count_board.call("count")), 0, "Table board starts empty")
	var count_changes: Array = []
	var count_confirms := [0]
	count_board.count_changed.connect(func(new_count): count_changes.append(int(new_count)))
	count_board.confirmed.connect(func(): count_confirms[0] = 1)
	count_board.call("_activate", 3)
	_assert_true(int(count_board.call("count")) == 1 and bool((count_board.get("filled") as Array)[3]) and count_changes == [1], "Tapping a plate fills that exact slot and emits the new count")
	count_board.call("_activate", 3)
	_assert_true(int(count_board.call("count")) == 0 and count_changes == [1, 0], "Tapping a filled plate removes only that plate")
	count_board.call("_activate", 6)
	_assert_eq(int(count_confirms[0]), 1, "Confirm zone emits the confirmation signal")
	var count_rects: Array = count_board.call("slot_rects")
	var count_inside := true
	var count_min_side := 9999.0
	for raw_count_rect in count_rects:
		var count_rect: Rect2 = raw_count_rect
		count_inside = count_inside and count_rect.position.x >= 0.0 and count_rect.position.y >= 0.0 and count_rect.end.x <= count_board.size.x and count_rect.end.y <= count_board.size.y
		count_min_side = minf(count_min_side, minf(count_rect.size.x, count_rect.size.y))
	_assert_true(count_rects.size() == 6 and count_inside and count_min_side >= 44.0, "Plate slots are touch-safe and fully inside the board")
	var count_confirm_rect: Rect2 = count_board.call("confirm_rect")
	_assert_true(count_confirm_rect.size.y >= 44.0 and count_confirm_rect.end.y <= 300.0 and count_confirm_rect.get_center().y > 240.0, "Drawn Confirm control is touch-safe and below the plates")
	_assert_eq(int(count_board.call("_hit_test", (count_rects[4] as Rect2).get_center())), 4, "Pointer hit-testing resolves the fifth plate slot")
	var count_right := InputEventKey.new()
	count_right.keycode = KEY_RIGHT
	count_right.pressed = true
	count_board.call("_gui_input", count_right)
	_assert_eq(int(count_board.get("_cursor")), 1, "Count board arrow key moves the cursor")
	var count_enter := InputEventKey.new()
	count_enter.keycode = KEY_ENTER
	count_enter.pressed = true
	count_changes.clear()
	count_board.call("_gui_input", count_enter)
	_assert_true(int(count_board.call("count")) == 1 and count_changes == [1], "Count board Enter toggles the focused plate")
	var count_three := InputEventKey.new()
	count_three.keycode = KEY_3
	count_three.pressed = true
	count_board.call("_gui_input", count_three)
	_assert_true(bool((count_board.get("filled") as Array)[2]) and int(count_board.call("count")) == 2, "Count board number keys toggle a plate directly")
	var count_down := InputEventKey.new()
	count_down.keycode = KEY_DOWN
	count_down.pressed = true
	count_board.call("_gui_input", count_down)
	count_board.call("_gui_input", count_down)
	_assert_eq(int(count_board.get("_cursor")), 6, "Count board Down moves from the last plate row to Confirm")
	count_confirms[0] = 0
	count_board.call("_gui_input", count_enter)
	_assert_eq(int(count_confirms[0]), 1, "Enter on the Confirm control submits the count")
	count_board.call("configure", "rice", 4, 6, "Target: 4 cups", "Confirm")
	_assert_true(int(count_board.call("slot_count")) == 6 and int(count_board.call("count")) == 0 and String(count_board.get("theme_id")) == "rice", "Rice board starts with six empty cups")
	count_board.call("_activate", 0)
	count_board.call("_activate", 1)
	count_board.call("_activate", 2)
	count_board.call("_activate", 3)
	_assert_eq(int(count_board.call("count")), 4, "Four filled cups match the rice target")
	count_board.size = Vector2(300.0, 300.0)
	var narrow_count_rects: Array = count_board.call("slot_rects")
	var narrow_count_inside := true
	var narrow_count_min := 9999.0
	for raw_narrow_count in narrow_count_rects:
		var narrow_count_rect: Rect2 = raw_narrow_count
		narrow_count_inside = narrow_count_inside and narrow_count_rect.position.x >= 0.0 and narrow_count_rect.position.y >= 0.0 and narrow_count_rect.end.x <= 300.0 and narrow_count_rect.end.y <= 300.0
		narrow_count_min = minf(narrow_count_min, minf(narrow_count_rect.size.x, narrow_count_rect.size.y))
	_assert_true(narrow_count_rects.size() == 6 and narrow_count_inside and narrow_count_min >= 44.0, "Rice cups stack into touch-safe rows on narrow surfaces")
	var count_src := FileAccess.get_file_as_string("res://src/ui/count_board.gd")
	_assert_true("count_changed.emit(count())" in count_src and "confirmed.emit()" in count_src and "InputEventKey" in count_src and "InputEventMouseButton" in count_src and "_hit_test" in count_src, "Count board supports pointer taps, hover, arrow navigation, number keys and Enter")
	_assert_true("theme_id == \"rice\"" in count_src and "_draw_table(" in count_src and "_draw_rice_pot(" in count_src and "_draw_table_slot(" in count_src and "_draw_rice_slot(" in count_src, "Count board draws both dining-table and rice-kitchen themes")
	_assert_true("UiScale.TYPE_BODY" in count_src and "UiScale.RADIUS_LG" in count_src and "UiScale.RADIUS_MD" in count_src, "Count board typography and corners use the shared tokens")
	_assert_true("CountBoardScene.new()" in mg_src and "_practice_activity_id == \"rice_count\"" in mg_src and "board.count_changed.connect(_practice_count_board_changed)" in mg_src and "board.confirmed.connect(_practice_count_confirm)" in mg_src, "Both count practices render the drawn board while retaining shared scoring")
	_assert_true("_practice_count_board = null" in mg_src and "func _practice_count_board_changed" in mg_src and "_practice_count_board.call(\"set_count\"" in mg_src, "Count board clears with the stage and stays synced with programmatic counts")
	var count_hint: Dictionary = (count_ha.get("MECHANIC_INFO") as Dictionary).get("count", {})
	_assert_true("plates or cups" in String(count_hint.get("hint_en", "")) and "Tap add" not in String(count_hint.get("hint_en", "")), "Count practice instructions match the drawn plates and cups")
	root.remove_child(count_board)
	count_board.queue_free()
	await process_frame

	# 94d. Themed sequence scenes replace the last guest-welcome and kitchen text-button practices
	var scene_ha = load("res://src/core/home_activities.gd")
	var scene_acts: Dictionary = scene_ha.get("ACTIVITIES") as Dictionary
	var guest_rounds: Array = (scene_acts.get("guest_sequence", {}) as Dictionary).get("rounds", [])
	var kitchen_rounds: Array = (scene_acts.get("kitchen_sequence", {}) as Dictionary).get("rounds", [])
	var guest_scenes: Array = []
	for raw_guest_round in guest_rounds:
		guest_scenes.append(String((raw_guest_round as Dictionary).get("scene", "")))
	var kitchen_scenes: Array = []
	for raw_kitchen_round in kitchen_rounds:
		kitchen_scenes.append(String((raw_kitchen_round as Dictionary).get("scene", "")))
	_assert_eq(guest_scenes, ["door", "door_bag"], "Guest Sequence declares door and doorstep-with-bag scenes")
	_assert_eq(kitchen_scenes, ["wok", "pot"], "Kitchen Sequence declares wok and noodle-pot scenes")
	var scene_board = SequenceSceneBoardScene.new()
	root.add_child(scene_board)
	scene_board.size = Vector2(720.0, 300.0)
	var scene_guest_steps := ["Open the door", "Give a greeting", "Invite them in", "Offer a drink", "Walk them to a seat"]
	scene_board.call("configure", scene_guest_steps, "guest", "door")
	_assert_true(int(scene_board.call("step_count")) == 5 and String(scene_board.get("theme_id")) == "guest" and String(scene_board.get("variant_id")) == "door", "Guest board configures five steps and its door scene")
	var scene_picks := [""]
	scene_board.step_pressed.connect(func(label): scene_picks[0] = String(label))
	scene_board.call("_emit_step", 1)
	_assert_eq(String(scene_picks[0]), "Give a greeting", "Guest board emits the chosen step label")
	var scene_rects: Array = scene_board.call("card_rects")
	var scene_inside := true
	var scene_min_side := 9999.0
	for raw_scene_rect in scene_rects:
		var scene_rect: Rect2 = raw_scene_rect
		scene_inside = scene_inside and scene_rect.position.x >= 0.0 and scene_rect.position.y >= 0.0 and scene_rect.end.x <= scene_board.size.x and scene_rect.end.y <= scene_board.size.y
		scene_min_side = minf(scene_min_side, minf(scene_rect.size.x, scene_rect.size.y))
	_assert_true(scene_rects.size() == 5 and scene_inside and scene_min_side >= 44.0, "Guest step cards are touch-safe and inside the board")
	var scene_zone: Rect2 = scene_board.call("_scene_zone")
	_assert_true(scene_zone.end.y <= (scene_rects[0] as Rect2).position.y - 6.0 and scene_zone.size.y >= 60.0, "The illustrated scene sits fully above the step cards")
	_assert_eq(int(scene_board.call("_card_index_at", (scene_rects[2] as Rect2).get_center())), 2, "Guest board hit-testing resolves the tapped step")
	scene_board.call("set_progress", 2, ["Open the door", "Give a greeting"])
	_assert_true(int(scene_board.call("get_progress")) == 2 and bool(scene_board.call("is_step_done", 0)) and bool(scene_board.call("is_step_done", 1)) and not bool(scene_board.call("is_step_done", 2)), "Guest board tracks progress and checked cards")
	var scene_enter := InputEventKey.new()
	scene_enter.keycode = KEY_ENTER
	scene_enter.pressed = true
	scene_picks[0] = ""
	scene_board.call("_gui_input", scene_enter)
	_assert_eq(String(scene_picks[0]), "", "A checked guest step cannot be replayed")
	var scene_right := InputEventKey.new()
	scene_right.keycode = KEY_RIGHT
	scene_right.pressed = true
	scene_board.call("_gui_input", scene_right)
	_assert_eq(int(scene_board.get("_cursor")), 1, "Guest board arrow key moves the keyboard cursor")
	scene_picks[0] = ""
	scene_board.call("_gui_input", scene_enter)
	_assert_eq(String(scene_picks[0]), "", "Enter on a completed guest step is ignored")
	scene_board.call("_gui_input", scene_right)
	scene_board.call("_gui_input", scene_enter)
	_assert_eq(String(scene_picks[0]), "Invite them in", "Enter activates the focused open step")
	var scene_four := InputEventKey.new()
	scene_four.keycode = KEY_4
	scene_four.pressed = true
	scene_picks[0] = ""
	scene_board.call("_gui_input", scene_four)
	_assert_eq(String(scene_picks[0]), "Offer a drink", "Number keys jump directly to a guest step")
	scene_board.size = Vector2(300.0, 300.0)
	var narrow_scene_rects: Array = scene_board.call("card_rects")
	var narrow_scene_inside := true
	var narrow_scene_min := 9999.0
	for raw_narrow_scene in narrow_scene_rects:
		var narrow_scene_rect: Rect2 = raw_narrow_scene
		narrow_scene_inside = narrow_scene_inside and narrow_scene_rect.position.x >= 0.0 and narrow_scene_rect.position.y >= 0.0 and narrow_scene_rect.end.x <= 300.0 and narrow_scene_rect.end.y <= 300.0
		narrow_scene_min = minf(narrow_scene_min, minf(narrow_scene_rect.size.x, narrow_scene_rect.size.y))
	_assert_true(narrow_scene_rects.size() == 5 and narrow_scene_inside and narrow_scene_min >= 44.0, "Guest cards reflow to a touch-safe grid on narrow surfaces")
	scene_board.size = Vector2(720.0, 300.0)
	var scene_kitchen_steps := ["Boil the water", "Add the noodles", "Drain", "Toss with seasoning"]
	scene_board.call("configure", scene_kitchen_steps, "kitchen", "pot")
	_assert_true(int(scene_board.call("step_count")) == 4 and int(scene_board.call("get_progress")) == 0 and not bool(scene_board.call("is_step_done", 0)), "Kitchen board reconfigures to four fresh steps")
	var kitchen_scene_rects: Array = scene_board.call("card_rects")
	_assert_true(kitchen_scene_rects.size() == 4 and (kitchen_scene_rects[0] as Rect2).position.x >= 0.0 and (kitchen_scene_rects[3] as Rect2).end.x <= 720.0, "A four-step round lays out four cards in one row")
	var kitchen_icons: Array = []
	for kitchen_icon_label in scene_kitchen_steps:
		kitchen_icons.append(String(scene_board.call("_icon_kind", String(kitchen_icon_label))))
	_assert_eq(kitchen_icons, ["pot", "noodle", "colander", "bowl"], "Kitchen steps map to pot, noodle, colander and bowl icons")
	scene_board.call("configure", scene_guest_steps, "guest", "door")
	var guest_icons: Array = []
	for guest_icon_label in ["Open the door", "Give a greeting", "Offer a drink", "Walk them to a seat", "Take the shopping bag", "Set it on the table"]:
		guest_icons.append(String(scene_board.call("_icon_kind", String(guest_icon_label))))
	_assert_eq(guest_icons, ["door", "speech", "cup", "chair", "bag", "table"], "Guest steps map to door, speech, cup, chair, bag and table icons")
	var scene_src := FileAccess.get_file_as_string("res://src/ui/sequence_scene_board.gd")
	_assert_true("step_pressed.emit(label)" in scene_src and "InputEventKey" in scene_src and "InputEventMouseButton" in scene_src and "_card_index_at" in scene_src, "Sequence scene board supports pointer taps, hover, arrow navigation, number keys and Enter")
	_assert_true("_pad_cursor.poll(delta)" in scene_src and "_draw_wok_scene(" in scene_src and "_draw_noodle_scene(" in scene_src and "_draw_guest_scene(" in scene_src and "_draw_speech_bubble(" in scene_src and "_icon_kind(" in scene_src, "Sequence scene board adds gamepad support, both kitchen scenes and the guest room scene")
	_assert_true("UiScale.TYPE_BODY" in scene_src and "UiScale.TYPE_CAPTION" in scene_src and "UiScale.RADIUS_LG" in scene_src and "UiScale.RADIUS_MD" in scene_src, "Sequence scene board typography and corners use the shared tokens")
	_assert_true("SequenceSceneBoardScene.new()" in mg_src and '_practice_activity_id == "guest_sequence" or _practice_activity_id == "kitchen_sequence"' in mg_src and "scene_board.step_pressed.connect(_practice_order_step_pressed)" in mg_src and "_practice_scene_board = scene_board" in mg_src, "Guest and Kitchen Sequence render the themed board while retaining shared step logic")
	_assert_true("func _practice_order_step_pressed" in mg_src and "func _practice_fold_step_pressed" in mg_src and "func _sync_scene_board" in mg_src and "_practice_scene_board.set_progress(progress, done_labels)" in mg_src and "_practice_scene_board = null" in mg_src, "Sequence boards share the order handler, sync on completion and clear with the stage")
	root.remove_child(scene_board)
	scene_board.queue_free()
	await process_frame

	# 95. Gamepad input: native A, cursor latch, movement, board navigation and back
	var send_pad_button := func(button_index: int, pressed: bool) -> void:
		var ev := InputEventJoypadButton.new()
		ev.device = 0
		ev.button_index = button_index
		ev.pressed = pressed
		Input.parse_input_event(ev)
	var send_pad_motion := func(axis: int, value: float) -> void:
		var ev := InputEventJoypadMotion.new()
		ev.device = 0
		ev.axis = axis
		ev.axis_value = value
		Input.parse_input_event(ev)
	PadInput.ensure_native_actions()
	var accept_events: Array = InputMap.action_get_events("ui_accept")
	var pad_accept_mapped := false
	for accept_event in accept_events:
		if accept_event is InputEventJoypadButton and (accept_event as InputEventJoypadButton).button_index == JOY_BUTTON_A:
			pad_accept_mapped = true
	_assert_true(pad_accept_mapped, "Gamepad A is mapped to ui_accept for native buttons")
	var pad_btn := Button.new()
	pad_btn.text = "Pad test"
	root.add_child(pad_btn)
	await process_frame
	pad_btn.grab_focus()
	var pad_btn_pressed := [0]
	pad_btn.pressed.connect(func(): pad_btn_pressed[0] += 1)
	send_pad_button.call(JOY_BUTTON_A, true)
	await process_frame
	await process_frame
	send_pad_button.call(JOY_BUTTON_A, false)
	await process_frame
	await process_frame
	_assert_true(int(pad_btn_pressed[0]) >= 1, "A focused Button activates on gamepad A")
	root.remove_child(pad_btn)
	pad_btn.queue_free()
	await process_frame
	var pad_cursor = PadCursor.new()
	send_pad_button.call(JOY_BUTTON_A, true)
	await process_frame
	var pad_latch_first: Dictionary = pad_cursor.poll(0.1)
	_assert_true(not bool(pad_latch_first["accept"]), "Held A is latched on a fresh gamepad cursor")
	send_pad_button.call(JOY_BUTTON_A, false)
	await process_frame
	pad_cursor.poll(0.1)
	send_pad_button.call(JOY_BUTTON_A, true)
	await process_frame
	var pad_latch_second: Dictionary = pad_cursor.poll(0.1)
	_assert_true(bool(pad_latch_second["accept"]), "A new A press produces one accept edge")
	send_pad_button.call(JOY_BUTTON_A, false)
	await process_frame
	pad_cursor.poll(0.1)
	var pad_player = PlayerControllerScene.new()
	root.add_child(pad_player)
	pad_player.set_walk_bounds(-5.0, 5.0, -5.0, 5.0)
	pad_player.position = Vector3.ZERO
	pad_player.velocity = Vector3.ZERO
	await physics_frame
	send_pad_motion.call(JOY_AXIS_LEFT_X, 0.8)
	for _pad_i in range(18):
		await physics_frame
	var pad_x_moved: float = pad_player.position.x
	_assert_true(pad_x_moved > 0.1, "Left stick moves the player")
	send_pad_motion.call(JOY_AXIS_LEFT_X, 0.0)
	await physics_frame
	await physics_frame
	send_pad_button.call(JOY_BUTTON_DPAD_UP, true)
	for _pad_j in range(18):
		await physics_frame
	var pad_z_moved: float = pad_player.position.z
	send_pad_button.call(JOY_BUTTON_DPAD_UP, false)
	_assert_true(pad_z_moved < -0.1, "D-pad moves the player")
	root.remove_child(pad_player)
	pad_player.queue_free()
	await process_frame
	var pad_board = FoldSequenceBoardScene.new()
	root.add_child(pad_board)
	pad_board.size = Vector2(720.0, 324.0)
	pad_board.call("configure", ["One", "Two", "Three", "Four", "Five"])
	await process_frame
	pad_board.grab_focus()
	var pad_board_hits := [0]
	pad_board.step_pressed.connect(func(_label): pad_board_hits[0] += 1)
	send_pad_button.call(JOY_BUTTON_DPAD_RIGHT, true)
	await process_frame
	pad_board.grab_focus()
	pad_board.call("_process", 0.1)
	send_pad_button.call(JOY_BUTTON_DPAD_RIGHT, false)
	await process_frame
	pad_board.grab_focus()
	pad_board.call("_process", 0.1)
	_assert_eq(int(pad_board.get("_cursor")), 1, "D-pad moves a focused board cursor")
	send_pad_button.call(JOY_BUTTON_A, true)
	await process_frame
	pad_board.grab_focus()
	pad_board.call("_process", 0.1)
	send_pad_button.call(JOY_BUTTON_A, false)
	await process_frame
	pad_board.call("_process", 0.1)
	_assert_eq(int(pad_board_hits[0]), 1, "Gamepad A selects the focused board step")
	root.remove_child(pad_board)
	pad_board.queue_free()
	await process_frame
	var player_pad_src := FileAccess.get_file_as_string("res://src/scenes/player_controller.gd")
	_assert_true("PadInput.move_vector()" in player_pad_src, "Player movement combines the gamepad vector with keyboard input")
	_assert_true("PadInput.ensure_native_actions()" in mg_src and "JOY_BUTTON_A" in mg_src and "JOY_BUTTON_B" in mg_src and "func _is_dialogue_advance_event" in mg_src and "func _is_back_event" in mg_src, "Main game routes gamepad A for dialogue/world action and B for back")
	_assert_true("func _practice_board_focus_only" in mg_src and "focus_mode = Control.FOCUS_NONE" in mg_src, "Board play keeps gamepad focus on the board while A stays mapped for native buttons")
	_assert_true("Gamepad: left stick / D-pad" in mg_src, "Settings documents keyboard, touch and gamepad controls")
	var pad_board_names := ["laundry_sort_board.gd", "fridge_sort_board.gd", "sock_match_board.gd", "dust_hunt_board.gd", "fold_sequence_board.gd", "stain_pick_board.gd", "spice_pick_board.gd", "count_board.gd", "sequence_scene_board.gd"]
	var pad_board_missing: Array = []
	for pad_board_name in pad_board_names:
		if "_pad_cursor.poll(delta)" not in FileAccess.get_file_as_string("res://src/ui/" + String(pad_board_name)):
			pad_board_missing.append(String(pad_board_name))
	_assert_eq(pad_board_missing.size(), 0, "All nine drawn boards poll the gamepad cursor")

	# 96. Player emotes: radial four-clip pose wheel, held clips and menu safety
	var emote_wheel = EmoteWheelScene.new()
	root.add_child(emote_wheel)
	emote_wheel.size = Vector2(1280.0, 720.0)
	var emote_opts := [
		{"anim": "Wave", "label": "Wave", "icon": "wave"},
		{"anim": "Celebrate", "label": "Cheer", "icon": "cheer"},
		{"anim": "Talk", "label": "Talk", "icon": "talk"},
		{"anim": "Jump", "label": "Jump", "icon": "jump"},
	]
	emote_wheel.call("configure", emote_opts, "Emotes & Poses", "Arrows select · Enter plays", "Emote")
	_assert_eq(int(emote_wheel.call("option_count")), 4, "Emote wheel configures Wave, Cheer, Talk and Jump")
	var emote_rects: Array = emote_wheel.call("option_rects")
	var emote_inside := true
	var emote_min_side := 9999.0
	for raw_emote_rect in emote_rects:
		var emote_rect: Rect2 = raw_emote_rect
		emote_inside = emote_inside and emote_rect.position.x >= 0.0 and emote_rect.position.y >= 0.0 and emote_rect.end.x <= emote_wheel.size.x and emote_rect.end.y <= emote_wheel.size.y
		emote_min_side = minf(emote_min_side, minf(emote_rect.size.x, emote_rect.size.y))
	_assert_true(emote_rects.size() == 4 and emote_inside and emote_min_side >= 44.0, "Four emote cards are touch-safe and inside the wheel")
	_assert_eq(int(emote_wheel.call("_hit_test", (emote_rects[2] as Rect2).get_center())), 2, "Emote wheel hit-testing resolves the Talk card")
	var emote_picks := [""]
	var emote_dismissed := [0]
	emote_wheel.emote_chosen.connect(func(anim_name): emote_picks[0] = String(anim_name))
	emote_wheel.dismissed.connect(func(): emote_dismissed[0] += 1)
	emote_wheel.call("_emit_choice", 1)
	_assert_eq(String(emote_picks[0]), "Celebrate", "Emote choice emits its animation name")
	emote_wheel.call("_set_cursor", 0)
	var emote_right := InputEventKey.new()
	emote_right.keycode = KEY_RIGHT
	emote_right.pressed = true
	emote_wheel.call("_gui_input", emote_right)
	_assert_eq(int(emote_wheel.get("_cursor")), 1, "Right arrow selects the Cheer card")
	emote_picks[0] = ""
	var emote_enter := InputEventKey.new()
	emote_enter.keycode = KEY_ENTER
	emote_enter.pressed = true
	emote_wheel.call("_gui_input", emote_enter)
	_assert_eq(String(emote_picks[0]), "Celebrate", "Enter plays the focused emote")
	var emote_four := InputEventKey.new()
	emote_four.keycode = KEY_4
	emote_four.pressed = true
	emote_wheel.call("_gui_input", emote_four)
	_assert_eq(String(emote_picks[0]), "Jump", "Number key 4 plays the Jump card")
	var emote_q := InputEventKey.new()
	emote_q.keycode = KEY_Q
	emote_q.pressed = true
	emote_wheel.call("_gui_input", emote_q)
	_assert_eq(int(emote_dismissed[0]), 1, "Q dismisses the open wheel")
	var emote_outside := InputEventMouseButton.new()
	emote_outside.button_index = MOUSE_BUTTON_LEFT
	emote_outside.pressed = true
	emote_outside.position = Vector2(8.0, 8.0)
	emote_wheel.call("_gui_input", emote_outside)
	_assert_eq(int(emote_dismissed[0]), 2, "Tapping outside the cards dismisses the wheel")
	emote_wheel.size = Vector2(780.0, 437.0)
	var emote_compact_rects: Array = emote_wheel.call("option_rects")
	var emote_compact_inside := true
	for raw_emote_compact in emote_compact_rects:
		var emote_compact_rect: Rect2 = raw_emote_compact
		emote_compact_inside = emote_compact_inside and emote_compact_rect.position.x >= 0.0 and emote_compact_rect.position.y >= 0.0 and emote_compact_rect.end.x <= 780.0 and emote_compact_rect.end.y <= 437.0
	_assert_true(emote_compact_inside, "The radial emote cards stay inside a compact landscape canvas")
	var emote_src := FileAccess.get_file_as_string("res://src/ui/emote_wheel.gd")
	_assert_true("emote_chosen.emit(anim_name)" in emote_src and "dismissed.emit()" in emote_src and "InputEventKey" in emote_src and "InputEventMouseButton" in emote_src and "InputEventScreenTouch" in emote_src, "Emote wheel supports pointer, touch, keyboard and dismiss input")
	_assert_true("_pad_cursor.poll(delta)" in emote_src and "kind == \"wave\"" in emote_src and "kind == \"cheer\"" in emote_src and "kind == \"talk\"" in emote_src and "kind == \"jump\"" in emote_src, "Emote wheel polls the gamepad and draws all four original card icons")
	_assert_true("KEY_ESCAPE" in emote_src and "KEY_Q" in emote_src and "UiScale.TYPE_BODY" in emote_src and "UiScale.RADIUS_LG" in emote_src, "Emote wheel closes on Q/Escape and uses shared typography and radii")
	root.remove_child(emote_wheel)
	emote_wheel.queue_free()
	await process_frame
	var emote_pc = PlayerControllerScene.new()
	emote_pc.load_outfit("starter_kasual", "res://assets/models/char_art.glb", "#4E7D63", "#8F5733")
	_assert_true(emote_pc.play_emote("Wave") and String(emote_pc.get("_current_anim")) == "Wave" and int(emote_pc.get("_gesture_until_msec")) > Time.get_ticks_msec(), "Player emote holds the Wave clip for its duration")
	_assert_true(emote_pc.play_emote("Celebrate") and String(emote_pc.get("_current_anim")) == "Celebrate", "Player can switch to the Celebrate emote")
	_assert_true(emote_pc.play_emote("Talk") and String(emote_pc.get("_current_anim")) == "Talk", "Player can switch to the Talk emote")
	_assert_true(emote_pc.play_emote("Jump") and String(emote_pc.get("_current_anim")) == "Jump", "Player can switch to the Jump emote")
	emote_pc.pause_for_ui()
	_assert_true(String(emote_pc.get("_current_anim")) == "Idle" and int(emote_pc.get("_gesture_until_msec")) == 0, "Opening a menu returns the player to Idle without a stale gesture")
	emote_pc.movement_locked = true
	_assert_true(not emote_pc.play_emote("Wave"), "Emotes do not start while movement is locked")
	emote_pc.movement_locked = false
	emote_pc.play_celebrate()
	_assert_true(String(emote_pc.get("_current_anim")) == "Celebrate" and int(emote_pc.get("_gesture_until_msec")) > Time.get_ticks_msec(), "Chore celebrations now hold the Celebrate clip through its animation")
	emote_pc.free()
	_assert_true("EmoteWheelScene.new()" in mg_src and "_btn_emote.pressed.connect(_open_emote_wheel)" in mg_src and "_emote_wheel.z_index = 30" in mg_src, "HUD Emote button opens the wheel above all overlays")
	_assert_true("func _is_emote_toggle_event" in mg_src and "KEY_Q" in mg_src and "JOY_BUTTON_Y" in mg_src and "func _can_open_emote_wheel" in mg_src, "Q and gamepad Y toggle the emote wheel with interaction guards")
	_assert_true("func _open_emote_wheel" in mg_src and "func _close_emote_wheel" in mg_src and "func _on_emote_chosen" in mg_src and "player.pause_for_ui()" in mg_src and "player.play_emote(anim_name)" in mg_src, "Opening the wheel freezes movement, restores it on close and plays the chosen clip")
	_assert_true("not _emote_open" in mg_src and "_btn_emote.disabled = not _can_open_emote_wheel()" in mg_src, "The emote button and HUD hide while the wheel is open")
	_assert_true("Q: emotes" in mg_src and "Y: emotes" in mg_src and "gerakan" in mg_src, "Settings documents the Q and gamepad Y emote shortcuts")

	# 97. Papan Rezeki: drawn 30-stamp, two-track retention board and modal wiring
	var retention_board = RetentionBoardScene.new()
	root.add_child(retention_board)
	retention_board.size = Vector2(454.0, 132.0)
	retention_board.call("configure", 8, 2, "hththth", true, false)
	_assert_true(int(retention_board.call("current_day")) == 8 and int(retention_board.call("completed_stamps")) == 7 and int(retention_board.call("current_cycle")) == 2, "Papan Rezeki board exposes the current stamp, count and cycle")
	var retention_rects: Array = retention_board.call("cell_rects")
	var retention_inside := true
	for raw_retention_rect in retention_rects:
		var retention_rect: Rect2 = raw_retention_rect
		retention_inside = retention_inside and retention_rect.position.x >= 0.0 and retention_rect.position.y >= 0.0 and retention_rect.end.x <= retention_board.size.x and retention_rect.end.y <= retention_board.size.y
	_assert_true(retention_rects.size() == 30 and retention_inside, "Papan Rezeki board draws all 30 stamp cells inside its bounds")
	retention_board.call("configure", 3, 0, "thxh", true, true)
	_assert_true(int(retention_board.call("current_day")) == 3 and int(retention_board.call("completed_stamps")) == 2, "Papan Rezeki board keeps only valid completed stamps before the current day")
	retention_board.size = Vector2(300.0, 132.0)
	var narrow_retention_rects: Array = retention_board.call("cell_rects")
	var narrow_retention_inside := true
	for raw_narrow_retention in narrow_retention_rects:
		var narrow_retention: Rect2 = raw_narrow_retention
		narrow_retention_inside = narrow_retention_inside and narrow_retention.position.x >= 0.0 and narrow_retention.position.y >= 0.0 and narrow_retention.end.x <= 300.0 and narrow_retention.end.y <= 132.0
	_assert_true(narrow_retention_inside, "Papan Rezeki cells reflow inside a narrow modal")
	var rezeki_board_src := FileAccess.get_file_as_string("res://src/ui/retention_board.gd")
	_assert_true("for index in range(30)" in rezeki_board_src and "mark == \"h\"" in rezeki_board_src and "mark == \"t\"" in rezeki_board_src and "_star(" in rezeki_board_src, "Papan Rezeki board draws both track colors, milestone stars and the 30-stamp grid")
	_assert_true("UiScale.TYPE_CAPTION" in rezeki_board_src and "UiScale.RADIUS_MD" in rezeki_board_src and "UiScale.RADIUS_SM" in rezeki_board_src, "Papan Rezeki board uses shared type and corner tokens")
	var rezeki_core_src := FileAccess.get_file_as_string("res://src/core/retention.gd")
	_assert_true("const BOARD_DAYS := 30" in rezeki_core_src and "claim_board_reward" in rezeki_core_src and "board_marks" in rezeki_core_src and "clock_skew" in rezeki_core_src, "Retention core provides the 30-stamp two-track ladder with skew-safe claims")
	_assert_true("RetentionBoardScene.new()" in mg_src and "Retention.get_board_state" in mg_src and "Retention.claim_board_reward" in mg_src and "func _claim_rezeki" in mg_src, "Retention modal reads and claims Papan Rezeki stamps through the shared pure core")
	_assert_true("PAPAN REZEKI" in mg_src and "STREAK 7 HARI" in mg_src and "MISI HARIAN" in mg_src and "board_scene.configure" in mg_src, "Retention modal includes the Papan Rezeki section and its board")
	_assert_true("Satu cap setiap hari" in mg_src and "Jalur lain hangus" in mg_src and "board_day" in mg_src and "board_state[\"marks\"]" in mg_src, "Retention modal explains the two-track choice and save state")
	root.remove_child(retention_board)
	retention_board.queue_free()
	await process_frame

	# 98. Neighborhood reactions: neighbors pause to mirror the player's emote
	_assert_eq(String(EmoteReactions.pick_clip("Wave", ["Idle", "Wave", "Talk"])), "Wave", "NPCs mirror Wave when the clip is available")
	_assert_eq(String(EmoteReactions.pick_clip("Wave", ["Idle", "Talk"])), "Talk", "Wave reaction falls back to Talk when needed")
	_assert_eq(String(EmoteReactions.pick_clip("Celebrate", ["Idle", "Celebrate", "Wave"])), "Celebrate", "NPCs mirror Celebrate")
	_assert_eq(String(EmoteReactions.pick_clip("Jump", ["Idle", "Jump", "Celebrate"])), "Jump", "NPCs mirror Jump")
	_assert_eq(String(EmoteReactions.pick_clip("Talk", ["Idle"])), "", "An NPC with no matching reaction clip stays idle")
	_assert_eq(String(EmoteReactions.reaction_text("Wave", "en")), "Hi!", "Reaction popup has English text")
	_assert_eq(String(EmoteReactions.reaction_text("Wave", "id")), "Hai!", "Reaction popup has Indonesian text")
	_assert_true(float(EmoteReactions.REACT_RADIUS) >= 3.0 and int(EmoteReactions.MAX_REACTORS) == 2, "Neighbor reactions have a bounded radius and cast")
	var reaction_cfg := {"walk_rect": Rect2(-5.0, 0.2, 10.0, 1.6)}
	var reaction_patrol: Array = ArtStreetPatrols.create_runtime_npcs([{"id": "pak_rt", "patrol": true, "pos": Vector3(0.0, 0.0, 0.9), "dir": 1, "speed": 1.0}])
	ArtStreetPatrols.step_patrols(reaction_patrol, reaction_cfg, Vector3(-10.0, 0.0, -10.0), 0.5)
	_assert_true(bool(reaction_patrol[0]["is_walking"]) and (reaction_patrol[0]["pos"] as Vector3).x > 0.0, "A free street walker moves along the patrol")
	var reaction_patrol_pos: Vector3 = reaction_patrol[0]["pos"]
	reaction_patrol[0]["reaction_until_msec"] = Time.get_ticks_msec() + 5000
	ArtStreetPatrols.step_patrols(reaction_patrol, reaction_cfg, Vector3(-10.0, 0.0, -10.0), 0.5)
	_assert_true((reaction_patrol[0]["pos"] as Vector3).is_equal_approx(reaction_patrol_pos) and not bool(reaction_patrol[0]["is_walking"]), "A reacting street walker stops to answer")
	reaction_patrol[0]["reaction_until_msec"] = 0
	ArtStreetPatrols.step_patrols(reaction_patrol, reaction_cfg, Vector3(-10.0, 0.0, -10.0), 0.5)
	_assert_true(not (reaction_patrol[0]["pos"] as Vector3).is_equal_approx(reaction_patrol_pos) and bool(reaction_patrol[0]["is_walking"]), "A street walker resumes after the reaction window")
	var schedule_mod = load("res://src/core/household_schedules.gd")
	var reaction_schedule: Array = [{"id": "family_reactor", "pos": Vector3(0.0, 0.0, 0.0), "waypoints": [Vector3(0.0, 0.0, 0.0), Vector3(1.5, 0.0, 0.0)], "wp_idx": 1, "wait_s": 0.0, "speed": 1.0, "node": null, "anim_player": null}]
	schedule_mod.call("step_shift_npcs", reaction_schedule, Vector3(10.0, 0.0, 10.0), 0.5, false)
	_assert_true(bool(reaction_schedule[0]["is_walking"]) and (reaction_schedule[0]["pos"] as Vector3).x > 0.0, "A free household NPC walks on schedule")
	var reaction_schedule_pos: Vector3 = reaction_schedule[0]["pos"]
	reaction_schedule[0]["reaction_until_msec"] = Time.get_ticks_msec() + 5000
	schedule_mod.call("step_shift_npcs", reaction_schedule, Vector3(10.0, 0.0, 10.0), 0.5, false)
	_assert_true((reaction_schedule[0]["pos"] as Vector3).is_equal_approx(reaction_schedule_pos) and not bool(reaction_schedule[0]["is_walking"]), "A reacting household NPC pauses its schedule")
	var reaction_static_ap := AnimationPlayer.new()
	root.add_child(reaction_static_ap)
	var reaction_lib := AnimationLibrary.new()
	var reaction_idle := Animation.new()
	reaction_idle.length = 0.5
	var reaction_wave := Animation.new()
	reaction_wave.length = 1.0
	reaction_lib.add_animation("Idle", reaction_idle)
	reaction_lib.add_animation("Wave", reaction_wave)
	reaction_static_ap.add_animation_library("", reaction_lib)
	reaction_static_ap.play("Wave")
	await process_frame
	var reaction_static: Array = [{"patrol": false, "anim": "Idle", "anim_player": reaction_static_ap, "reaction_until_msec": Time.get_ticks_msec() - 1, "gesture_until_msec": Time.get_ticks_msec() - 1}]
	ArtStreetPatrols.step_patrols(reaction_static, reaction_cfg, Vector3.ZERO, 0.1)
	_assert_eq(String(reaction_static_ap.current_animation), "Idle", "A static street neighbor returns to Idle after reacting")
	root.remove_child(reaction_static_ap)
	reaction_static_ap.queue_free()
	await process_frame
	var reaction_patrol_src := FileAccess.get_file_as_string("res://src/core/street_patrols.gd")
	var reaction_schedule_src := FileAccess.get_file_as_string("res://src/core/household_schedules.gd")
	_assert_true("reaction_until_msec" in reaction_patrol_src and "not reacting" in reaction_patrol_src, "Street patrols hold position for a reaction window")
	_assert_true("reaction_until_msec" in reaction_schedule_src and "or reacting" in reaction_schedule_src, "Household schedules hold position for a reaction window")
	_assert_true("func _react_nearby_npcs" in mg_src and "_react_nearby_npcs(anim_name)" in mg_src and "EmoteReactions.pick_clip" in mg_src and "EmoteReactions.REACT_RADIUS" in mg_src and "reaction_until_msec" in mg_src, "Main game reacts to player emotes with nearby neighbors, range limits and clip fallback")
	_assert_true("_spawn_float_popup" in mg_src and "EmoteReactions.reaction_text" in mg_src and "_play_voice_bark" in mg_src, "Reactions add a localized popup and neighbor voice")
	_assert_true("REACT_RADIUS" in FileAccess.get_file_as_string("res://src/core/emote_reactions.gd") and "CLIP_CANDIDATES" in FileAccess.get_file_as_string("res://src/core/emote_reactions.gd"), "Emote reaction catalog is data-driven")
	# 99. Ambient neighborhood small talk: time, weather, bilingual voice and fallback
	var small_talk_ids: Array = []
	for small_talk_tier in ["kamar_kos", "kampung", "perumahan_36", "perumahan_45", "cluster_elite"]:
		var small_talk_cfg: Dictionary = NpcRoster.get_street_config(String(small_talk_tier))
		for raw_talk_npc in small_talk_cfg.get("street_npcs", []):
			var talk_npc_id := String((raw_talk_npc as Dictionary).get("id", ""))
			if talk_npc_id != "" and not (talk_npc_id in small_talk_ids):
				small_talk_ids.append(talk_npc_id)
	var small_talk_missing: Array = []
	for talk_id in small_talk_ids:
		if not NeighborSmallTalk.LINES.has(talk_id):
			small_talk_missing.append(String(talk_id))
	_assert_eq(small_talk_missing.size(), 0, "Every street NPC has a neighbor small-talk set")
	_assert_true(small_talk_ids.size() >= 15, "Ambient small talk covers the named street cast")
	var small_talk_errors: Array = []
	var small_talk_total_lines := 0
	for raw_talk_id in NeighborSmallTalk.LINES.keys():
		var npc_lines: Array = NeighborSmallTalk.LINES[raw_talk_id]
		var seen_talk_tags: Array = []
		var seen_talk_keys: Array = []
		for raw_talk_line in npc_lines:
			var talk_line: Dictionary = raw_talk_line
			small_talk_total_lines += 1
			var talk_key := String(talk_line.get("key", ""))
			var talk_tag := String(talk_line.get("tag", ""))
			if talk_key == "" or String(talk_line.get("id", "")) == "" or String(talk_line.get("en", "")) == "" or seen_talk_keys.has(talk_key) or not (talk_tag in ["morning", "day", "evening", "rain", "any"]):
				small_talk_errors.append(String(raw_talk_id) + ":" + talk_key)
			seen_talk_keys.append(talk_key)
			if not (talk_tag in seen_talk_tags):
				seen_talk_tags.append(talk_tag)
		for required_talk_tag in ["morning", "day", "evening", "rain", "any"]:
			if not (required_talk_tag in seen_talk_tags):
				small_talk_errors.append(String(raw_talk_id) + ":missing:" + required_talk_tag)
	_assert_eq(small_talk_errors.size(), 0, "Every neighbor has unique bilingual lines for morning, day, evening, rain and any")
	_assert_true(small_talk_total_lines >= 75, "Ambient small-talk catalog reaches 75 readable lines")
	_assert_eq(String(NeighborSmallTalk.phase_for_minutes(360)), "morning", "06:00 maps to the morning voice")
	_assert_eq(String(NeighborSmallTalk.phase_for_minutes(720)), "day", "12:00 maps to the daytime voice")
	_assert_eq(String(NeighborSmallTalk.phase_for_minutes(1020)), "evening", "17:00 maps to the evening voice")
	_assert_eq(String(NeighborSmallTalk.phase_for_minutes(120)), "night", "02:00 maps to the night voice")
	var small_talk_morning: Dictionary = NeighborSmallTalk.pick_line("ibu_melati", 360, "cerah", 0, "")
	_assert_true(String(small_talk_morning.get("tag", "")) in ["morning", "any"], "Morning selection stays inside morning or any lines")
	_assert_true(String(small_talk_morning.get("id", "")) != "" and String(small_talk_morning.get("en", "")) != "", "Small-talk lines are bilingual")
	var small_talk_next: Dictionary = NeighborSmallTalk.pick_line("ibu_melati", 360, "cerah", 0, String(small_talk_morning.get("key", "")))
	_assert_true(String(small_talk_next.get("key", "")) != String(small_talk_morning.get("key", "")), "Repeat selection avoids the previous line")
	var small_talk_rain: Dictionary = NeighborSmallTalk.pick_line("ibu_melati", 360, "hujan", 2, "")
	_assert_true(String(small_talk_rain.get("tag", "")) in ["morning", "any", "rain"], "Rain weather enables rain lines")
	_assert_true(NeighborSmallTalk.lines_for("unknown_neighbor_xyz").size() >= 5, "Unknown neighbors use the generic small-talk set")
	var small_talk_src := FileAccess.get_file_as_string("res://src/core/neighbor_small_talk.gd")
	_assert_true("phase_for_minutes" in small_talk_src and "avoid_key" in small_talk_src and "FALLBACK_LINES" in small_talk_src, "Small-talk core provides phases, no-repeat choice and fallback lines")
	_assert_true("NeighborSmallTalk.pick_line" in mg_src and "func _try_ambient_small_talk" in mg_src and "func _spawn_speech_bubble" in mg_src and "_small_talk_cd" in mg_src and "_play_voice_bark(npc_id, \"neutral\")" in mg_src, "Main game schedules ambient speech with bubbles and voice barks")
	_assert_true("var pop: Control = fp[\"node\"]" in mg_src and "_float_popups.append" in mg_src, "The popup queue supports wrapped speech bubbles as controls")
	# 100. Pasar Pagi: a fourth walkable area with daily specials, limited stock and immediate purchases
	var market_ids: Array = []
	var market_bad_items: Array = []
	var market_seen_offers: Dictionary = {}
	var market_duplicate_offers: Array = []
	var market_lines_ok := true
	for raw_market_vendor in PasarPagi.VENDORS:
		var market_vendor: Dictionary = raw_market_vendor
		var market_vid := String(market_vendor.get("id", ""))
		market_ids.append(market_vid)
		_assert_true(ResourceLoader.exists(String(market_vendor.get("model_path", ""))), "Market vendor has a character model: " + market_vid)
		market_lines_ok = market_lines_ok and String(market_vendor.get("line_id", "")) != "" and String(market_vendor.get("line_en", "")) != "" and String(market_vendor.get("role_id", "")) != "" and String(market_vendor.get("role_en", "")) != ""
		var market_offer_ids: Array = market_vendor.get("offers", [])
		_assert_true(market_offer_ids.size() >= 3, "Market vendor offers at least three menus: " + market_vid)
		for raw_market_item in market_offer_ids:
			var market_item_id := String(raw_market_item)
			if not Progression.SUPPLY_SHOP_ITEMS.has(market_item_id):
				market_bad_items.append(market_vid + ":" + market_item_id)
			if market_seen_offers.has(market_item_id):
				market_duplicate_offers.append(market_item_id)
			market_seen_offers[market_item_id] = true
	_assert_eq(market_ids.size(), 4, "Pasar Pagi has four named vendor stalls")
	_assert_eq(market_bad_items.size(), 0, "Every market menu maps to a real supply item")
	_assert_eq(market_duplicate_offers.size(), 0, "Market menus do not duplicate an item across stalls")
	_assert_true(market_lines_ok, "Every market vendor has bilingual role and greeting lines")
	_assert_true(ResourceLoader.exists(String(PasarPagi.SCENE)), "Pasar Pagi reuses a real walkable village stage")
	_assert_true(PasarPagi.WALK_RECT.has_point(Vector2(PasarPagi.PLAYER_SPAWN.x, PasarPagi.PLAYER_SPAWN.z)) and PasarPagi.WALK_RECT.has_point(Vector2(PasarPagi.EXIT_PORTAL.x, PasarPagi.EXIT_PORTAL.z)), "Market spawn and exit portal sit inside the walkable lane")
	var market_vendors_clear := true
	for raw_market_clear in PasarPagi.VENDORS:
		var market_clear: Dictionary = raw_market_clear
		var market_clear_pos: Vector3 = market_clear["pos"]
		market_vendors_clear = market_vendors_clear and market_clear_pos.z < PasarPagi.WALK_RECT.position.y
	_assert_true(market_vendors_clear, "Market vendors stand behind their counters outside the player's walk lane")

	var market_day1: Array = PasarPagi.get_offers(1)
	_assert_eq(market_day1.size(), 12, "Four stalls with three menus each produce 12 daily offers")
	var market_specials := 0
	var market_special_by_vendor: Dictionary = {}
	for raw_market_offer in market_day1:
		var market_d1_offer: Dictionary = raw_market_offer
		if bool(market_d1_offer.get("is_special", false)):
			market_specials += 1
			var market_d1_vendor := String(market_d1_offer.get("vendor_id", ""))
			market_special_by_vendor[market_d1_vendor] = String(market_d1_offer.get("item_id", ""))
			_assert_eq(int(market_d1_offer.get("price_rp", 0)), int(round(float(int(market_d1_offer.get("base_price_rp", 0))) * (1.0 - PasarPagi.DISCOUNT))), "Daily special price applies the advertised discount: " + market_d1_vendor)
			_assert_true(int(market_d1_offer.get("price_rp", 0)) < int(market_d1_offer.get("base_price_rp", 0)), "Daily special is cheaper than its base price: " + market_d1_vendor)
	_assert_eq(market_specials, 4, "Each of the four stalls has exactly one daily special")
	_assert_eq(market_special_by_vendor.size(), 4, "Daily specials cover all four stalls")
	var market_day2: Array = PasarPagi.get_offers(2)
	var market_rotation_changed := true
	for raw_market_offer2 in market_day2:
		var market_d2_offer: Dictionary = raw_market_offer2
		if bool(market_d2_offer.get("is_special", false)) and String(market_special_by_vendor.get(String(market_d2_offer.get("vendor_id", "")), "")) == String(market_d2_offer.get("item_id", "")):
			market_rotation_changed = false
	_assert_true(market_rotation_changed, "Every stall rotates its daily special on the next day")

	var market_save := Progression.create_player_save()
	market_save["day"] = 4
	market_save["balance_rp"] = 100000
	market_save["energy"] = 10
	market_save["mood"] = 10
	var market_buy_offer: Dictionary = {}
	for raw_market_buy_offer in PasarPagi.get_offers(4, market_save, "ibu_tini"):
		var market_buy_candidate: Dictionary = raw_market_buy_offer
		if bool(market_buy_candidate.get("is_special", false)):
			market_buy_offer = market_buy_candidate
	var market_buy_id := String(market_buy_offer.get("item_id", ""))
	var market_buy_price := int(market_buy_offer.get("price_rp", 0))
	var market_buy := PasarPagi.buy_offer(market_save, "ibu_tini", market_buy_id)
	_assert_true(bool(market_buy.get("ok", false)), "A market purchase succeeds with enough balance and stock")
	_assert_eq(int(market_buy.get("price_rp", -1)), market_buy_price, "Purchase charges the daily special price")
	var market_after_one: Dictionary = market_buy["save"]
	_assert_eq(int(market_after_one["balance_rp"]), 100000 - market_buy_price, "Purchase deducts rupiah from the saved balance")
	_assert_eq(int(market_after_one["energy"]), 10 + int(market_buy_offer.get("energy_gain", 0)), "Market food restores energy immediately")
	_assert_eq(int(market_after_one["mood"]), 10 + int(market_buy_offer.get("mood_gain", 0)), "Market food restores mood immediately")
	_assert_eq(int(market_after_one["market_day"]), 4, "Market purchases are tagged with the current day")
	var market_stock_left := -1
	for raw_market_stock_offer in PasarPagi.get_offers(4, market_after_one, "ibu_tini"):
		var market_stock_offer: Dictionary = raw_market_stock_offer
		if String(market_stock_offer.get("item_id", "")) == market_buy_id:
			market_stock_left = int(market_stock_offer.get("stock_left", -1))
	_assert_eq(market_stock_left, 1, "Buying one portion reduces that menu's stock by one")
	var market_buy_second := PasarPagi.buy_offer(market_after_one, "ibu_tini", market_buy_id)
	_assert_true(bool(market_buy_second.get("ok", false)), "The second portion in stock can be bought")
	var market_buy_third := PasarPagi.buy_offer(market_buy_second["save"], "ibu_tini", market_buy_id)
	_assert_true(not bool(market_buy_third.get("ok", true)) and String(market_buy_third.get("reason", "")) == "sold_out", "A menu sells out after its two daily portions")
	var market_next_day: Dictionary = (market_buy_second["save"] as Dictionary).duplicate(true)
	market_next_day["day"] = 5
	var market_reset_stock := -1
	for raw_market_reset_offer in PasarPagi.get_offers(5, market_next_day, "ibu_tini"):
		var market_reset_offer: Dictionary = raw_market_reset_offer
		if String(market_reset_offer.get("item_id", "")) == market_buy_id:
			market_reset_stock = int(market_reset_offer.get("stock_left", -1))
	_assert_eq(market_reset_stock, 2, "Next day resets that stall's stock to two")

	var market_poor := market_save.duplicate(true)
	market_poor["balance_rp"] = 0
	var market_poor_res := PasarPagi.buy_offer(market_poor, "ibu_tini", market_buy_id)
	_assert_true(not bool(market_poor_res.get("ok", true)) and String(market_poor_res.get("reason", "")) == "insufficient_funds" and int(market_poor_res["save"]["balance_rp"]) == 0, "A market purchase fails cleanly without enough balance")
	var market_unknown_vendor := PasarPagi.buy_offer(market_save, "not_a_vendor", market_buy_id)
	var market_unknown_item := PasarPagi.buy_offer(market_save, "ibu_tini", "nasi_ayam")
	_assert_true(String(market_unknown_vendor.get("reason", "")) == "unknown_vendor" and String(market_unknown_item.get("reason", "")) == "unknown_item", "Unknown stalls and menus are rejected")
	var market_full := market_save.duplicate(true)
	market_full["day"] = 6
	market_full["energy"] = Progression.get_max_energy(market_full)
	market_full["mood"] = 100
	var market_full_res := PasarPagi.buy_offer(market_full, "ibu_tini", "teh_hangat")
	_assert_true(bool(market_full_res.get("ok", false)) and int(market_full_res["save"]["energy"]) == Progression.get_max_energy(market_full) and int(market_full_res["save"]["mood"]) == 100, "Market gains clamp at max energy and 100 mood")

	var market_rt_save := Progression.create_player_save()
	market_rt_save["day"] = 4
	market_rt_save["market_day"] = 4
	market_rt_save["market_purchases"] = {"ibu_tini:teh_hangat": 2, "bad": 9, "x:y": "3", "a:b": 9}
	var market_rt := SaveStore.deserialize(SaveStore.serialize(market_rt_save))
	_assert_eq(int(market_rt.get("market_day", 0)), 4, "SaveStore preserves the market day")
	_assert_eq(int((market_rt.get("market_purchases", {}) as Dictionary).get("ibu_tini:teh_hangat", 0)), 2, "SaveStore preserves valid market purchases")
	_assert_true(not (market_rt.get("market_purchases", {}) as Dictionary).has("bad") and not (market_rt.get("market_purchases", {}) as Dictionary).has("x:y") and int((market_rt.get("market_purchases", {}) as Dictionary).get("a:b", 0)) == 2, "SaveStore drops malformed market rows and clamps stock counts")
	var market_stale := market_rt_save.duplicate(true)
	market_stale["day"] = 5
	var market_stale_rt := SaveStore.deserialize(SaveStore.serialize(market_stale))
	_assert_true((market_stale_rt.get("market_purchases", {}) as Dictionary).is_empty(), "SaveStore clears yesterday's market stock on load")

	var market_map_nodes := ArtPortraits.get_map_destinations(Progression.create_player_save(), "market")
	var market_map_found := false
	var market_map_active := false
	for raw_market_map_node in market_map_nodes:
		var market_map_node: Dictionary = raw_market_map_node
		if String(market_map_node.get("action", "")) == "market":
			market_map_found = true
			market_map_active = bool(market_map_node.get("active", false))
	_assert_true(market_map_found and market_map_active, "The neighborhood map lists Pasar Pagi as a travel destination and marks it active")

	var market_board := MarketBoardScene.new()
	root.add_child(market_board)
	var market_board_save := Progression.create_player_save()
	market_board_save["balance_rp"] = 100000
	market_board_save["day"] = 1
	market_board.setup(1, market_board_save, "id")
	await process_frame
	var market_buttons: Array = market_board.find_children("*", "Button", true, false)
	_assert_eq(market_buttons.size(), 12, "Market board renders one buy button per offer across all stalls")
	var market_meta_ok := true
	for raw_market_button in market_buttons:
		var market_button: Button = raw_market_button
		market_meta_ok = market_meta_ok and market_button.has_meta("market_vendor") and market_button.has_meta("market_item") and not market_button.disabled
	_assert_true(market_meta_ok, "Every market offer is an enabled, item-tagged buy button when the player can afford it")
	var market_buy_calls: Array = []
	market_board.buy_requested.connect(func(market_v: String, market_i: String): market_buy_calls.append([market_v, market_i]))
	var market_click_btn: Button = null
	for raw_market_button2 in market_buttons:
		var market_button2: Button = raw_market_button2
		if String(market_button2.get_meta("market_item", "")) == market_buy_id and String(market_button2.get_meta("market_vendor", "")) == "ibu_tini":
			market_click_btn = market_button2
			break
	_assert_true(market_click_btn != null, "Market board includes the special menu's buy button")
	if market_click_btn != null:
		market_click_btn.emit_signal("pressed")
	_assert_true(market_buy_calls.size() == 1 and String((market_buy_calls[0] as Array)[0]) == "ibu_tini" and String((market_buy_calls[0] as Array)[1]) == market_buy_id, "Pressing a market offer emits the vendor and item for purchase")
	market_board.setup(1, market_board_save, "en", "ibu_tini")
	await process_frame
	var market_en_rupiah_ok := true
	var market_en_rupiah_found := false
	for raw_market_en_button in market_board.find_children("*", "Button", true, false):
		var market_en_button: Button = raw_market_en_button
		market_en_rupiah_found = market_en_rupiah_found or ("Rp" in market_en_button.text)
		market_en_rupiah_ok = market_en_rupiah_ok and not ("$0" in market_en_button.text) and not market_en_button.text.begins_with("Buy · $")
	_assert_true(market_en_rupiah_ok and market_en_rupiah_found, "English market board keeps exact rupiah prices instead of rounding cheap items to $0")
	market_board.setup(1, market_board_save, "en", "bang_ojek")
	await process_frame
	_assert_eq(market_board.find_children("*", "Button", true, false).size(), 3, "A focused stall board shows only that vendor's three menus")
	var market_broke := Progression.create_player_save()
	market_broke["day"] = 1
	market_board.setup(1, market_broke, "id", "ibu_tini")
	await process_frame
	var market_broke_all_disabled := true
	for raw_market_button3 in market_board.find_children("*", "Button", true, false):
		market_broke_all_disabled = market_broke_all_disabled and (raw_market_button3 as Button).disabled
	_assert_true(market_broke_all_disabled, "Market buy buttons disable when the player cannot afford a menu")
	root.remove_child(market_board)
	market_board.queue_free()
	await process_frame

	var market_stage_parent := Node3D.new()
	root.add_child(market_stage_parent)
	var market_stage: Node3D = MarketStageScene.build(market_stage_parent)
	var market_stage_meshes: Array = market_stage.find_children("*", "MeshInstance3D", true, false)
	var market_stage_labels: Array = market_stage.find_children("*", "Label3D", true, false)
	var market_stage_lights: Array = market_stage.find_children("*", "OmniLight3D", true, false)
	_assert_true(market_stage.name == "PasarPagiStalls" and market_stage_meshes.size() >= 60, "Market stage builds real stall geometry, goods and bunting for all four vendors")
	_assert_true(market_stage_labels.size() == 5 and market_stage_lights.size() == 3, "Market stage adds four stall signs, a Pasar Pagi banner and three warm lights")
	market_stage_parent.queue_free()
	await process_frame

	var save_store_src := FileAccess.get_file_as_string("res://src/core/save_store.gd")
	var progression_src := FileAccess.get_file_as_string("res://src/core/progression.gd")
	_assert_true("func _enter_market_mode" in mg_src and "_world_mode = \"market\"" in mg_src and "MarketStage.build(stage_root)" in mg_src, "Main game enters a real market mode and builds its stalls on the walkable stage")
	_assert_true("_spawn_portal(\"enter_market\"" in mg_src and "_spawn_portal(\"exit_market\"" in mg_src and "PasarPagi.STREET_PORTAL_POS" in mg_src, "The street links to the market and the market returns to the street")
	_assert_true("func _open_market_modal" in mg_src and "func _buy_market_offer" in mg_src and "MarketBoardScene.new()" in mg_src and "board.buy_requested.connect(_buy_market_offer)" in mg_src, "Market stalls open the drawn market board and route purchases through the pure core")
	_assert_true("PasarPagi.buy_offer" in mg_src and "market_purchases" in save_store_src and "market_purchases" in progression_src and "market_day" in progression_src, "Market stock persists through the save schema and sanitizer")
	_assert_true("PasarPagi.SCENE" in mg_src and "\"market\"" in mg_src and "else _world_mode" in mg_src, "Market mode reuses the outdoor stage/view path without replacing the existing game modes")
	# 101. Balai Warga: fifth walkable area, daily notice and community-fund upgrades
	_assert_true(ResourceLoader.exists(String(BalaiWarga.SCENE)), "Balai Warga reuses a real interior stage")
	_assert_true(BalaiWarga.WALK_RECT.has_point(Vector2(BalaiWarga.PLAYER_SPAWN.x, BalaiWarga.PLAYER_SPAWN.z)) and BalaiWarga.WALK_RECT.has_point(Vector2(BalaiWarga.BOARD_PORTAL_POS.x, BalaiWarga.BOARD_PORTAL_POS.z)) and BalaiWarga.WALK_RECT.has_point(Vector2(BalaiWarga.FUND_PORTAL_POS.x, BalaiWarga.FUND_PORTAL_POS.z)), "Hall spawn, noticeboard and fund portals sit inside the hall walk bounds")
	var hall_street_entry_ok := true
	for hall_street_tier in ["kamar_kos", "kampung", "perumahan_36", "perumahan_45", "cluster_elite"]:
		var hall_street_cfg2: Dictionary = NpcRoster.get_street_config(String(hall_street_tier))
		var hall_street_wrect: Rect2 = hall_street_cfg2.get("walk_rect", Rect2())
		hall_street_entry_ok = hall_street_entry_ok and hall_street_wrect.has_point(Vector2(BalaiWarga.STREET_PORTAL_POS.x, BalaiWarga.STREET_PORTAL_POS.z))
	_assert_true(hall_street_entry_ok and BalaiWarga.NOTICES.size() >= 8, "Hall entry sits in every street walk lane and provides a rotating notice set")
	var hall_npcs: Array = BalaiWarga.get_hall_npcs()
	_assert_eq(hall_npcs.size(), 2, "Balai Warga has two named hall stewards")
	var hall_npcs_ok := true
	for raw_hall_npc in hall_npcs:
		var hall_npc: Dictionary = raw_hall_npc
		var hall_npc_pos: Vector3 = hall_npc.get("pos", Vector3.ZERO)
		hall_npcs_ok = hall_npcs_ok and ResourceLoader.exists(String(hall_npc.get("model_path", ""))) and String(hall_npc.get("label_id", "")) != "" and String(hall_npc.get("label_en", "")) != "" and BalaiWarga.WALK_RECT.has_point(Vector2(hall_npc_pos.x, hall_npc_pos.z))
	_assert_true(hall_npcs_ok, "Every hall steward has a model and a reachable place inside the hall")

	var hall_notice_titles: Array = []
	var hall_notice_bodies_ok := true
	for hall_day in range(1, 10):
		var hall_notice: Dictionary = BalaiWarga.get_notice(hall_day)
		var hall_title := String(hall_notice.get("title_en", ""))
		if hall_day <= 8:
			hall_notice_titles.append(hall_title)
		hall_notice_bodies_ok = hall_notice_bodies_ok and hall_title != "" and String(hall_notice.get("title_id", "")) != "" and String(hall_notice.get("body_id", "")) != "" and String(hall_notice.get("body_en", "")) != ""
	_assert_true(hall_notice_bodies_ok, "Every hall notice has bilingual title and body copy")
	var hall_notice_unique := {}
	for hall_t in hall_notice_titles:
		hall_notice_unique[hall_t] = true
	_assert_eq(hall_notice_unique.size(), 8, "Community notices run as eight distinct bilingual stories")
	_assert_eq(String(BalaiWarga.get_notice(9).get("title_en", "")), String(BalaiWarga.get_notice(1).get("title_en", "")), "Hall notices loop after eight days")

	_assert_eq(BalaiWarga.TIERS.size(), 3, "Balai Warga has three community-fund tiers")
	var hall_tier_ok := true
	var hall_last_threshold := 0
	for raw_hall_tier in BalaiWarga.TIERS:
		var hall_tier: Dictionary = raw_hall_tier
		hall_tier_ok = hall_tier_ok and int(hall_tier.get("threshold_rp", 0)) > hall_last_threshold and int(hall_tier.get("threshold_rp", 0)) <= BalaiWarga.FUND_GOAL_RP and String(hall_tier.get("label_id", "")) != "" and String(hall_tier.get("label_en", "")) != "" and String(hall_tier.get("desc_id", "")) != "" and String(hall_tier.get("desc_en", "")) != "" and int(hall_tier.get("xp", 0)) > 0
		hall_last_threshold = int(hall_tier.get("threshold_rp", 0))
	_assert_true(hall_tier_ok and hall_last_threshold == BalaiWarga.FUND_GOAL_RP, "Hall tiers rise to the full fund goal and carry bilingual copy and XP rewards")
	_assert_eq(BalaiWarga.level_for_fund(0), 0, "An empty fund starts at tier zero")
	_assert_eq(BalaiWarga.level_for_fund(39999), 0, "Tier one waits for its threshold")
	_assert_eq(BalaiWarga.level_for_fund(40000), 1, "Tier one opens at 40,000 rupiah")
	_assert_eq(BalaiWarga.level_for_fund(119999), 1, "Tier two waits for its threshold")
	_assert_eq(BalaiWarga.level_for_fund(120000), 2, "Tier two opens at 120,000 rupiah")
	_assert_eq(BalaiWarga.level_for_fund(249999), 2, "Tier three waits for its threshold")
	_assert_eq(BalaiWarga.level_for_fund(250000), 3, "Tier three opens at 250,000 rupiah")
	_assert_true(not BalaiWarga.next_tier(240000).is_empty() and BalaiWarga.next_tier(250000).is_empty() and BalaiWarga.remaining_rp(240000) == 10000, "Next-tier and remaining-fund helpers match the tier table")

	var hall_read_save := Progression.create_player_save()
	hall_read_save["day"] = 1
	hall_read_save["mood"] = 65
	hall_read_save["xp"] = 0
	var hall_read_once := BalaiWarga.claim_notice(hall_read_save, 1)
	_assert_true(bool(hall_read_once.get("ok", false)), "The hall notice can be read once")
	var hall_read_after: Dictionary = hall_read_once["save"]
	_assert_true(int(hall_read_after["community_notice_day"]) == 1 and int(hall_read_after["xp"]) == BalaiWarga.NOTICE_XP_GAIN and int(hall_read_after["mood"]) == 65 + BalaiWarga.NOTICE_MOOD_GAIN, "Reading the notice grants its day marker, XP and mood")
	_assert_true(int(hall_read_save["community_notice_day"]) == 0 and int(hall_read_save["xp"]) == 0, "Reading a notice does not mutate the caller's save")
	var hall_read_again := BalaiWarga.claim_notice(hall_read_after, 1)
	_assert_true(not bool(hall_read_again.get("ok", true)) and String(hall_read_again.get("reason", "")) == "already_read", "The same day's notice cannot be claimed twice")
	var hall_read_next := BalaiWarga.claim_notice(hall_read_after, 2)
	_assert_true(bool(hall_read_next.get("ok", false)) and int(hall_read_next["save"]["community_notice_day"]) == 2 and int(hall_read_next["save"]["xp"]) == BalaiWarga.NOTICE_XP_GAIN * 2, "A new day enables a fresh notice read")
	var hall_read_cap := hall_read_save.duplicate(true)
	hall_read_cap["mood"] = 100
	var hall_read_cap_res := BalaiWarga.claim_notice(hall_read_cap, 1)
	_assert_true(bool(hall_read_cap_res.get("ok", false)) and int(hall_read_cap_res["save"]["mood"]) == 100 and int(hall_read_cap_res.get("mood_after", 0)) == 100, "Notice mood gain clamps at 100")
	var hall_read_rollback := BalaiWarga.claim_notice(hall_read_after, 0)
	_assert_true(not bool(hall_read_rollback.get("ok", true)) and String(hall_read_rollback.get("reason", "")) == "already_read", "A backwards day cannot reclaim the same notice")

	var hall_fund_save := Progression.create_player_save()
	hall_fund_save["day"] = 1
	hall_fund_save["balance_rp"] = 100000
	hall_fund_save["mood"] = 60
	hall_fund_save["xp"] = 0
	var hall_donate_one := BalaiWarga.donate(hall_fund_save, 5000, 1)
	_assert_true(bool(hall_donate_one.get("ok", false)), "A first community contribution succeeds")
	var hall_donate_after: Dictionary = hall_donate_one["save"]
	_assert_true(int(hall_donate_after["balance_rp"]) == 95000 and int(hall_donate_after["community_fund_rp"]) == 5000 and int(hall_donate_after["community_donated_day"]) == 1, "Contribution deducts balance and records the daily fund gift")
	_assert_true(int(hall_donate_one.get("xp_gain", -1)) == 0 and int(hall_donate_after["mood"]) == 60 + BalaiWarga.DONATION_MOOD_GAIN and int(hall_donate_after["community_tier_awarded"]) == 0, "A sub-threshold gift grants mood but no tier XP")
	var hall_donate_again := BalaiWarga.donate(hall_donate_after, 5000, 1)
	_assert_true(not bool(hall_donate_again.get("ok", true)) and String(hall_donate_again.get("reason", "")) == "already_donated", "Contributions are limited to once per day")
	var hall_donate_next := BalaiWarga.donate(hall_donate_after, 25000, 2)
	_assert_true(bool(hall_donate_next.get("ok", false)) and int(hall_donate_next["save"]["community_fund_rp"]) == 30000 and int(hall_donate_next.get("tier_after", -1)) == 0, "The next day allows another contribution")

	var hall_cross_save := Progression.create_player_save()
	hall_cross_save["day"] = 3
	hall_cross_save["balance_rp"] = 100000
	hall_cross_save["mood"] = 60
	hall_cross_save["xp"] = 0
	hall_cross_save["community_fund_rp"] = 30000
	var hall_cross := BalaiWarga.donate(hall_cross_save, 25000, 3)
	_assert_true(bool(hall_cross.get("ok", false)) and int(hall_cross.get("tier_before", -1)) == 0 and int(hall_cross.get("tier_after", -1)) == 1 and bool(hall_cross.get("tier_unlocked", false)), "A contribution can unlock a hall tier")
	_assert_true(int(hall_cross.get("xp_gain", 0)) == int(BalaiWarga.TIERS[0]["xp"]) and int(hall_cross["save"]["community_tier_awarded"]) == 1 and int(hall_cross["save"]["community_fund_rp"]) == 55000, "Tier one grants its XP once and records the award")
	var hall_no_double := BalaiWarga.donate(hall_cross["save"], 25000, 4)
	_assert_true(bool(hall_no_double.get("ok", false)) and int(hall_no_double.get("xp_gain", -1)) == 0 and int(hall_no_double["save"]["community_fund_rp"]) == 80000, "A later contribution in the same tier does not repeat its XP reward")

	var hall_tier_two_save: Dictionary = (hall_no_double["save"] as Dictionary).duplicate(true)
	hall_tier_two_save["day"] = 5
	hall_tier_two_save["balance_rp"] = 100000
	hall_tier_two_save["community_fund_rp"] = 100000
	var hall_tier_two := BalaiWarga.donate(hall_tier_two_save, 25000, 5)
	_assert_true(bool(hall_tier_two.get("ok", false)) and int(hall_tier_two.get("tier_after", 0)) == 2 and int(hall_tier_two.get("xp_gain", 0)) == int(BalaiWarga.TIERS[1]["xp"]), "Tier two grants its own XP reward")
	var hall_tier_three_save: Dictionary = (hall_tier_two["save"] as Dictionary).duplicate(true)
	hall_tier_three_save["day"] = 6
	hall_tier_three_save["balance_rp"] = 100000
	hall_tier_three_save["community_fund_rp"] = 225000
	var hall_tier_three := BalaiWarga.donate(hall_tier_three_save, 25000, 6)
	_assert_true(bool(hall_tier_three.get("ok", false)) and int(hall_tier_three.get("tier_after", 0)) == 3 and bool(hall_tier_three.get("fund_complete", false)) and int(hall_tier_three.get("xp_gain", 0)) == int(BalaiWarga.TIERS[2]["xp"]), "Tier three completes the fund and grants its XP")
	var hall_complete_more := BalaiWarga.donate(hall_tier_three["save"], 5000, 7)
	_assert_true(not bool(hall_complete_more.get("ok", true)) and String(hall_complete_more.get("reason", "")) == "fund_complete", "A completed fund rejects further contributions")
	var hall_remaining_save: Dictionary = hall_cross_save.duplicate(true)
	hall_remaining_save["day"] = 8
	hall_remaining_save["community_fund_rp"] = 245000
	hall_remaining_save["community_tier_awarded"] = 2
	var hall_over_remaining := BalaiWarga.donate(hall_remaining_save, 10000, 8)
	_assert_true(not bool(hall_over_remaining.get("ok", true)) and String(hall_over_remaining.get("reason", "")) == "amount_exceeds_remaining", "A gift larger than the remaining target is rejected")
	var hall_exact_remaining := BalaiWarga.donate(hall_remaining_save, 5000, 8)
	_assert_true(bool(hall_exact_remaining.get("ok", false)) and int(hall_exact_remaining["save"]["community_fund_rp"]) == BalaiWarga.FUND_GOAL_RP and bool(hall_exact_remaining.get("fund_complete", false)), "An exact remaining contribution completes the fund")

	var hall_poor_save: Dictionary = hall_fund_save.duplicate(true)
	hall_poor_save["balance_rp"] = 4000
	var hall_poor := BalaiWarga.donate(hall_poor_save, 5000, 9)
	_assert_true(not bool(hall_poor.get("ok", true)) and String(hall_poor.get("reason", "")) == "insufficient_funds" and int(hall_poor["save"]["balance_rp"]) == 4000 and int(hall_poor["save"]["community_fund_rp"]) == 0, "Insufficient balance leaves the hall fund untouched")
	var hall_unknown_amount := BalaiWarga.donate(hall_fund_save, 12345, 1)
	_assert_true(not bool(hall_unknown_amount.get("ok", true)) and String(hall_unknown_amount.get("reason", "")) == "unknown_amount", "Unknown contribution amounts are rejected")
	var hall_mood_cap: Dictionary = hall_fund_save.duplicate(true)
	hall_mood_cap["mood"] = 100
	var hall_mood_cap_res := BalaiWarga.donate(hall_mood_cap, 5000, 1)
	_assert_true(bool(hall_mood_cap_res.get("ok", false)) and int(hall_mood_cap_res["save"]["mood"]) == 100, "Contribution mood gain clamps at 100")

	var hall_sv := Progression.create_player_save()
	_assert_true("community_fund_rp" in hall_sv and "community_donated_day" in hall_sv and "community_notice_day" in hall_sv and "community_tier_awarded" in hall_sv, "New saves include the hall community fields")
	hall_sv["community_fund_rp"] = 999999
	hall_sv["community_donated_day"] = 7
	hall_sv["community_notice_day"] = 6
	hall_sv["community_tier_awarded"] = 99
	var hall_rt := SaveStore.deserialize(SaveStore.serialize(hall_sv))
	_assert_true(int(hall_rt.get("community_fund_rp", 0)) == BalaiWarga.FUND_GOAL_RP and int(hall_rt.get("community_tier_awarded", 0)) == 3 and int(hall_rt.get("community_donated_day", 0)) == 7 and int(hall_rt.get("community_notice_day", 0)) == 6, "SaveStore clamps the hall fund and tier while preserving daily markers")
	var hall_bad_sv: Dictionary = hall_sv.duplicate(true)
	hall_bad_sv["community_donated_day"] = "bad"
	hall_bad_sv["community_notice_day"] = -5
	var hall_bad_rt := SaveStore.deserialize(SaveStore.serialize(hall_bad_sv))
	_assert_true(int(hall_bad_rt.get("community_donated_day", -1)) == 0 and int(hall_bad_rt.get("community_notice_day", -1)) == 0, "SaveStore rejects malformed community day markers")

	var hall_map := ArtPortraits.get_map_destinations(Progression.create_player_save(), "hall")
	var hall_map_found := false
	var hall_map_active := false
	for raw_hall_map_node in hall_map:
		var hall_map_node: Dictionary = raw_hall_map_node
		if String(hall_map_node.get("action", "")) == "hall":
			hall_map_found = true
			hall_map_active = bool(hall_map_node.get("active", false))
	_assert_true(hall_map_found and hall_map_active, "The neighborhood map lists Balai Warga and marks the hall active")

	var hall_board := BalaiBoardScene.new()
	root.add_child(hall_board)
	var hall_board_save := Progression.create_player_save()
	hall_board_save["day"] = 1
	hall_board_save["balance_rp"] = 100000
	hall_board.setup(1, hall_board_save, "id")
	await process_frame
	var hall_buttons: Array = hall_board.find_children("*", "Button", true, false)
	_assert_eq(hall_buttons.size(), 4, "Hall board renders one notice button and three contribution buttons")
	var hall_notice_btn: Button = null
	var hall_donation_buttons := 0
	for raw_hall_btn in hall_buttons:
		var hall_btn: Button = raw_hall_btn
		if String(hall_btn.get_meta("hall_action", "")) == "notice":
			hall_notice_btn = hall_btn
		if hall_btn.has_meta("hall_amount"):
			hall_donation_buttons += 1
	_assert_true(hall_donation_buttons == 3 and hall_notice_btn != null and not hall_notice_btn.disabled, "Hall board wires the notice claim and all three contribution amounts")
	var hall_notice_calls: Array = []
	var hall_donate_calls: Array = []
	hall_board.notice_claim_requested.connect(func(): hall_notice_calls.append(true))
	hall_board.donate_requested.connect(func(hall_amount: int): hall_donate_calls.append(hall_amount))
	if hall_notice_btn != null:
		hall_notice_btn.emit_signal("pressed")
	_assert_eq(hall_notice_calls.size(), 1, "Pressing the notice button requests its daily claim")
	var hall_five_btn: Button = null
	for raw_hall_btn2 in hall_buttons:
		var hall_btn2: Button = raw_hall_btn2
		if hall_btn2.has_meta("hall_amount") and int(hall_btn2.get_meta("hall_amount")) == 5000:
			hall_five_btn = hall_btn2
	_assert_true(hall_five_btn != null and not hall_five_btn.disabled, "The 5,000 rupiah contribution is enabled with a funded save")
	if hall_five_btn != null:
		hall_five_btn.emit_signal("pressed")
	_assert_true(hall_donate_calls.size() == 1 and int(hall_donate_calls[0]) == 5000, "Pressing a contribution button emits its exact amount")
	var hall_used_save: Dictionary = hall_board_save.duplicate(true)
	hall_used_save["community_notice_day"] = 1
	hall_used_save["community_donated_day"] = 1
	hall_board.setup(1, hall_used_save, "id")
	await process_frame
	var hall_used_disabled := true
	for raw_hall_btn3 in hall_board.find_children("*", "Button", true, false):
		var hall_btn3: Button = raw_hall_btn3
		hall_used_disabled = hall_used_disabled and hall_btn3.disabled
	_assert_true(hall_used_disabled, "All hall board buttons disable after the day's notice and contribution are used")
	var hall_complete_save: Dictionary = hall_board_save.duplicate(true)
	hall_complete_save["community_fund_rp"] = BalaiWarga.FUND_GOAL_RP
	hall_board.setup(1, hall_complete_save, "en")
	await process_frame
	var hall_complete_disabled := true
	var hall_en_rp := true
	for raw_hall_btn4 in hall_board.find_children("*", "Button", true, false):
		var hall_btn4: Button = raw_hall_btn4
		if hall_btn4.has_meta("hall_amount"):
			hall_complete_disabled = hall_complete_disabled and hall_btn4.disabled
		hall_en_rp = hall_en_rp and not ("$0" in hall_btn4.text) and not hall_btn4.text.begins_with("Contribute $")
	_assert_true(hall_complete_disabled and hall_en_rp, "A completed fund disables contributions and English mode keeps exact rupiah amounts")
	var hall_broke_save: Dictionary = hall_board_save.duplicate(true)
	hall_broke_save["balance_rp"] = 3000
	hall_board.setup(1, hall_broke_save, "en")
	await process_frame
	var hall_broke_disabled := true
	for raw_hall_btn5 in hall_board.find_children("*", "Button", true, false):
		var hall_btn5: Button = raw_hall_btn5
		if hall_btn5.has_meta("hall_amount"):
			hall_broke_disabled = hall_broke_disabled and hall_btn5.disabled
	_assert_true(hall_broke_disabled, "Contribution buttons disable when the balance is below every amount")
	root.remove_child(hall_board)
	hall_board.queue_free()
	await process_frame

	var hall_stage_parent := Node3D.new()
	root.add_child(hall_stage_parent)
	var hall_base_stage: Node3D = BalaiStageScene.build(hall_stage_parent, 0)
	var hall_base_meshes: Array = hall_base_stage.find_children("*", "MeshInstance3D", true, false)
	var hall_base_labels: Array = hall_base_stage.find_children("*", "Label3D", true, false)
	var hall_base_lights: Array = hall_base_stage.find_children("*", "OmniLight3D", true, false)
	_assert_true(hall_base_stage.name == "BalaiWargaProps" and hall_base_meshes.size() >= 30, "Balai Warga builds its banner, noticeboard and fund box from original geometry")
	_assert_true(hall_base_labels.size() == 3 and hall_base_lights.is_empty(), "The base hall has three local sign labels and no renovation lights")
	var hall_base_mesh_count := hall_base_meshes.size()
	hall_base_stage.queue_free()
	await process_frame
	var hall_tier1_stage: Node3D = BalaiStageScene.build(hall_stage_parent, 40000)
	var hall_tier1_meshes: Array = hall_tier1_stage.find_children("*", "MeshInstance3D", true, false)
	_assert_true(hall_tier1_meshes.size() > hall_base_mesh_count, "Tier one adds the neighborhood plants")
	hall_tier1_stage.queue_free()
	await process_frame
	var hall_tier2_stage: Node3D = BalaiStageScene.build(hall_stage_parent, 120000)
	var hall_tier2_labels: Array = hall_tier2_stage.find_children("*", "Label3D", true, false)
	var hall_tier2_has_reading := false
	for raw_hall_lbl in hall_tier2_labels:
		hall_tier2_has_reading = hall_tier2_has_reading or String((raw_hall_lbl as Label3D).text) == "POJOK BACA"
	_assert_true(hall_tier2_labels.size() == 4 and hall_tier2_has_reading, "Tier two adds the signed reading corner")
	hall_tier2_stage.queue_free()
	await process_frame
	var hall_tier3_stage: Node3D = BalaiStageScene.build(hall_stage_parent, 250000)
	var hall_tier3_labels: Array = hall_tier3_stage.find_children("*", "Label3D", true, false)
	var hall_tier3_lights: Array = hall_tier3_stage.find_children("*", "OmniLight3D", true, false)
	_assert_true(hall_tier3_labels.size() == 5 and hall_tier3_lights.size() == 2, "Tier three adds the renovation plaque and two warm string lights")
	hall_stage_parent.queue_free()
	await process_frame

	_assert_true("func _enter_hall_mode" in mg_src and "_world_mode = \"hall\"" in mg_src and "BalaiStage.build(stage_root" in mg_src, "Main game enters the hall as a real walkable mode and builds its community props")
	_assert_true("_spawn_portal(\"enter_hall\"" in mg_src and "_spawn_portal(\"papan_warga\"" in mg_src and "_spawn_portal(\"kotak_warga\"" in mg_src and "BalaiWarga.STREET_PORTAL_POS" in mg_src, "The street links to the hall and the hall exposes board and fund interactions")
	_assert_true("func _open_hall_modal" in mg_src and "func _claim_hall_notice" in mg_src and "func _donate_hall_fund" in mg_src and "BalaiBoardScene.new()" in mg_src and "BalaiWarga.claim_notice" in mg_src and "BalaiWarga.donate" in mg_src, "Hall board actions route through the pure community core")
	_assert_true("community_fund_rp" in save_store_src and "community_donated_day" in save_store_src and "community_notice_day" in save_store_src and "community_tier_awarded" in save_store_src and "community_fund_rp" in progression_src, "Hall fund and daily markers persist through the save schema and sanitizer")
	_assert_true("func _refresh_hall_props" in mg_src and "func _enter_hall_mode" in mg_src and "\"hall\"" in mg_src, "Hall contributions can refresh the built stage and the mode is wired into the game")
	# 102. Neighborhood seasons and ambient voices across the street, market and community hall
	var season_missing: Array = []
	var season_errors: Array = []
	var season_total_lines := 0
	for raw_neighbor_key in NeighborSmallTalk.LINES.keys():
		var neighbor_key := String(raw_neighbor_key)
		if not NeighborSmallTalk.SEASONAL_LINES.has(neighbor_key):
			season_missing.append(neighbor_key)
			continue
		var neighbor_season_lines: Array = NeighborSmallTalk.SEASONAL_LINES[neighbor_key]
		var seen_season_tags: Array = []
		var seen_season_keys: Array = []
		for raw_season_line in neighbor_season_lines:
			var neighbor_season_line: Dictionary = raw_season_line
			season_total_lines += 1
			var neighbor_season_tag := String(neighbor_season_line.get("tag", ""))
			var neighbor_season_key := String(neighbor_season_line.get("key", ""))
			if not (neighbor_season_tag in ["ramadhan", "lebaran"]) or String(neighbor_season_line.get("id", "")) == "" or String(neighbor_season_line.get("en", "")) == "" or seen_season_keys.has(neighbor_season_key):
				season_errors.append(neighbor_key + ":" + neighbor_season_key)
			seen_season_keys.append(neighbor_season_key)
			if not (neighbor_season_tag in seen_season_tags):
				seen_season_tags.append(neighbor_season_tag)
		for required_season in ["ramadhan", "lebaran"]:
			if not (required_season in seen_season_tags):
				season_errors.append(neighbor_key + ":missing:" + required_season)
	_assert_eq(season_missing.size(), 0, "Every street neighbor has seasonal small-talk coverage")
	_assert_eq(season_errors.size(), 0, "Seasonal neighbor lines are unique, bilingual and tagged for Ramadhan or Lebaran")
	_assert_eq(season_total_lines, 30, "Fifteen named neighbors each add Ramadhan and Lebaran lines")
	var seasonal_fallback_ok := NeighborSmallTalk.SEASONAL_FALLBACK_LINES.size() >= 2
	for raw_fallback_season in NeighborSmallTalk.SEASONAL_FALLBACK_LINES:
		var fallback_season_line: Dictionary = raw_fallback_season
		seasonal_fallback_ok = seasonal_fallback_ok and String(fallback_season_line.get("tag", "")) in ["ramadhan", "lebaran"] and String(fallback_season_line.get("id", "")) != "" and String(fallback_season_line.get("en", "")) != ""
	_assert_true(seasonal_fallback_ok, "Unknown neighbors have bilingual seasonal fallback lines")
	var seasonal_ramadhan_seen := false
	var seasonal_lebaran_seen := false
	var seasonal_leak := false
	for seasonal_seed in range(21):
		var picked_ramadhan: Dictionary = NeighborSmallTalk.pick_line("ibu_melati", 360, "cerah", seasonal_seed, "", "ramadhan")
		var picked_lebaran: Dictionary = NeighborSmallTalk.pick_line("ibu_melati", 360, "cerah", seasonal_seed, "", "lebaran")
		var picked_regular: Dictionary = NeighborSmallTalk.pick_line("ibu_melati", 360, "cerah", seasonal_seed, "", "biasa")
		if String(picked_ramadhan.get("tag", "")) == "ramadhan":
			seasonal_ramadhan_seen = true
		if String(picked_lebaran.get("tag", "")) == "lebaran":
			seasonal_lebaran_seen = true
		if String(picked_regular.get("tag", "")) in ["ramadhan", "lebaran"]:
			seasonal_leak = true
	_assert_true(seasonal_ramadhan_seen and seasonal_lebaran_seen and not seasonal_leak, "Seasonal picks include only their active seasonal lines")
	var seasonal_avoid_first: Dictionary = NeighborSmallTalk.pick_line("ibu_melati", 360, "cerah", 5, "", "ramadhan")
	var seasonal_avoid_next: Dictionary = NeighborSmallTalk.pick_line("ibu_melati", 360, "cerah", 5, String(seasonal_avoid_first.get("key", "")), "ramadhan")
	_assert_true(String(seasonal_avoid_next.get("key", "")) != String(seasonal_avoid_first.get("key", "")), "Seasonal selection still avoids the previous line")

	var market_ambient_total := 0
	var market_season_ambient_total := 0
	var market_ambient_ok := true
	for raw_amb_vendor in PasarPagi.VENDORS:
		var amb_vendor: Dictionary = raw_amb_vendor
		var amb_vendor_id := String(amb_vendor.get("id", ""))
		var amb_lines: Array = PasarPagi.AMBIENT_LINES.get(amb_vendor_id, [])
		market_ambient_total += amb_lines.size()
		var seen_amb_tags: Array = []
		var seen_amb_keys: Array = []
		for raw_amb_line in amb_lines:
			var amb_line: Dictionary = raw_amb_line
			var amb_tag := String(amb_line.get("tag", ""))
			var amb_key := String(amb_line.get("key", ""))
			market_ambient_ok = market_ambient_ok and amb_tag in ["morning", "day", "evening", "rain", "any"] and String(amb_line.get("id", "")) != "" and String(amb_line.get("en", "")) != "" and amb_key != "" and not (amb_key in seen_amb_keys)
			if not (amb_tag in seen_amb_tags):
				seen_amb_tags.append(amb_tag)
			seen_amb_keys.append(amb_key)
		for required_amb_tag in ["morning", "day", "evening", "rain", "any"]:
			if not (required_amb_tag in seen_amb_tags):
				market_ambient_ok = false
		var amb_season_lines: Array = PasarPagi.SEASONAL_AMBIENT.get(amb_vendor_id, [])
		market_season_ambient_total += amb_season_lines.size()
		for raw_amb_season in amb_season_lines:
			var amb_season_line: Dictionary = raw_amb_season
			market_ambient_ok = market_ambient_ok and String(amb_season_line.get("tag", "")) in ["ramadhan", "lebaran"] and String(amb_season_line.get("id", "")) != "" and String(amb_season_line.get("en", "")) != ""
	_assert_true(market_ambient_ok and market_ambient_total >= 20 and market_season_ambient_total >= 8, "Every market vendor has phase, weather and seasonal ambient calls")
	var market_special_offer: Dictionary = {}
	for raw_market_special_offer in PasarPagi.get_offers(1, {}, "ibu_tini"):
		var special_candidate: Dictionary = raw_market_special_offer
		if bool(special_candidate.get("is_special", false)):
			market_special_offer = special_candidate
	var market_special_ambient_ok := false
	var market_rain_ambient_seen := false
	var market_phase_ok := true
	for market_amb_seed in range(21):
		var market_special_line: Dictionary = PasarPagi.ambient_line("ibu_tini", 1, 360, "cerah", "biasa", market_amb_seed, "")
		if String(market_special_line.get("key", "")).begins_with("amb_special_") and String(market_special_line.get("id", "")).contains(String(market_special_offer.get("label_id", ""))):
			market_special_ambient_ok = true
		market_phase_ok = market_phase_ok and String(market_special_line.get("tag", "")) in ["morning", "any"]
		var market_rain_line: Dictionary = PasarPagi.ambient_line("bang_ojek", 1, 1020, "hujan", "biasa", market_amb_seed, "")
		if String(market_rain_line.get("tag", "")) == "rain":
			market_rain_ambient_seen = true
	_assert_true(market_special_ambient_ok and market_phase_ok and market_rain_ambient_seen, "Market calls announce the real daily special, respect the time phase and open rain lines")
	var market_amb_ramadhan_seen := false
	var market_amb_lebaran_seen := false
	for market_amb_season_seed in range(21):
		var market_amb_ramadhan: Dictionary = PasarPagi.ambient_line("mbak_rina", 1, 720, "cerah", "ramadhan", market_amb_season_seed, "")
		var market_amb_lebaran: Dictionary = PasarPagi.ambient_line("mbak_rina", 1, 720, "cerah", "lebaran", market_amb_season_seed, "")
		market_amb_ramadhan_seen = market_amb_ramadhan_seen or String(market_amb_ramadhan.get("tag", "")) == "ramadhan"
		market_amb_lebaran_seen = market_amb_lebaran_seen or String(market_amb_lebaran.get("tag", "")) == "lebaran"
	_assert_true(market_amb_ramadhan_seen and market_amb_lebaran_seen, "Market seasonal calls surface Ramadhan and Lebaran lines")
	var market_amb_avoid_first: Dictionary = PasarPagi.ambient_line("ibu_tini", 1, 360, "cerah", "biasa", 0, "")
	var market_amb_avoid_next: Dictionary = PasarPagi.ambient_line("ibu_tini", 1, 360, "cerah", "biasa", 0, String(market_amb_avoid_first.get("key", "")))
	_assert_true(String(market_amb_avoid_next.get("key", "")) != String(market_amb_avoid_first.get("key", "")), "Market ambient calls avoid repeating the previous vendor line")
	_assert_true(PasarPagi.ambient_line("not_a_vendor", 1, 360).is_empty(), "Unknown market vendors have no ambient voice")

	var hall_ambient_total := 0
	var hall_season_ambient_total := 0
	var hall_ambient_ok := true
	for raw_hall_amb_npc in BalaiWarga.HALL_NPCS:
		var hall_amb_npc: Dictionary = raw_hall_amb_npc
		var hall_amb_id := String(hall_amb_npc.get("id", ""))
		var hall_amb_lines: Array = BalaiWarga.AMBIENT_LINES.get(hall_amb_id, [])
		hall_ambient_total += hall_amb_lines.size()
		var seen_hall_amb_tags: Array = []
		var seen_hall_amb_keys: Array = []
		for raw_hall_amb_line in hall_amb_lines:
			var hall_amb_line: Dictionary = raw_hall_amb_line
			var hall_amb_tag := String(hall_amb_line.get("tag", ""))
			var hall_amb_key := String(hall_amb_line.get("key", ""))
			hall_ambient_ok = hall_ambient_ok and hall_amb_tag in ["morning", "day", "evening", "rain", "any"] and String(hall_amb_line.get("id", "")) != "" and String(hall_amb_line.get("en", "")) != "" and hall_amb_key != "" and not (hall_amb_key in seen_hall_amb_keys)
			if not (hall_amb_tag in seen_hall_amb_tags):
				seen_hall_amb_tags.append(hall_amb_tag)
			seen_hall_amb_keys.append(hall_amb_key)
		for required_hall_amb_tag in ["morning", "day", "evening", "rain", "any"]:
			if not (required_hall_amb_tag in seen_hall_amb_tags):
				hall_ambient_ok = false
		var hall_amb_season_lines: Array = BalaiWarga.SEASONAL_AMBIENT.get(hall_amb_id, [])
		hall_season_ambient_total += hall_amb_season_lines.size()
		for raw_hall_amb_season in hall_amb_season_lines:
			var hall_amb_season_line: Dictionary = raw_hall_amb_season
			hall_ambient_ok = hall_ambient_ok and String(hall_amb_season_line.get("tag", "")) in ["ramadhan", "lebaran"] and String(hall_amb_season_line.get("id", "")) != "" and String(hall_amb_season_line.get("en", "")) != ""
	_assert_true(hall_ambient_ok and hall_ambient_total >= 10 and hall_season_ambient_total >= 4, "Both hall stewards have phase, weather and seasonal ambient calls")
	var hall_amb_notice: Dictionary = BalaiWarga.get_notice(1)
	var hall_amb_notice_seen := false
	var hall_amb_fund_seen := false
	var hall_amb_done_seen := false
	var hall_amb_ramadhan_seen := false
	var hall_amb_lebaran_seen := false
	for hall_amb_seed in range(21):
		var hall_amb_line: Dictionary = BalaiWarga.ambient_line("pak_rt", 1, 360, "cerah", "biasa", 0, hall_amb_seed, "")
		if String(hall_amb_line.get("key", "")) == "hall_notice" and String(hall_amb_line.get("id", "")).contains(String(hall_amb_notice.get("title_id", ""))):
			hall_amb_notice_seen = true
		if String(hall_amb_line.get("key", "")) == "hall_fund_next":
			hall_amb_fund_seen = true
		var hall_amb_done_line: Dictionary = BalaiWarga.ambient_line("ibu_melati", 1, 360, "cerah", "biasa", BalaiWarga.FUND_GOAL_RP, hall_amb_seed, "")
		if String(hall_amb_done_line.get("key", "")) == "hall_fund_done":
			hall_amb_done_seen = true
		var hall_amb_ramadhan: Dictionary = BalaiWarga.ambient_line("pak_rt", 1, 720, "cerah", "ramadhan", 0, hall_amb_seed, "")
		var hall_amb_lebaran: Dictionary = BalaiWarga.ambient_line("pak_rt", 1, 720, "cerah", "lebaran", 0, hall_amb_seed, "")
		hall_amb_ramadhan_seen = hall_amb_ramadhan_seen or String(hall_amb_ramadhan.get("tag", "")) == "ramadhan"
		hall_amb_lebaran_seen = hall_amb_lebaran_seen or String(hall_amb_lebaran.get("tag", "")) == "lebaran"
	_assert_true(hall_amb_notice_seen and hall_amb_fund_seen, "Hall stewards announce today's notice and the remaining community-fund target")
	_assert_true(hall_amb_done_seen, "Hall stewards announce a completed community fund")
	_assert_true(hall_amb_ramadhan_seen and hall_amb_lebaran_seen, "Hall seasonal calls surface Ramadhan and Lebaran lines")
	var hall_amb_avoid_first: Dictionary = BalaiWarga.ambient_line("ibu_melati", 1, 360, "cerah", "biasa", 0, 0, "")
	var hall_amb_avoid_next: Dictionary = BalaiWarga.ambient_line("ibu_melati", 1, 360, "cerah", "biasa", 0, 0, String(hall_amb_avoid_first.get("key", "")))
	_assert_true(String(hall_amb_avoid_next.get("key", "")) != String(hall_amb_avoid_first.get("key", "")), "Hall ambient calls avoid repeating the previous steward line")
	_assert_true(BalaiWarga.ambient_line("not_a_steward", 1, 360).is_empty(), "Unknown hall stewards have no ambient voice")

	_assert_true("PasarPagi.ambient_line" in mg_src and "BalaiWarga.ambient_line" in mg_src and "LifeRhythm.get_season(day)" in mg_src and "NeighborSmallTalk.pick_line(npc_id, minutes, _cur_weather, _small_talk_serial, avoid, season)" in mg_src, "Main game selects seasonal street, market and hall ambient voices")
	_assert_true("_world_mode != \"street\" and _world_mode != \"market\" and _world_mode != \"hall\" and _world_mode != \"warung\"" in mg_src and "(_world_mode == \"street\" or _world_mode == \"market\" or _world_mode == \"hall\" or _world_mode == \"warung\") and not ui_cover" in mg_src, "Ambient speech is scheduled in the street, market, community hall and warung")
	_assert_true(mg_src.count("_small_talk_cd = 4.0") >= 4, "Each walkable social area starts the ambient cooldown on entry")
	# 103. Taman Bibit: plant-water-harvest community garden with save-backed plots
	_assert_true(ResourceLoader.exists(String(TamanBibit.SCENE)), "Taman Bibit reuses a real outdoor stage")
	_assert_true(TamanBibit.WALK_RECT.has_point(Vector2(TamanBibit.PLAYER_SPAWN.x, TamanBibit.PLAYER_SPAWN.z)) and TamanBibit.WALK_RECT.has_point(Vector2(TamanBibit.BOARD_PORTAL_POS.x, TamanBibit.BOARD_PORTAL_POS.z)) and TamanBibit.WALK_RECT.has_point(Vector2(TamanBibit.EXIT_PORTAL_POS.x, TamanBibit.EXIT_PORTAL_POS.z)), "Garden spawn and portals sit inside the walkable lane")
	_assert_eq(TamanBibit.BEDS.size(), 4, "Taman Bibit has four raised beds")
	var garden_crop_ids: Array = []
	var garden_bed_ok := true
	for raw_garden_bed in TamanBibit.BEDS:
		var garden_bed: Dictionary = raw_garden_bed
		var garden_crop_id := String(garden_bed.get("crop_id", ""))
		garden_crop_ids.append(garden_crop_id)
		garden_bed_ok = garden_bed_ok and garden_crop_id != "" and String(garden_bed.get("label_id", "")) != "" and String(garden_bed.get("label_en", "")) != "" and int(garden_bed.get("seed_cost_rp", 0)) > 0 and int(garden_bed.get("water_need", 0)) >= 2 and int(garden_bed.get("harvest_rp", 0)) > int(garden_bed.get("seed_cost_rp", 0)) and int(garden_bed.get("xp", 0)) > 0 and int(garden_bed.get("mood_gain", 0)) > 0 and float(garden_bed.get("bed_x", 0.0)) >= TamanBibit.WALK_RECT.position.x and float(garden_bed.get("bed_x", 0.0)) <= TamanBibit.WALK_RECT.end.x and TamanBibit.BED_Z < TamanBibit.WALK_RECT.position.y
	_assert_true(garden_bed_ok, "Every garden bed has a viable crop with bilingual copy, profitable harvest and safe placement")
	var garden_unique_ids := {}
	for garden_crop_id2 in garden_crop_ids:
		garden_unique_ids[String(garden_crop_id2)] = true
	_assert_eq(garden_unique_ids.size(), 4, "Garden crops are distinct")

	var garden_save := Progression.create_player_save()
	garden_save["day"] = 1
	garden_save["balance_rp"] = 100000
	garden_save["mood"] = 60
	garden_save["xp"] = 0
	var garden_planted := TamanBibit.tend(garden_save, 0, 1)
	_assert_true(bool(garden_planted.get("ok", false)) and String(garden_planted.get("action", "")) == "planted", "An empty bed can be planted")
	var garden_planted_save: Dictionary = garden_planted["save"]
	_assert_true(int(garden_planted_save["balance_rp"]) == 100000 - int(TamanBibit.BEDS[0]["seed_cost_rp"]) and int(garden_planted.get("cost_rp", 0)) == int(TamanBibit.BEDS[0]["seed_cost_rp"]), "Planting deducts the crop's seed cost")
	_assert_true(String((garden_planted_save["garden_plots"] as Array)[0]["crop_id"]) == "kangkung" and int((garden_planted_save["garden_plots"] as Array)[0]["watered_day"]) == 1 and int((garden_planted_save["garden_plots"] as Array)[0]["water"]) == 0, "Planting resets water and blocks a second watering on the same day")
	var garden_planted_again := TamanBibit.tend(garden_planted_save, 0, 1)
	_assert_true(not bool(garden_planted_again.get("ok", true)) and String(garden_planted_again.get("reason", "")) == "already_watered", "A freshly planted bed cannot be watered again today")
	var garden_watered_day2 := TamanBibit.tend(garden_planted_save, 0, 2)
	_assert_true(bool(garden_watered_day2.get("ok", false)) and String(garden_watered_day2.get("action", "")) == "watered" and int(garden_watered_day2.get("water", 0)) == 1 and not bool(garden_watered_day2.get("ready", true)), "Watering once advances the crop's growth")
	var garden_watered_again := TamanBibit.tend(garden_watered_day2["save"], 0, 2)
	_assert_true(not bool(garden_watered_again.get("ok", true)) and String(garden_watered_again.get("reason", "")) == "already_watered", "A bed can only be watered once per day")
	var garden_ready_day3 := TamanBibit.tend(garden_watered_day2["save"], 0, 3)
	_assert_true(bool(garden_ready_day3.get("ok", false)) and int(garden_ready_day3.get("water", 0)) == 2 and bool(garden_ready_day3.get("ready", false)), "Kangkung becomes ready after two days of watering")
	var garden_harvest := TamanBibit.tend(garden_ready_day3["save"], 0, 3)
	_assert_true(bool(garden_harvest.get("ok", false)) and String(garden_harvest.get("action", "")) == "harvested", "A ready bed can be harvested")
	var garden_harvest_save: Dictionary = garden_harvest["save"]
	_assert_true(int(garden_harvest_save["balance_rp"]) == 100000 - int(TamanBibit.BEDS[0]["seed_cost_rp"]) + int(TamanBibit.BEDS[0]["harvest_rp"]) and int(garden_harvest.get("reward_rp", 0)) == int(TamanBibit.BEDS[0]["harvest_rp"]), "Harvest pays the crop's rupiah reward")
	_assert_true(int(garden_harvest.get("xp_gain", 0)) == int(TamanBibit.BEDS[0]["xp"]) and int(garden_harvest_save["xp"]) == int(TamanBibit.BEDS[0]["xp"]) and int(garden_harvest_save["mood"]) == 60 + int(TamanBibit.BEDS[0]["mood_gain"]), "Harvest grants crop XP and mood")
	_assert_true(String((garden_harvest_save["garden_plots"] as Array)[0]["crop_id"]) == "" and int((garden_harvest_save["garden_plots"] as Array)[0]["water"]) == 0 and int((garden_harvest_save["garden_plots"] as Array)[0]["watered_day"]) == 0, "Harvest clears the bed for replanting")
	var garden_cabai_plot := garden_planted_save.duplicate(true)
	garden_cabai_plot["garden_plots"][1] = {"crop_id": "cabai", "water": 2, "watered_day": 2}
	var garden_cabai_ready := TamanBibit.tend(garden_cabai_plot, 1, 3)
	_assert_true(bool(garden_cabai_ready.get("ok", false)) and int(garden_cabai_ready.get("water", 0)) == 3 and bool(garden_cabai_ready.get("ready", false)), "Chili requires three waterings to ripen")
	var garden_cabai_harvest := TamanBibit.tend(garden_cabai_ready["save"], 1, 3)
	_assert_true(bool(garden_cabai_harvest.get("ok", false)) and int(garden_cabai_harvest.get("reward_rp", 0)) == int(TamanBibit.BEDS[1]["harvest_rp"]) and int(garden_cabai_harvest.get("xp_gain", 0)) == int(TamanBibit.BEDS[1]["xp"]), "Each crop uses its own harvest reward and XP")

	var garden_poor := Progression.create_player_save()
	garden_poor["balance_rp"] = 500
	var garden_poor_res := TamanBibit.tend(garden_poor, 0, 1)
	_assert_true(not bool(garden_poor_res.get("ok", true)) and String(garden_poor_res.get("reason", "")) == "insufficient_funds" and int(garden_poor_res["save"]["balance_rp"]) == 500, "Planting fails cleanly without enough balance")
	var garden_invalid := TamanBibit.tend(garden_save, 4, 1)
	_assert_true(not bool(garden_invalid.get("ok", true)) and String(garden_invalid.get("reason", "")) == "invalid_plot", "Unknown garden beds are rejected")
	var garden_cap_save: Dictionary = (garden_ready_day3["save"] as Dictionary).duplicate(true)
	garden_cap_save["mood"] = 100
	var garden_cap_harvest := TamanBibit.tend(garden_cap_save, 0, 3)
	_assert_true(bool(garden_cap_harvest.get("ok", false)) and int(garden_cap_harvest["save"]["mood"]) == 100, "Harvest mood gain clamps at 100")

	var garden_default := Progression.create_player_save()
	_assert_true(garden_default.has("garden_plots") and (garden_default["garden_plots"] as Array).size() == 4, "New saves initialize four empty garden plots")
	garden_default["garden_plots"] = [
		{"crop_id": "kangkung", "water": 99, "watered_day": 3},
		{"crop_id": "tomat", "water": 2, "watered_day": 2},
		{"crop_id": "tomat", "water": 3, "watered_day": 1},
		"bad",
	]
	var garden_rt := SaveStore.deserialize(SaveStore.serialize(garden_default))
	_assert_true((garden_rt["garden_plots"] as Array).size() == 4 and String((garden_rt["garden_plots"] as Array)[0]["crop_id"]) == "kangkung" and int((garden_rt["garden_plots"] as Array)[0]["water"]) == 2, "SaveStore clamps garden water to the kangkung requirement")
	_assert_true(String((garden_rt["garden_plots"] as Array)[1]["crop_id"]) == "" and String((garden_rt["garden_plots"] as Array)[2]["crop_id"]) == "tomat" and String((garden_rt["garden_plots"] as Array)[3]["crop_id"]) == "", "SaveStore drops wrong-bed crops and pads malformed rows")

	var garden_map := ArtPortraits.get_map_destinations(Progression.create_player_save(), "garden")
	var garden_map_found := false
	var garden_map_active := false
	for raw_garden_node in garden_map:
		var garden_node: Dictionary = raw_garden_node
		if String(garden_node.get("action", "")) == "garden":
			garden_map_found = true
			garden_map_active = bool(garden_node.get("active", false))
	_assert_true(garden_map_found and garden_map_active, "The neighborhood map lists Taman Bibit and marks it active")

	var garden_board := TamanBibitBoardScene.new()
	root.add_child(garden_board)
	var garden_board_save := Progression.create_player_save()
	garden_board_save["day"] = 1
	garden_board_save["balance_rp"] = 100000
	garden_board.setup(1, garden_board_save, "id")
	await process_frame
	var garden_board_buttons: Array = garden_board.find_children("*", "Button", true, false)
	_assert_eq(garden_board_buttons.size(), 4, "Garden board shows one action per bed")
	var garden_plant_buttons_enabled := true
	for raw_garden_btn in garden_board_buttons:
		var garden_btn: Button = raw_garden_btn
		garden_plant_buttons_enabled = garden_plant_buttons_enabled and garden_btn.has_meta("garden_plot") and not garden_btn.disabled and String(garden_btn.get_meta("garden_action", "")) == "plant"
	_assert_true(garden_plant_buttons_enabled, "Empty beds with a funded save show enabled plant actions")
	var garden_board_calls: Array = []
	garden_board.tend_requested.connect(func(garden_plot_i: int): garden_board_calls.append(garden_plot_i))
	(garden_board_buttons[0] as Button).emit_signal("pressed")
	_assert_true(garden_board_calls.size() == 1 and int(garden_board_calls[0]) == 0, "Plant button emits its bed index")

	var garden_states_save := Progression.create_player_save()
	garden_states_save["day"] = 1
	garden_states_save["balance_rp"] = 100000
	garden_states_save["garden_plots"] = [
		{"crop_id": "kangkung", "water": 2, "watered_day": 1},
		{"crop_id": "cabai", "water": 1, "watered_day": 0},
		{"crop_id": "tomat", "water": 2, "watered_day": 1},
		{"crop_id": "", "water": 0, "watered_day": 0},
	]
	garden_board.setup(1, garden_states_save, "id")
	await process_frame
	var garden_state_buttons: Array = garden_board.find_children("*", "Button", true, false)
	var garden_actions := {}
	for raw_garden_state_btn in garden_state_buttons:
		var garden_state_btn: Button = raw_garden_state_btn
		garden_actions[int(garden_state_btn.get_meta("garden_plot"))] = {"action": String(garden_state_btn.get_meta("garden_action", "")), "text": garden_state_btn.text, "disabled": garden_state_btn.disabled}
	_assert_true(String(garden_actions[0]["action"]) == "harvest" and not bool(garden_actions[0]["disabled"]) and String(garden_actions[1]["action"]) == "water" and not bool(garden_actions[1]["disabled"]), "Garden board exposes harvest and water states")
	_assert_true(String(garden_actions[2]["action"]) == "already_watered" and bool(garden_actions[2]["disabled"]) and String(garden_actions[3]["action"]) == "plant" and String(garden_actions[0]["text"]).contains("Rp 5.000"), "Garden board disables a watered bed and shows exact harvest rupiah")
	garden_board.setup(1, garden_states_save, "en")
	await process_frame
	var garden_english_ok := true
	var garden_english_harvest := false
	for raw_garden_en_btn in garden_board.find_children("*", "Button", true, false):
		var garden_en_btn: Button = raw_garden_en_btn
		garden_english_ok = garden_english_ok and not ("$0" in garden_en_btn.text) and not garden_en_btn.text.begins_with("Plant $")
		if String(garden_en_btn.get_meta("garden_action", "")) == "harvest":
			garden_english_harvest = garden_en_btn.text.contains("Rp 5.000")
	_assert_true(garden_english_ok and garden_english_harvest, "English garden board keeps exact rupiah values")
	var garden_broke_save := Progression.create_player_save()
	garden_broke_save["balance_rp"] = 500
	garden_board.setup(1, garden_broke_save, "id")
	await process_frame
	var garden_broke_all_disabled := true
	for raw_garden_broke_btn in garden_board.find_children("*", "Button", true, false):
		garden_broke_all_disabled = garden_broke_all_disabled and (raw_garden_broke_btn as Button).disabled
	_assert_true(garden_broke_all_disabled, "Garden actions disable when the balance is below every seed cost")
	root.remove_child(garden_board)
	garden_board.queue_free()
	await process_frame

	var garden_stage_parent := Node3D.new()
	root.add_child(garden_stage_parent)
	var garden_empty_stage: Node3D = TamanBibitStageScene.build(garden_stage_parent, TamanBibit.get_plots(garden_board_save))
	var garden_empty_meshes: Array = garden_empty_stage.find_children("*", "MeshInstance3D", true, false)
	var garden_empty_labels: Array = garden_empty_stage.find_children("*", "Label3D", true, false)
	_assert_true(garden_empty_stage.name == "TamanBibitProps" and garden_empty_meshes.size() >= 45 and garden_empty_labels.size() == 5, "Garden stage builds the sign and four bed labels")
	var garden_empty_mesh_count := garden_empty_meshes.size()
	garden_empty_stage.queue_free()
	await process_frame
	var garden_planted_stage: Node3D = TamanBibitStageScene.build(garden_stage_parent, TamanBibit.get_plots(garden_states_save))
	var garden_planted_meshes: Array = garden_planted_stage.find_children("*", "MeshInstance3D", true, false)
	_assert_true(garden_planted_meshes.size() > garden_empty_mesh_count, "Planted garden beds add crop geometry")
	garden_stage_parent.queue_free()
	await process_frame

	_assert_true("func _enter_garden_mode" in mg_src and "_world_mode = \"garden\"" in mg_src and "TamanBibitStage.build(stage_root" in mg_src and "func _refresh_garden_props" in mg_src, "Main game enters a real garden mode and rebuilds its stage from plot state")
	_assert_true("_spawn_portal(\"exit_garden\"" in mg_src and "_spawn_portal(\"papan_taman\"" in mg_src and "func _open_garden_modal" in mg_src and "func _tend_garden_plot" in mg_src, "Garden portals open the board and return to the street")
	_assert_true("elif act == \"garden\" and not _in_shift" in mg_src and "elif act == \"garden\" and not _in_shift:\n\t\t\t\t_enter_garden_mode()" in mg_src and "TamanBibit.tend(_save" in mg_src and "TamanBibitBoardScene.new()" in mg_src, "Garden travel and plot actions route through the shared pure core")
	_assert_true("garden_plots" in save_store_src and "garden_plots" in progression_src and "func plot_state" in FileAccess.get_file_as_string("res://src/core/taman_bibit.gd"), "Garden plot state persists through the save schema and sanitizer")

	# 104. Seasonal community events and seasonal Balai Warga dressing
	_assert_true(SeasonalEvents.get_event(0).is_empty() and SeasonalEvents.get_event(9).is_empty() and SeasonalEvents.get_event(17).is_empty(), "Seasonal events stay off outside the Ramadhan and Lebaran window")
	var seasonal_offseason_empty := true
	for raw_offseason_day in range(1, 31):
		var offseason_day := int(raw_offseason_day)
		if offseason_day >= 10 and offseason_day <= 16:
			continue
		seasonal_offseason_empty = seasonal_offseason_empty and SeasonalEvents.get_event(offseason_day).is_empty()
	_assert_true(seasonal_offseason_empty, "No seasonal event is offered on ordinary calendar days")
	_assert_eq(SeasonalEvents.EVENTS.size(), 2, "The seasonal hall calendar has an iftar and a Lebaran open house")
	var seasonal_ids: Array = []
	var seasonal_copy_ok := true
	for raw_seasonal_id in SeasonalEvents.EVENTS.keys():
		var seasonal_id := String(raw_seasonal_id)
		seasonal_ids.append(seasonal_id)
		var seasonal_data: Dictionary = SeasonalEvents.get_event_by_id(seasonal_id)
		seasonal_copy_ok = seasonal_copy_ok and String(seasonal_data.get("id", "")) == seasonal_id and String(seasonal_data.get("season", "")) in ["ramadhan", "lebaran"]
		for seasonal_field in ["kicker_id", "kicker_en", "title_id", "title_en", "body_id", "body_en"]:
			seasonal_copy_ok = seasonal_copy_ok and String(seasonal_data.get(seasonal_field, "")) != ""
		seasonal_copy_ok = seasonal_copy_ok and int(seasonal_data.get("xp", 0)) > 0 and int(seasonal_data.get("mood", 0)) > 0 and int(seasonal_data.get("cost_rp", -1)) >= 0
	_assert_true(seasonal_copy_ok and seasonal_ids.size() == 2, "Every seasonal event has bilingual calendar copy, positive rewards and a valid cost")
	_assert_true(SeasonalEvents.get_event(10).get("id", "") == "iftar" and SeasonalEvents.get_event(15).get("id", "") == "iftar" and SeasonalEvents.get_event(16).get("id", "") == "lebaran_open_house", "Ramadhan days 10-15 offer iftar and Lebaran day 16 offers the open house")
	_assert_true(int(SeasonalEvents.get_event(11).get("cost_rp", -1)) == 5000 and int(SeasonalEvents.get_event(11).get("xp", 0)) == 10 and int(SeasonalEvents.get_event(11).get("mood", 0)) == 6, "The Ramadhan iftar has the documented Rp 5.000 cost and rewards")
	_assert_true(int(SeasonalEvents.get_event(16).get("cost_rp", -1)) == 0 and int(SeasonalEvents.get_event(16).get("xp", 0)) == 12 and int(SeasonalEvents.get_event(16).get("mood", 0)) == 10, "The Lebaran open house is free and carries its own rewards")
	_assert_true(SeasonalEvents.cost_text(5000) == "Rp 5.000" and SeasonalEvents.cost_text(0) == "Rp 0", "Seasonal costs display exact rupiah values")

	var season_save: Dictionary = Progression.create_player_save()
	season_save["day"] = 11
	season_save["balance_rp"] = 20000
	season_save["xp"] = 100
	season_save["mood"] = 90
	season_save["community_fund_rp"] = 15000
	var iftar_claim: Dictionary = SeasonalEvents.claim(season_save, 11)
	var iftar_after: Dictionary = iftar_claim.get("save", {})
	_assert_true(bool(iftar_claim.get("ok", false)) and String(iftar_claim.get("event_id", "")) == "iftar" and int(iftar_claim.get("cost_rp", -1)) == 5000 and int(iftar_claim.get("xp_gain", 0)) == 10, "Claiming the iftar returns its event, cost and XP reward")
	_assert_true(int(iftar_after.get("balance_rp", -1)) == 15000 and int(iftar_after.get("xp", 0)) == 110 and int(iftar_after.get("mood", 0)) == 96 and int(iftar_after.get("seasonal_event_day", 0)) == 11, "The iftar debits the balance, grants XP and mood, and records the day")
	_assert_eq(int(iftar_after.get("community_fund_rp", -1)), 15000, "The seasonal iftar meal never transfers money into Kas Warga")
	_assert_true(int(iftar_after.get("total_earnings_rp", -1)) == 0, "A paid seasonal event does not record spending as earnings")
	var iftar_again: Dictionary = SeasonalEvents.claim(iftar_after, 11)
	_assert_true(not bool(iftar_again.get("ok", true)) and String(iftar_again.get("reason", "")) == "already_claimed" and int(iftar_again["save"]["balance_rp"]) == 15000, "The same-day iftar cannot be claimed twice")
	var iftar_next: Dictionary = SeasonalEvents.claim(iftar_after, 12)
	_assert_true(bool(iftar_next.get("ok", false)) and int(iftar_next["save"]["balance_rp"]) == 10000 and int(iftar_next["save"]["xp"]) == 120 and int(iftar_next["save"]["mood"]) == 100 and int(iftar_next["save"]["seasonal_event_day"]) == 12, "A new Ramadhan day enables another iftar and clamps mood at 100")
	var iftar_rollback: Dictionary = SeasonalEvents.claim(iftar_next["save"], 11)
	_assert_true(not bool(iftar_rollback.get("ok", true)) and String(iftar_rollback.get("reason", "")) == "already_claimed", "A later claim marker blocks a same-day rollback claim")
	var iftar_poor_save: Dictionary = iftar_after.duplicate(true)
	iftar_poor_save["balance_rp"] = 4999
	iftar_poor_save["seasonal_event_day"] = 0
	var iftar_poor: Dictionary = SeasonalEvents.claim(iftar_poor_save, 13)
	_assert_true(not bool(iftar_poor.get("ok", true)) and String(iftar_poor.get("reason", "")) == "insufficient_funds" and int(iftar_poor["save"]["balance_rp"]) == 4999 and int(iftar_poor["save"]["seasonal_event_day"]) == 0, "An unaffordable iftar is rejected without changing balance or marker")
	var iftar_exact_save: Dictionary = iftar_after.duplicate(true)
	iftar_exact_save["balance_rp"] = 5000
	iftar_exact_save["seasonal_event_day"] = 0
	var iftar_exact: Dictionary = SeasonalEvents.claim(iftar_exact_save, 14)
	_assert_true(bool(iftar_exact.get("ok", false)) and int(iftar_exact["save"]["balance_rp"]) == 0, "An exact iftar balance is accepted")

	var lebaran_save: Dictionary = Progression.create_player_save()
	lebaran_save["day"] = 16
	lebaran_save["balance_rp"] = 70000
	lebaran_save["xp"] = 3
	lebaran_save["mood"] = 98
	lebaran_save["community_fund_rp"] = 15000
	var lebaran_claim: Dictionary = SeasonalEvents.claim(lebaran_save, 16)
	var lebaran_after: Dictionary = lebaran_claim.get("save", {})
	_assert_true(bool(lebaran_claim.get("ok", false)) and String(lebaran_claim.get("event_id", "")) == "lebaran_open_house" and int(lebaran_claim.get("cost_rp", -1)) == 0 and int(lebaran_claim.get("xp_gain", 0)) == 12, "The free Lebaran open house claims its event and XP")
	_assert_true(int(lebaran_after.get("balance_rp", -1)) == 70000 and int(lebaran_after.get("xp", 0)) == 15 and int(lebaran_after.get("mood", 0)) == 100 and int(lebaran_after.get("seasonal_event_day", 0)) == 16, "The open house is free, grants its rewards and records the day")
	_assert_eq(int(lebaran_after.get("community_fund_rp", -1)), 15000, "The open house does not alter the community fund")
	var lebaran_again: Dictionary = SeasonalEvents.claim(lebaran_after, 16)
	_assert_true(not bool(lebaran_again.get("ok", true)) and String(lebaran_again.get("reason", "")) == "already_claimed", "The Lebaran open house cannot be claimed twice")

	var seasonal_sv: Dictionary = Progression.create_player_save()
	_assert_true("seasonal_event_day" in seasonal_sv, "New saves include the seasonal event marker")
	seasonal_sv["seasonal_event_day"] = 14
	var seasonal_rt: Dictionary = SaveStore.deserialize(SaveStore.serialize(seasonal_sv))
	_assert_eq(int(seasonal_rt.get("seasonal_event_day", 0)), 14, "SaveStore preserves a valid seasonal event marker")
	var seasonal_bad_sv: Dictionary = seasonal_sv.duplicate(true)
	seasonal_bad_sv["seasonal_event_day"] = -9
	var seasonal_bad_rt: Dictionary = SaveStore.deserialize(SaveStore.serialize(seasonal_bad_sv))
	_assert_eq(int(seasonal_bad_rt.get("seasonal_event_day", -1)), 0, "SaveStore rejects a negative seasonal event marker")
	seasonal_bad_sv["seasonal_event_day"] = "bad"
	var seasonal_bad_type_rt: Dictionary = SaveStore.deserialize(SaveStore.serialize(seasonal_bad_sv))
	_assert_eq(int(seasonal_bad_type_rt.get("seasonal_event_day", -1)), 0, "SaveStore rejects a malformed seasonal event marker")

	var season_board := BalaiBoardScene.new()
	root.add_child(season_board)
	var season_board_save: Dictionary = Progression.create_player_save()
	season_board_save["day"] = 11
	season_board_save["balance_rp"] = 20000
	season_board_save["community_fund_rp"] = 0
	season_board.setup(11, season_board_save, "id")
	await process_frame
	var season_board_buttons: Array = season_board.find_children("*", "Button", true, false)
	_assert_eq(season_board_buttons.size(), 5, "The Ramadhan hall board adds one seasonal event button")
	var event_btn: Button = null
	for raw_event_btn in season_board_buttons:
		var event_btn_candidate: Button = raw_event_btn
		if String(event_btn_candidate.get_meta("hall_action", "")) == "seasonal":
			event_btn = event_btn_candidate
	_assert_true(event_btn != null and not event_btn.disabled and event_btn.text.contains("Rp 5.000"), "The iftar button shows its exact cost and is enabled when affordable")
	var event_click_calls: Array = []
	season_board.seasonal_event_requested.connect(func(): event_click_calls.append(true))
	if event_btn != null:
		event_btn.emit_signal("pressed")
	_assert_eq(event_click_calls.size(), 1, "Pressing the seasonal event button requests its claim")
	var season_board_claimed: Dictionary = season_board_save.duplicate(true)
	season_board_claimed["seasonal_event_day"] = 11
	season_board.setup(11, season_board_claimed, "en")
	await process_frame
	var season_board_joined_btn: Button = null
	for raw_joined_btn in season_board.find_children("*", "Button", true, false):
		var joined_btn_candidate: Button = raw_joined_btn
		if String(joined_btn_candidate.get_meta("hall_action", "")) == "seasonal":
			season_board_joined_btn = joined_btn_candidate
	_assert_true(season_board_joined_btn != null and season_board_joined_btn.disabled and season_board_joined_btn.text == "Joined", "A claimed event disables its button and shows the joined state in English")
	var season_board_lebaran_save: Dictionary = season_board_save.duplicate(true)
	season_board_lebaran_save["day"] = 16
	season_board.setup(16, season_board_lebaran_save, "en")
	await process_frame
	var season_board_lebaran_btn: Button = null
	for raw_free_btn in season_board.find_children("*", "Button", true, false):
		var free_btn_candidate: Button = raw_free_btn
		if String(free_btn_candidate.get_meta("hall_action", "")) == "seasonal":
			season_board_lebaran_btn = free_btn_candidate
	_assert_true(season_board_lebaran_btn != null and not season_board_lebaran_btn.disabled and season_board_lebaran_btn.text.contains("Free") and not ("$" in season_board_lebaran_btn.text), "The Lebaran board offers a free event without a dollar price")
	var season_board_poor_save: Dictionary = season_board_save.duplicate(true)
	season_board_poor_save["balance_rp"] = 1000
	season_board.setup(11, season_board_poor_save, "id")
	await process_frame
	var season_board_poor_disabled := true
	for raw_poor_btn in season_board.find_children("*", "Button", true, false):
		var poor_btn: Button = raw_poor_btn
		if String(poor_btn.get_meta("hall_action", "")) == "seasonal":
			season_board_poor_disabled = poor_btn.disabled
	_assert_true(season_board_poor_disabled, "The seasonal button disables when the balance is below the iftar contribution")
	season_board.setup(1, season_board_save, "id")
	await process_frame
	var season_board_day1_buttons: Array = season_board.find_children("*", "Button", true, false)
	_assert_eq(season_board_day1_buttons.size(), 4, "Ordinary calendar days keep the original four-button hall board")
	root.remove_child(season_board)
	season_board.queue_free()
	await process_frame

	var seasonal_stage_parent := Node3D.new()
	root.add_child(seasonal_stage_parent)
	var ordinary_stage: Node3D = BalaiStageScene.build(seasonal_stage_parent, 0)
	var ordinary_meshes: Array = ordinary_stage.find_children("*", "MeshInstance3D", true, false)
	var ordinary_mesh_count := ordinary_meshes.size()
	ordinary_stage.queue_free()
	await process_frame
	var ramadan_stage: Node3D = BalaiStageScene.build(seasonal_stage_parent, 0, "ramadhan")
	var ramadan_meshes: Array = ramadan_stage.find_children("*", "MeshInstance3D", true, false)
	var ramadan_labels: Array = ramadan_stage.find_children("*", "Label3D", true, false)
	var ramadan_lights: Array = ramadan_stage.find_children("*", "OmniLight3D", true, false)
	var ramadan_label_texts: Array = []
	for raw_ramadan_label in ramadan_labels:
		ramadan_label_texts.append(String((raw_ramadan_label as Label3D).text))
	_assert_true(ramadan_stage.name == "BalaiWargaProps" and ramadan_meshes.size() > ordinary_mesh_count and ramadan_label_texts.has("MARHABAN RAMADHAN") and ramadan_labels.size() == 4 and ramadan_lights.is_empty(), "Ramadhan dressing adds an iftar spread, lanterns and a wall sign without tier lights")
	_assert_true(ramadan_stage.find_child("IftarTray", true, false) != null and ramadan_stage.find_child("IftarTeapot", true, false) != null, "The Ramadhan stage names its iftar tray and teapot props")
	ramadan_stage.queue_free()
	await process_frame
	var lebaran_stage: Node3D = BalaiStageScene.build(seasonal_stage_parent, 0, "lebaran")
	var lebaran_meshes: Array = lebaran_stage.find_children("*", "MeshInstance3D", true, false)
	var lebaran_labels: Array = lebaran_stage.find_children("*", "Label3D", true, false)
	var lebaran_label_texts: Array = []
	for raw_lebaran_label in lebaran_labels:
		lebaran_label_texts.append(String((raw_lebaran_label as Label3D).text))
	var lebaran_ketupat_count := 0
	var lebaran_parcel_count := 0
	for raw_lebaran_mesh in lebaran_meshes:
		var lebaran_mesh_name := String((raw_lebaran_mesh as MeshInstance3D).name)
		if lebaran_mesh_name.begins_with("LebaranKetupat"):
			lebaran_ketupat_count += 1
		if lebaran_mesh_name.begins_with("LebaranParcel"):
			lebaran_parcel_count += 1
	_assert_true(lebaran_meshes.size() > ordinary_mesh_count and lebaran_label_texts.has("SELAMAT LEBARAN") and lebaran_labels.size() == 4, "Lebaran dressing adds its own wall sign and props")
	_assert_true(lebaran_ketupat_count >= 3 and lebaran_parcel_count >= 2, "The Lebaran stage builds ketupat and parcel gift props")
	lebaran_stage.queue_free()
	await process_frame
	seasonal_stage_parent.queue_free()
	await process_frame

	_assert_true("seasonal_event_day" in progression_src and "seasonal_event_day" in save_store_src, "The seasonal event marker is part of the save schema and sanitizer")
	_assert_true("const SeasonalEvents" in mg_src and "SeasonalEvents.claim(_save, day)" in mg_src and "func _claim_seasonal_event" in mg_src and "\"kind\": \"seasonal\"" in mg_src, "Main game claims seasonal events through the shared pure core and logs them")
	_assert_true(mg_src.count("BalaiStage.build(stage_root, int(_save.get(\"community_fund_rp\", 0)), LifeRhythm.get_season") == 2, "Both hall stage builds pass the current LifeRhythm season")
	_assert_true("board.seasonal_event_requested.connect(_claim_seasonal_event)" in mg_src and "const SeasonalEvents" in FileAccess.get_file_as_string("res://src/ui/balai_warga_board.gd") and "seasonal_event_requested.emit()" in FileAccess.get_file_as_string("res://src/ui/balai_warga_board.gd"), "The hall board renders and emits the seasonal event request")
	_assert_true("func _build_ramadhan_dressing" in FileAccess.get_file_as_string("res://src/scenes/balai_warga_stage.gd") and "func _build_lebaran_dressing" in FileAccess.get_file_as_string("res://src/scenes/balai_warga_stage.gd"), "The hall stage has both seasonal dressing builders")

	# 105. Warung Bu Tini: a seventh walkable area with cash goods, one daily
	# goods-only kasbon and shared-ledger settlement at the counter.
	_assert_true(ResourceLoader.exists(String(WarungBuTini.SCENE)), "Warung Bu Tini reuses a real interior stage")
	_assert_true(WarungBuTini.WALK_RECT.has_point(Vector2(WarungBuTini.PLAYER_SPAWN.x, WarungBuTini.PLAYER_SPAWN.z)) and WarungBuTini.WALK_RECT.has_point(Vector2(WarungBuTini.BOARD_PORTAL_POS.x, WarungBuTini.BOARD_PORTAL_POS.z)) and WarungBuTini.WALK_RECT.has_point(Vector2(WarungBuTini.EXIT_PORTAL_POS.x, WarungBuTini.EXIT_PORTAL_POS.z)), "Warung spawn, counter and exit sit inside the walkable lane")
	var warung_street_ok := true
	for warung_street_tier in ["kamar_kos", "kampung", "perumahan_36", "perumahan_45", "cluster_elite"]:
		var warung_street_cfg: Dictionary = NpcRoster.get_street_config(String(warung_street_tier))
		var warung_street_rect: Rect2 = warung_street_cfg.get("walk_rect", Rect2())
		warung_street_ok = warung_street_ok and warung_street_rect.has_point(Vector2(WarungBuTini.STREET_PORTAL_POS.x, WarungBuTini.STREET_PORTAL_POS.z))
	_assert_true(warung_street_ok, "The warung street entry sits in every tier's walk lane")
	var warung_npcs: Array = WarungBuTini.get_warung_npcs()
	_assert_eq(warung_npcs.size(), 1, "Bu Tini is the single shopkeeper in the warung")
	var warung_npc: Dictionary = warung_npcs[0]
	_assert_true(String(warung_npc.get("id", "")) == "ibu_tini" and ResourceLoader.exists(String(warung_npc.get("model_path", ""))) and String(warung_npc.get("label_id", "")) == "Ibu Tini" and String(warung_npc.get("label_en", "")) == "Ibu Tini", "The warung shopkeeper uses the existing Ibu Tini identity and a real character model")
	var warung_map := ArtPortraits.get_map_destinations(Progression.create_player_save(), "warung")
	var warung_map_found := false
	var warung_map_active := false
	for raw_warung_map_node in warung_map:
		var warung_map_node: Dictionary = raw_warung_map_node
		if String(warung_map_node.get("action", "")) == "warung":
			warung_map_found = true
			warung_map_active = bool(warung_map_node.get("active", false))
	_assert_true(warung_map_found and warung_map_active, "The neighborhood map lists Warung Bu Tini and marks it active")
	_assert_eq(WarungBuTini.CASH_OFFER_IDS.size(), 4, "The warung shelf lists four packaged household goods")
	var warung_cash_offers: Array = WarungBuTini.get_cash_offers()
	_assert_eq(warung_cash_offers.size(), 4, "The warung can resolve every shelf good")
	var warung_offers_ok := true
	for raw_warung_offer in warung_cash_offers:
		var warung_offer: Dictionary = raw_warung_offer
		warung_offers_ok = warung_offers_ok and String(warung_offer.get("label_id", "")) != "" and String(warung_offer.get("label_en", "")) != "" and String(warung_offer.get("desc_id", "")) != "" and String(warung_offer.get("desc_en", "")) != "" and int(warung_offer.get("cost_rp", 0)) > 0
	_assert_true(warung_offers_ok, "Every warung shelf item has bilingual copy and a positive rupiah price")
	var warung_overlap := false
	for raw_market_vendor in PasarPagi.VENDORS:
		var market_vendor: Dictionary = raw_market_vendor
		for raw_market_offer_id in market_vendor.get("offers", []):
			if String(raw_market_offer_id) in WarungBuTini.CASH_OFFER_IDS or String(raw_market_offer_id) == String(WarungBuTini.KASBON_OFFER["id"]):
				warung_overlap = true
	_assert_true(not warung_overlap, "The warung's packaged-goods and rice-pack offers are distinct from Pasar Pagi's fresh-food menus")
	_assert_true(int(WarungBuTini.KASBON_OFFER.get("cost_rp", 0)) == 12000 and int(WarungBuTini.KASBON_OFFER.get("energy_gain", 0)) == 20 and int(WarungBuTini.KASBON_OFFER.get("mood_gain", 0)) == 8, "The daily rice-pack kasbon costs Rp 12.000 and grants its documented energy and mood")

	_assert_eq(WarungBuTini.AMBIENT_LINES.size(), 8, "Bu Tini has eight base shop lines")
	_assert_eq(WarungBuTini.SEASONAL_AMBIENT.size(), 2, "Bu Tini has Ramadhan and Lebaran shop lines")
	var warung_ambient_ok := true
	var warung_ambient_keys: Array = []
	for raw_warung_line in WarungBuTini.AMBIENT_LINES:
		var warung_line: Dictionary = raw_warung_line
		var warung_line_key := String(warung_line.get("key", ""))
		warung_ambient_ok = warung_ambient_ok and String(warung_line.get("id", "")) != "" and String(warung_line.get("en", "")) != "" and String(warung_line.get("tag", "")) in ["morning", "day", "evening", "rain", "any"] and not (warung_line_key in warung_ambient_keys)
		warung_ambient_keys.append(warung_line_key)
	_assert_true(warung_ambient_ok, "Every base warung line is bilingual, tagged and uniquely keyed")
	var warung_ramadhan_seen := false
	var warung_lebaran_seen := false
	var warung_debt_seen := false
	for warung_amb_seed in range(40):
		var warung_ram_line: Dictionary = WarungBuTini.ambient_line(2, 480, "cerah", "ramadhan", 0, warung_amb_seed, "")
		var warung_leb_line: Dictionary = WarungBuTini.ambient_line(2, 480, "cerah", "lebaran", 0, warung_amb_seed, "")
		var warung_debt_line: Dictionary = WarungBuTini.ambient_line(2, 480, "cerah", "biasa", 12000, warung_amb_seed, "")
		if String(warung_ram_line.get("tag", "")) == "ramadhan":
			warung_ramadhan_seen = true
		if String(warung_leb_line.get("tag", "")) == "lebaran":
			warung_lebaran_seen = true
		if String(warung_debt_line.get("key", "")) == "warung_debt" and String(warung_debt_line.get("id", "")).contains("Rp 12.000"):
			warung_debt_seen = true
	_assert_true(warung_ramadhan_seen and warung_lebaran_seen, "Warung ambient selection surfaces its Ramadhan and Lebaran lines")
	_assert_true(warung_debt_seen, "Outstanding kasbon adds a contextual debt line with an exact rupiah amount")
	var warung_avoid_first: Dictionary = WarungBuTini.ambient_line(2, 480, "cerah", "biasa", 0, 3, "")
	var warung_avoid_next: Dictionary = WarungBuTini.ambient_line(2, 480, "cerah", "biasa", 0, 3, String(warung_avoid_first.get("key", "")))
	_assert_true(String(warung_avoid_next.get("key", "")) != String(warung_avoid_first.get("key", "")), "Warung ambient calls avoid repeating the previous line")

	var warung_save: Dictionary = Progression.create_player_save()
	warung_save["day"] = 2
	warung_save["balance_rp"] = 100000
	warung_save["energy"] = 60
	warung_save["mood"] = 50
	warung_save["total_earnings_rp"] = 0
	var warung_buy := WarungBuTini.buy_cash(warung_save, "teh_kotak")
	_assert_true(bool(warung_buy.get("ok", false)) and int(warung_buy.get("cost_rp", 0)) == 8000 and int(warung_buy["save"]["balance_rp"]) == 92000 and int(warung_buy["save"]["energy"]) == 75 and int(warung_buy["save"]["mood"]) == 56, "A cash shelf purchase deducts the exact price and grants immediate energy and mood")
	_assert_true(int(warung_save["balance_rp"]) == 100000 and int(warung_save["energy"]) == 60 and int(warung_save["mood"]) == 50 and (warung_save.get("debt_book", []) as Array).is_empty(), "A cash purchase does not mutate the caller's save or create debt")
	var warung_soap := WarungBuTini.buy_cash(warung_buy["save"], "sabun_mandi")
	_assert_true(bool(warung_soap.get("ok", false)) and int(warung_soap["save"]["energy"]) == 75 and int(warung_soap["save"]["mood"]) == 68, "A mood-only shelf purchase leaves energy unchanged while granting mood")
	var warung_broke_save: Dictionary = warung_save.duplicate(true)
	warung_broke_save["balance_rp"] = 100
	var warung_broke_buy := WarungBuTini.buy_cash(warung_broke_save, "sampo")
	_assert_true(not bool(warung_broke_buy.get("ok", true)) and String(warung_broke_buy.get("reason", "")) == "insufficient_funds" and int(warung_broke_buy["save"]["balance_rp"]) == 100, "An unaffordable shelf good is rejected without changing the balance")
	var warung_unknown_buy := WarungBuTini.buy_cash(warung_save, "not_a_good")
	_assert_true(not bool(warung_unknown_buy.get("ok", true)) and String(warung_unknown_buy.get("reason", "")) == "unknown_item", "Unknown warung shelf goods are rejected")
	var warung_mood_cap_save: Dictionary = warung_save.duplicate(true)
	warung_mood_cap_save["mood"] = 100
	var warung_mood_cap_buy := WarungBuTini.buy_cash(warung_mood_cap_save, "air_jahe")
	_assert_true(bool(warung_mood_cap_buy.get("ok", false)) and int(warung_mood_cap_buy["save"]["mood"]) == 100, "Shelf-goods mood gains clamp at 100")

	var warung_credit_save: Dictionary = warung_save.duplicate(true)
	var warung_kasbon := WarungBuTini.take_kasbon(warung_credit_save, 2)
	var warung_kasbon_after: Dictionary = warung_kasbon.get("save", {})
	_assert_true(bool(warung_kasbon.get("ok", false)) and int(warung_kasbon.get("debt_added_rp", 0)) == 12000 and String(warung_kasbon.get("debt_id", "")).begins_with("wk_"), "The daily rice-pack kasbon records a 12,000 rupiah goods debt")
	_assert_true(int(warung_kasbon_after.get("balance_rp", -1)) == 100000 and int(warung_kasbon_after.get("warung_kasbon_day", 0)) == 2 and int(warung_kasbon_after.get("energy", 0)) == 80 and int(warung_kasbon_after.get("mood", 0)) == 58, "Goods on kasbon add no cash, grant immediate food and mark the day")
	_assert_true(int(warung_kasbon_after.get("total_earnings_rp", -1)) == 0 and (warung_kasbon_after.get("debt_book", []) as Array).size() == 1, "Kasbon is a debt entry, not income, and leaves exactly one credit row")
	var warung_kasbon_row: Dictionary = (warung_kasbon_after.get("debt_book", []) as Array)[0]
	_assert_true(String(warung_kasbon_row.get("who", "")) == "Warung Bu Tini" and int(warung_kasbon_row.get("amount_rp", 0)) == 12000 and not bool(warung_kasbon_row.get("paid", true)), "The kasbon row names the warung, its amount and its unpaid state")
	var warung_double_kasbon := WarungBuTini.take_kasbon(warung_kasbon_after, 2)
	_assert_true(not bool(warung_double_kasbon.get("ok", true)) and String(warung_double_kasbon.get("reason", "")) == "already_claimed", "The daily rice-pack kasbon cannot be claimed twice in one day")
	var warung_next_day_kasbon := WarungBuTini.take_kasbon(warung_kasbon_after, 3)
	_assert_true(bool(warung_next_day_kasbon.get("ok", false)) and int(warung_next_day_kasbon["save"]["warung_kasbon_day"]) == 3 and (warung_next_day_kasbon["save"]["debt_book"] as Array).size() == 2, "A new day allows another rice pack until the shared credit cap is reached")
	var warung_rollback := WarungBuTini.take_kasbon(warung_next_day_kasbon["save"], 2)
	_assert_true(not bool(warung_rollback.get("ok", true)) and String(warung_rollback.get("reason", "")) == "already_claimed", "A later kasbon marker blocks a same-day rollback claim")
	var warung_paid := Progression.pay_kasbon(warung_next_day_kasbon["save"], String(warung_kasbon["debt_id"]))
	_assert_true(bool(warung_paid.get("ok", false)) and int(warung_paid.get("amount_rp", 0)) == 12000 and int(warung_paid.get("xp_gained", 0)) == 8 and int(warung_paid["save"]["balance_rp"]) == 88000, "Paying the warung kasbon at the shared ledger deducts the balance and grants its XP")
	var warung_pay_status: Dictionary = WarungBuTini.get_kasbon_status(warung_next_day_kasbon["save"], 3)
	_assert_true(bool(warung_pay_status.get("claimed", false)) and int(warung_pay_status.get("unpaid_rp", 0)) == 24000, "The counter status reflects today's claim and the remaining shared balance")
	var warung_pay_again := Progression.pay_kasbon(warung_paid["save"], String(warung_kasbon["debt_id"]))
	_assert_true(not bool(warung_pay_again.get("ok", true)) and String(warung_pay_again.get("reason", "")) == "already_paid", "A settled kasbon cannot be paid twice")
	var warung_cap_save: Dictionary = warung_save.duplicate(true)
	warung_cap_save["day"] = 2
	warung_cap_save["balance_rp"] = 0
	var warung_loan_base := Progression.record_kasbon(warung_cap_save, "Warung Bu Tini", 90000)
	_assert_true(bool(warung_loan_base.get("ok", false)), "The existing emergency-loan path can create a shared debt balance")
	var warung_cap_res := WarungBuTini.take_kasbon(warung_loan_base["save"], 2)
	_assert_true(not bool(warung_cap_res.get("ok", true)) and String(warung_cap_res.get("reason", "")) == "debt_cap_exceeded" and int(warung_cap_res["save"].get("warung_kasbon_day", 0)) == 0, "A goods kasbon is blocked at the shared 100,000 rupiah debt cap without marking the day")
	_assert_eq(WarungBuTini.EMERGENCY_LOAN_RP, 25000, "The counter emergency loan matches the existing 25,000 rupiah phone loan")

	var warung_sv: Dictionary = Progression.create_player_save()
	_assert_true("warung_kasbon_day" in warung_sv, "New saves include the warung daily kasbon marker")
	warung_sv["warung_kasbon_day"] = 7
	var warung_sv_rt: Dictionary = SaveStore.deserialize(SaveStore.serialize(warung_sv))
	_assert_eq(int(warung_sv_rt.get("warung_kasbon_day", 0)), 7, "SaveStore preserves a valid warung kasbon marker")
	var warung_bad_sv: Dictionary = warung_sv.duplicate(true)
	warung_bad_sv["warung_kasbon_day"] = -4
	var warung_bad_rt: Dictionary = SaveStore.deserialize(SaveStore.serialize(warung_bad_sv))
	_assert_eq(int(warung_bad_rt.get("warung_kasbon_day", -1)), 0, "SaveStore rejects a negative warung kasbon marker")
	warung_bad_sv["warung_kasbon_day"] = "bad"
	var warung_bad_type_rt: Dictionary = SaveStore.deserialize(SaveStore.serialize(warung_bad_sv))
	_assert_eq(int(warung_bad_type_rt.get("warung_kasbon_day", -1)), 0, "SaveStore rejects a malformed warung kasbon marker")

	var warung_board := WarungBuTiniBoardScene.new()
	root.add_child(warung_board)
	var warung_board_save: Dictionary = Progression.create_player_save()
	warung_board_save["day"] = 2
	warung_board_save["balance_rp"] = 100000
	warung_board.setup(2, warung_board_save, "id")
	await process_frame
	var warung_board_buttons: Array = warung_board.find_children("*", "Button", true, false)
	_assert_eq(warung_board_buttons.size(), 6, "The warung board shows the rice-pack kasbon, four shelf goods and the emergency loan")
	var warung_kasbon_btn: Button = null
	var warung_loan_btn: Button = null
	var warung_goods_buttons := 0
	for raw_warung_board_btn in warung_board_buttons:
		var warung_board_btn: Button = raw_warung_board_btn
		if String(warung_board_btn.get_meta("warung_action", "")) == "kasbon":
			warung_kasbon_btn = warung_board_btn
		if String(warung_board_btn.get_meta("warung_action", "")) == "loan":
			warung_loan_btn = warung_board_btn
		if warung_board_btn.has_meta("warung_item"):
			warung_goods_buttons += 1
	_assert_true(warung_kasbon_btn != null and not warung_kasbon_btn.disabled and warung_kasbon_btn.text.contains("Rp 12.000") and warung_goods_buttons == 4, "The warung board enables the daily kasbon and four exact-price shelf actions")
	_assert_true(warung_loan_btn != null and not warung_loan_btn.disabled and warung_loan_btn.text.contains("Rp 25.000"), "The warung board exposes the existing emergency loan at the counter")
	var warung_buy_calls: Array = []
	var warung_kasbon_calls: Array = []
	var warung_pay_calls: Array = []
	var warung_loan_calls: Array = []
	warung_board.buy_requested.connect(func(warung_item_id: String): warung_buy_calls.append(warung_item_id))
	warung_board.kasbon_requested.connect(func(): warung_kasbon_calls.append(true))
	warung_board.pay_requested.connect(func(warung_debt_id: String): warung_pay_calls.append(warung_debt_id))
	warung_board.loan_requested.connect(func(): warung_loan_calls.append(true))
	for raw_warung_buy_btn in warung_board_buttons:
		var warung_buy_btn: Button = raw_warung_buy_btn
		if String(warung_buy_btn.get_meta("warung_item", "")) == "teh_kotak":
			warung_buy_btn.emit_signal("pressed")
	if warung_kasbon_btn != null:
		warung_kasbon_btn.emit_signal("pressed")
	if warung_loan_btn != null:
		warung_loan_btn.emit_signal("pressed")
	_assert_true(warung_buy_calls.size() == 1 and String(warung_buy_calls[0]) == "teh_kotak" and warung_kasbon_calls.size() == 1 and warung_loan_calls.size() == 1, "Warung board buttons emit their item, kasbon and loan requests")
	var warung_claimed_save: Dictionary = warung_board_save.duplicate(true)
	warung_claimed_save["warung_kasbon_day"] = 2
	warung_board.setup(2, warung_claimed_save, "en")
	await process_frame
	var warung_claimed_btn: Button = null
	var warung_english_ok := true
	for raw_warung_en_btn in warung_board.find_children("*", "Button", true, false):
		var warung_en_btn: Button = raw_warung_en_btn
		warung_english_ok = warung_english_ok and not ("$" in warung_en_btn.text)
		if String(warung_en_btn.get_meta("warung_action", "")) == "kasbon":
			warung_claimed_btn = warung_en_btn
	_assert_true(warung_claimed_btn != null and warung_claimed_btn.disabled and warung_claimed_btn.text == "Already taken" and warung_english_ok, "A claimed kasbon disables in English while every button keeps exact rupiah")
	var warung_debt_save: Dictionary = warung_board_save.duplicate(true)
	warung_debt_save["balance_rp"] = 20000
	warung_debt_save["debt_book"] = [{"id": "qa_warung_1", "who": "Warung Bu Tini", "amount_rp": 12000, "day": 2, "paid": false}]
	warung_board.setup(2, warung_debt_save, "id")
	await process_frame
	var warung_pay_btn: Button = null
	var warung_debt_buttons := warung_board.find_children("*", "Button", true, false)
	for raw_warung_pay_btn in warung_debt_buttons:
		var warung_pay_btn_candidate: Button = raw_warung_pay_btn
		if String(warung_pay_btn_candidate.get_meta("warung_debt", "")) == "qa_warung_1":
			warung_pay_btn = warung_pay_btn_candidate
	_assert_true(warung_debt_buttons.size() == 7 and warung_pay_btn != null and not warung_pay_btn.disabled and warung_pay_btn.text == "Lunasi", "An unpaid debt adds an enabled pay action to the counter ledger")
	if warung_pay_btn != null:
		warung_pay_btn.emit_signal("pressed")
	_assert_true(warung_pay_calls.size() == 1 and String(warung_pay_calls[0]) == "qa_warung_1", "The warung pay button emits the exact debt id")
	var warung_poor_pay_save: Dictionary = warung_debt_save.duplicate(true)
	warung_poor_pay_save["balance_rp"] = 5000
	warung_board.setup(2, warung_poor_pay_save, "id")
	await process_frame
	var warung_pay_disabled := true
	var warung_goods_disabled := true
	for raw_warung_poor_btn in warung_board.find_children("*", "Button", true, false):
		var warung_poor_btn: Button = raw_warung_poor_btn
		if warung_poor_btn.has_meta("warung_debt"):
			warung_pay_disabled = warung_poor_btn.disabled
		if warung_poor_btn.has_meta("warung_item"):
			warung_goods_disabled = warung_goods_disabled and warung_poor_btn.disabled
	_assert_true(warung_pay_disabled and warung_goods_disabled, "The counter disables unaffordable pay and shelf actions")
	var warung_full_save: Dictionary = warung_debt_save.duplicate(true)
	warung_full_save["balance_rp"] = 0
	warung_full_save["debt_book"] = [{"id": "qa_warung_full", "who": "Warung Bu Tini", "amount_rp": 90000, "day": 2, "paid": false}]
	warung_board.setup(2, warung_full_save, "id")
	await process_frame
	var warung_cap_disabled := true
	for raw_warung_cap_btn in warung_board.find_children("*", "Button", true, false):
		var warung_cap_btn: Button = raw_warung_cap_btn
		if String(warung_cap_btn.get_meta("warung_action", "")) in ["kasbon", "loan"]:
			warung_cap_disabled = warung_cap_disabled and warung_cap_btn.disabled
	_assert_true(warung_cap_disabled, "Both kasbon and the emergency loan disable when the shared debt cap cannot fit them")
	root.remove_child(warung_board)
	warung_board.queue_free()
	await process_frame

	var warung_stage_parent := Node3D.new()
	root.add_child(warung_stage_parent)
	var warung_room_scene: PackedScene = load("res://assets/models/room_kampung_house.glb") as PackedScene
	warung_stage_parent.add_child(warung_room_scene.instantiate())
	await process_frame
	var warung_stage: Node3D = WarungBuTiniStageScene.build(warung_stage_parent)
	var warung_meshes: Array = warung_stage.find_children("*", "MeshInstance3D", true, false)
	var warung_labels: Array = warung_stage.find_children("*", "Label3D", true, false)
	var warung_lights: Array = warung_stage.find_children("*", "OmniLight3D", true, false)
	var warung_label_texts: Array = []
	for raw_warung_stage_label in warung_labels:
		warung_label_texts.append(String((raw_warung_stage_label as Label3D).text))
	_assert_true(warung_stage.name == "WarungBuTiniProps" and warung_meshes.size() >= 100, "Warung Bu Tini builds its stocked shop interior from original geometry")
	_assert_true(warung_label_texts.has("WARUNG BU TINI") and warung_label_texts.has("SEMBAKO · JAJAN · KOPI") and warung_labels.size() == 2, "The warung stage signs the shop and its shelf categories")
	_assert_true(warung_lights.size() == 2, "The warung adds two warm shop lamps")
	var warung_sofa_node: Node3D = warung_stage_parent.find_child("Sofa", true, false) as Node3D
	var warung_table_node: Node3D = warung_stage_parent.find_child("DiningTable", true, false) as Node3D
	var warung_stove_node: Node3D = warung_stage_parent.find_child("KitchenStove", true, false) as Node3D
	_assert_true(warung_sofa_node != null and not warung_sofa_node.visible and warung_table_node != null and not warung_table_node.visible and warung_stove_node != null and warung_stove_node.visible, "Warung mode clears the living-room furniture while keeping the kitchen as its back-of-house")
	warung_stage_parent.queue_free()
	await process_frame

	var warung_stage_src := FileAccess.get_file_as_string("res://src/scenes/warung_bu_tini_stage.gd")
	var warung_board_src := FileAccess.get_file_as_string("res://src/ui/warung_bu_tini_board.gd")
	var warung_core_src := FileAccess.get_file_as_string("res://src/core/warung_bu_tini.gd")
	_assert_true("func _enter_warung_mode" in mg_src and "WarungBuTiniStage.build(stage_root)" in mg_src and "_spawn_portal(\"enter_warung\"" in mg_src and "_spawn_portal(\"buku_warung\"" in mg_src and "_spawn_portal(\"exit_warung\"" in mg_src, "Main game enters the warung with counter and exit portals")
	_assert_true("func _open_warung_modal" in mg_src and "func _buy_warung_item" in mg_src and "func _take_warung_kasbon" in mg_src and "func _pay_warung_debt" in mg_src and "func _borrow_warung_loan" in mg_src and "WarungBuTini.take_kasbon(_save, day)" in mg_src and "Progression.pay_kasbon(_save, debt_id)" in mg_src, "Main game routes goods, kasbon, payment and emergency loan through the shared cores")
	_assert_true("elif act == \"warung\" and not _in_shift" in mg_src and "elif act == \"warung\" and not _in_shift:\n\t\t\t\t_enter_warung_mode()" in mg_src, "The neighborhood map can travel to the warung")
	_assert_true("warung_kasbon_day" in save_store_src and "warung_kasbon_day" in progression_src and "func take_kasbon" in warung_core_src and "func get_warung_npcs" in warung_core_src, "The warung daily marker persists through the save schema and sanitizer")
	_assert_true("signal buy_requested" in warung_board_src and "signal kasbon_requested" in warung_board_src and "signal pay_requested" in warung_board_src and "signal loan_requested" in warung_board_src, "The warung board exposes its four action channels")
	_assert_true("_hide_home_furniture" in warung_stage_src and "WarungLamp" in warung_stage_src and "_build_rice_sacks" in warung_stage_src, "The warung stage hides the family furniture and builds its own shop dressing")
	_assert_true("WarungBuTini.ambient_line" in mg_src and "_world_mode != \"warung\"" in mg_src and "\"_enter_warung_mode\", \"_enter_office_mode\", \"_enter_posyandu_mode\"]" in FileAccess.get_file_as_string("res://tests/qa_metrics.gd"), "Warung, the agency office and Posyandu Melati are part of ambient speech and the ten-stage performance sweep")

	# 106. Android generated-WAV crash policy (Godot 4.7.2 / issue 126555).
	_assert_true(AudioPlatform.generated_wav_blocked("Android") and not AudioPlatform.generated_wav_blocked("iOS") and not AudioPlatform.generated_wav_blocked("macOS") and not AudioPlatform.generated_wav_blocked("Linux"), "Generated in-memory WAV stays blocked only on Android")
	_assert_eq(AudioPlatform.backend_for_platform("Android"), AudioPlatform.ANDROID_BACKEND, "Android audio is routed to the imported OGG bank")
	_assert_true(AudioPlatform.backend_for_platform("iOS") == AudioPlatform.GENERATED_BACKEND and AudioPlatform.backend_for_platform("macOS") == AudioPlatform.GENERATED_BACKEND and AudioPlatform.backend_for_platform("Linux") == AudioPlatform.GENERATED_BACKEND, "Desktop and iOS keep the generated synth backend")
	_assert_true("_audio_guard_active" not in mg_src and "AudioPlatform" not in mg_src and "Sound SFX: Off (Android)" not in mg_src and "Background Music: Off (Android)" not in mg_src, "The temporary Android mute guard and its Settings lockout are retired")
	_assert_true("const AudioBank" in mg_src and "AudioBank.legacy_stream" in mg_src and "AudioBank.ambience_loop" in mg_src and "AudioBank.foley" in mg_src and "AudioBank.voice_bark" in mg_src, "Main game routes legacy, ambience, foley and voice through the audio bank")
	var audio_adaptive_src := FileAccess.get_file_as_string("res://src/core/adaptive_music.gd")
	_assert_true("AudioBank.music_theme" in audio_adaptive_src and "AudioBank.music_layers" in audio_adaptive_src and "AudioSynth.make_" not in audio_adaptive_src, "Adaptive music builds its themes and stems through the audio bank")
	_assert_true("AudioSynth.make_" not in mg_src, "Main game never synthesizes runtime audio directly")

	# 107. Mobile-safe imported OGG audio bank (138 streams).
	var bank_paths: Array = AudioBank.imported_asset_paths()
	_assert_eq(bank_paths.size(), 138, "The imported bank lists all 138 runtime streams")
	var bank_missing: Array = []
	var bank_wrong_type: Array = []
	for bank_path in bank_paths:
		var bank_path_s := String(bank_path)
		if not ResourceLoader.exists(bank_path_s):
			bank_missing.append(bank_path_s)
			continue
		var bank_resource: Resource = load(bank_path_s)
		if not (bank_resource is AudioStreamOggVorbis):
			bank_wrong_type.append(bank_path_s)
	_assert_eq(bank_missing.size(), 0, "Every imported audio asset exists: %s" % str(bank_missing.slice(0, 5)))
	_assert_eq(bank_wrong_type.size(), 0, "Every imported audio asset resolves as AudioStreamOggVorbis: %s" % str(bank_wrong_type.slice(0, 5)))
	var bank_manifest: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://assets/audio/bank/manifest.json"))
	_assert_eq(int(bank_manifest.get("stream_count", 0)), 138, "The bank manifest records all 138 rendered streams")
	var bank_counts: Dictionary = bank_manifest.get("counts", {})
	_assert_true(int(bank_counts.get("legacy", 0)) == 18 and int(bank_counts.get("music", 0)) == 18 and int(bank_counts.get("ambience", 0)) == 8 and int(bank_counts.get("foley", 0)) == 46 and int(bank_counts.get("voice", 0)) == 48, "The bank manifest matches the runtime catalog category counts")
	var bank_peak_errors: Array = []
	for bank_entry_value in (bank_manifest.get("streams", []) as Array):
		var bank_entry: Dictionary = bank_entry_value
		if float(bank_entry.get("encoded_peak_dbfs", -96.0)) <= -60.0 or int(bank_entry.get("ogg_bytes", 0)) < 200:
			bank_peak_errors.append(String(bank_entry.get("asset", "?")))
	_assert_eq(bank_peak_errors.size(), 0, "Every encoded bank asset was verified audible at build time: %s" % str(bank_peak_errors.slice(0, 5)))
	AudioBank.set_force_imported_for_tests(true)
	_assert_eq(AudioBank.backend_name(), AudioPlatform.ANDROID_BACKEND, "The test hook selects the imported backend")
	var bank_ambience: AudioStream = AudioBank.ambience_loop("rain")
	_assert_true(bank_ambience is AudioStreamOggVorbis and (bank_ambience as AudioStreamOggVorbis).loop, "Imported ambience loads as a looping OGG")
	var bank_legacy: AudioStream = AudioBank.legacy_stream("_wav_coin")
	_assert_true(bank_legacy is AudioStreamOggVorbis and not (bank_legacy as AudioStreamOggVorbis).loop, "Imported legacy cues load as one-shot OGGs")
	var bank_foley_id := String(AudioSynth.get_foley_cue_ids()[0])
	var bank_foley: AudioStream = AudioBank.foley(bank_foley_id)
	_assert_true(bank_foley is AudioStreamOggVorbis, "Imported foley loads as OGG: %s" % bank_foley_id)
	var bank_voice_parts := String(AudioSynth.get_voice_ids()[0]).split("|")
	var bank_voice: AudioStream = AudioBank.voice_bark(bank_voice_parts[0], bank_voice_parts[1])
	_assert_true(bank_voice is AudioStreamOggVorbis, "Imported character barks load as OGG")
	var bank_loop_errors: Array = []
	var bank_length_errors: Array = []
	for raw_theme in AudioSynth.get_music_theme_ids():
		var bank_theme_id := String(raw_theme)
		var bank_base: AudioStream = AudioBank.music_theme(bank_theme_id)
		if bank_base == null or not (bank_base is AudioStreamOggVorbis) or not (bank_base as AudioStreamOggVorbis).loop:
			bank_loop_errors.append("base:" + bank_theme_id)
			continue
		var bank_layers: Dictionary = AudioBank.music_layers(bank_theme_id)
		for raw_layer in AudioSynth.get_music_layer_ids():
			var bank_layer_id := String(raw_layer)
			var bank_layer: AudioStream = bank_layers.get(bank_layer_id, null)
			if bank_layer == null or not (bank_layer is AudioStreamOggVorbis) or not (bank_layer as AudioStreamOggVorbis).loop:
				bank_loop_errors.append("layer:" + bank_theme_id + ":" + bank_layer_id)
			elif absf(bank_layer.get_length() - bank_base.get_length()) > 0.01:
				bank_length_errors.append(bank_theme_id + ":" + bank_layer_id)
	for raw_bank_ambience in AudioSynth.get_ambience_ids():
		var bank_ambience_id := String(raw_bank_ambience)
		var bank_bed: AudioStream = AudioBank.ambience_loop(bank_ambience_id)
		if bank_bed == null or not (bank_bed is AudioStreamOggVorbis) or not (bank_bed as AudioStreamOggVorbis).loop:
			bank_loop_errors.append("ambience:" + bank_ambience_id)
	_assert_eq(bank_loop_errors.size(), 0, "Every looping bank stem and bed is marked loop=true: %s" % str(bank_loop_errors.slice(0, 5)))
	_assert_eq(bank_length_errors.size(), 0, "Every imported music stem matches its base length for synchronized playback")
	var bank_director = AdaptiveMusic.new()
	root.add_child(bank_director)
	await process_frame
	bank_director.set_process(false)
	var bank_sync: Dictionary = bank_director.get_sync_streams()
	var bank_sync_errors: Array = []
	for raw_bank_theme in AudioSynth.get_music_theme_ids():
		var bank_sync_theme := String(raw_bank_theme)
		var bank_sync_value: Variant = bank_sync.get(bank_sync_theme, null)
		if not (bank_sync_value is AudioStreamSynchronized):
			bank_sync_errors.append(bank_sync_theme)
		elif not ((bank_sync_value as AudioStreamSynchronized).get_sync_stream(0) is AudioStreamOggVorbis):
			bank_sync_errors.append(bank_sync_theme + ":base")
	_assert_eq(bank_sync_errors.size(), 0, "Adaptive music builds synchronized OGG decks on the imported backend")
	root.remove_child(bank_director)
	bank_director.queue_free()
	await process_frame
	AudioBank.set_force_imported_for_tests(false)
	_assert_eq(AudioBank.backend_name(), AudioPlatform.GENERATED_BACKEND, "Tests restore the platform default backend")
	_assert_eq(AudioBank.imported_bank_active(), OS.get_name() == "Android", "Imported bank selection follows the running platform")
	if OS.get_name() != "Android":
		_assert_true(AudioBank.legacy_stream("_wav_coin") is AudioStreamWAV, "Desktop keeps the generated legacy WAV path")
		_assert_true(AudioBank.music_theme("cozy") is AudioStreamWAV and AudioBank.ambience_loop("rain") is AudioStreamWAV, "Desktop keeps generated music and ambience")
		_assert_true(AudioBank.foley(bank_foley_id) is AudioStreamWAV, "Desktop keeps generated foley")
	else:
		_assert_true(AudioBank.legacy_stream("_wav_coin") is AudioStreamOggVorbis, "Android loads the imported OGG path")

	# 108. Mobile touch scrolling: a drag that starts on a Button must still scroll its list.
	# Godot's default deadzone of 0 lets the Button consume the drag; 30 px lets the
	# ScrollContainer take over while short taps still activate the Button.
	_assert_eq(int(ProjectSettings.get_setting("gui/common/default_scroll_deadzone")), 30, "The project uses a 30 px touch scroll deadzone")
	var scroll_probe := ScrollContainer.new()
	scroll_probe.size = Vector2(400.0, 200.0)
	root.add_child(scroll_probe)
	await process_frame
	_assert_eq(scroll_probe.scroll_deadzone, 30, "Runtime ScrollContainers inherit the touch scroll deadzone")
	_assert_eq(scroll_probe.vertical_scroll_mode, ScrollContainer.SCROLL_MODE_AUTO, "Runtime lists keep automatic vertical scrolling")
	root.remove_child(scroll_probe)
	scroll_probe.queue_free()
	await process_frame
	_assert_true("_modal_scroll = ScrollContainer.new()" in mg_src and mg_src.count("ScrollContainer.new()") >= 4, "Modal, onboarding, phone and practice lists share the touch-scroll path")
	_assert_true("b.mouse_filter = Control.MOUSE_FILTER_PASS" in mg_src, "Modal buttons pass drag events to the shared touch-scroll container")
	_assert_true("func _enable_drag_scroll_content" in mg_src and "_enable_drag_scroll_content(_modal_list)" in mg_src and "mouse_filter == Control.MOUSE_FILTER_STOP" in mg_src, "Modal cards and panels pass drags to the shared ScrollContainer")
	_assert_true("not (c is LineEdit)" in mg_src and "not (c is TextEdit)" in mg_src and "not (c is Range)" in mg_src, "Drag pass-through leaves text fields and sliders interactive")
	_assert_true("_enable_drag_scroll_content(ob_sc)" in mg_src and "_enable_drag_scroll_content(_phone_os_body)" in mg_src, "Onboarding and phone lists use the same drag-scroll content pass")
	# 109. Kantor Agensi ART: eighth walkable area with daily career consultation
	_assert_true(ResourceLoader.exists(CareerOffice.SCENE), "Career office reuses a real interior stage")
	_assert_eq(CareerOffice.TIPS.size(), 7, "Career office rotates seven bilingual tips")
	var office_tip_keys := {}
	var office_tip_ok := true
	for raw_office_tip in CareerOffice.TIPS:
		var office_tip: Dictionary = raw_office_tip
		var office_tip_id := String(office_tip.get("id", ""))
		var office_tip_en := String(office_tip.get("en", ""))
		office_tip_ok = office_tip_ok and office_tip_id.length() >= 30 and office_tip_en.length() >= 30
		office_tip_keys[office_tip_id] = true
	_assert_true(office_tip_ok and office_tip_keys.size() == 7, "Every career tip has substantial Indonesian and English copy")
	var office_walk: Rect2 = CareerOffice.WALK_RECT
	_assert_true(
		office_walk.has_point(Vector2(CareerOffice.PLAYER_SPAWN.x, CareerOffice.PLAYER_SPAWN.z)) and
		office_walk.has_point(Vector2(CareerOffice.EXIT_PORTAL_POS.x, CareerOffice.EXIT_PORTAL_POS.z)) and
		office_walk.has_point(Vector2(CareerOffice.BOARD_PORTAL_POS.x, CareerOffice.BOARD_PORTAL_POS.z)),
		"Career office spawn, exit and board portals sit inside the walkable room"
	)
	var office_tip_day8: Dictionary = CareerOffice.tip_for_day(8)
	_assert_eq(String(office_tip_day8.get("id", "")), String((CareerOffice.TIPS[0] as Dictionary).get("id", "")), "Career tips wrap after seven days")

	var office_save: Dictionary = Progression.create_player_save()
	_assert_eq(int(office_save.get("career_office_day", -1)), 0, "New saves start with no career consultation")
	var office_tampered: Dictionary = office_save.duplicate(true)
	office_tampered["career_office_day"] = -5
	var office_clean: Dictionary = SaveStore.deserialize(SaveStore.serialize(office_tampered))
	_assert_eq(int(office_clean.get("career_office_day", -1)), 0, "SaveStore clamps a negative career consultation day")
	office_tampered["career_office_day"] = 7
	office_clean = SaveStore.deserialize(SaveStore.serialize(office_tampered))
	_assert_eq(int(office_clean.get("career_office_day", -1)), 7, "SaveStore preserves a valid career consultation day")

	office_save["day"] = 1
	office_save["xp"] = 0
	office_save["mood"] = 60
	office_save["balance_rp"] = 12345
	var office_consult: Dictionary = CareerOffice.consult(office_save, 1)
	_assert_true(bool(office_consult.get("ok", false)), "A first daily career consultation succeeds")
	var office_after: Dictionary = office_consult["save"]
	_assert_true(int(office_after["xp"]) == 4 and int(office_after["mood"]) == 63 and int(office_after["balance_rp"]) == 12345, "Career consultation grants 4 XP and 3 mood without charging cash")
	_assert_true(int(office_consult.get("xp_gain", 0)) == 4 and int(office_consult.get("mood_gain", 0)) == 3 and int(office_after["career_office_day"]) == 1, "Career consultation reports its rewards and stamps the day")
	var office_again: Dictionary = CareerOffice.consult(office_after, 1)
	_assert_true(not bool(office_again.get("ok", true)) and String(office_again.get("reason", "")) == "already_consulted", "A second career consultation on the same day is blocked")
	var office_day2: Dictionary = CareerOffice.consult(office_after, 2)
	var office_day2_save: Dictionary = office_day2["save"]
	_assert_true(bool(office_day2.get("ok", false)) and int(office_day2_save["xp"]) == 8 and int(office_day2_save["mood"]) == 66 and int(office_day2_save["career_office_day"]) == 2, "Career consultation is available again on the next day")
	var office_capped: Dictionary = office_after.duplicate(true)
	office_capped["career_office_day"] = 0
	office_capped["mood"] = 100
	office_capped["xp"] = 0
	var office_cap_result: Dictionary = CareerOffice.consult(office_capped, 1)
	var office_cap_save: Dictionary = office_cap_result["save"]
	_assert_true(bool(office_cap_result.get("ok", false)) and int(office_cap_save["mood"]) == 100 and int(office_cap_result.get("mood_gain", -1)) == 0, "Career consultation never raises mood above 100")

	var office_summary: Dictionary = CareerOffice.get_career_summary(Progression.create_player_save())
	var office_tier: Dictionary = office_summary["tier"]
	var office_next_tier: Dictionary = office_summary["next_tier"]
	_assert_true(String(office_tier.get("id", "")) == "kamar_kos" and String(office_next_tier.get("id", "")) == "kampung", "Career office reads the active tier and the next rung")
	_assert_true(int(office_summary.get("xp_to_next", 0)) == 80 and int(office_summary.get("certifications_total", 0)) == 5, "Career office reports XP to the next tier and the certification total")
	_assert_true(not (office_summary["next_certification"] as Dictionary).is_empty() and int(office_summary.get("next_certification_total", 0)) > 0, "Career office surfaces the next certification and its requirement count")
	var office_top_save: Dictionary = Progression.create_player_save()
	office_top_save["xp"] = 1400
	var office_top_summary: Dictionary = CareerOffice.get_career_summary(office_top_save)
	_assert_true((office_top_summary["next_tier"] as Dictionary).is_empty() and int(office_top_summary.get("xp_to_next", -1)) == 0, "Career office handles the top tier without a phantom next rung")

	var office_map: Array = ArtPortraits.get_map_destinations(Progression.create_player_save(), "office")
	var office_map_found := false
	var office_map_active := false
	for raw_office_node in office_map:
		var office_node: Dictionary = raw_office_node
		if String(office_node.get("action", "")) == "office":
			office_map_found = true
			office_map_active = bool(office_node.get("active", false))
	_assert_true(office_map_found and office_map_active, "The neighborhood map lists Kantor Agensi ART and marks it active")

	var office_board := CareerOfficeBoardScene.new()
	root.add_child(office_board)
	var office_board_save: Dictionary = Progression.create_player_save()
	office_board.setup(1, office_board_save, "id")
	var office_board_clicked := [0]
	office_board.consult_requested.connect(func(): office_board_clicked[0] += 1)
	var office_consult_button: Button = null
	for raw_office_button in office_board.find_children("*", "Button", true, false):
		var office_button := raw_office_button as Button
		if String(office_button.get_meta("career_action", "")) == "consult":
			office_consult_button = office_button
			break
	_assert_true(office_consult_button != null and not office_consult_button.disabled, "Career board offers an enabled consultation button")
	if office_consult_button != null:
		_assert_true(office_consult_button.text.contains("Konsultasi"), "Career consultation button is localised in Indonesian")
		office_consult_button.emit_signal("pressed")
	_assert_eq(int(office_board_clicked[0]), 1, "Career board emits a consultation request")
	office_board_save["career_office_day"] = 1
	office_board.setup(1, office_board_save, "en")
	var office_claimed_button: Button = null
	for raw_office_claimed in office_board.find_children("*", "Button", true, false):
		var office_claimed := raw_office_claimed as Button
		if String(office_claimed.get_meta("career_action", "")) == "consult":
			office_claimed_button = office_claimed
			break
	_assert_true(office_claimed_button != null and office_claimed_button.disabled and office_claimed_button.text.contains("Consulted"), "Career board disables and relabels the button after the daily consultation")
	office_board.queue_free()
	await process_frame
	_assert_true(CareerOfficeStageScene != null and ResourceLoader.exists("res://src/ui/career_office_board.gd"), "Career office stage and board scripts load")
	_assert_true(
		"const CareerOffice := preload(\"res://src/core/career_office.gd\")" in mg_src and
		"func _enter_office_mode" in mg_src and
		"func _open_office_modal" in mg_src and
		"func _consult_office" in mg_src and
		"elif act == \"office\" and not _in_shift" in mg_src and
		"\"enter_office\"" in mg_src,
		"main_game wires the career office entry, map action, board and consultation handler"
	)
	_assert_true(
		"var view_mode := \"street\" if _world_mode == \"market\" or _world_mode == \"garden\" else (\"home\" if _world_mode == \"hall\" or _world_mode == \"office\" or _world_mode == \"posyandu\" else _world_mode)" in mg_src and
		"_world_mode == \"warung\" or _world_mode == \"office\" or _world_mode == \"posyandu\"" in mg_src and
		"var place_row := GridContainer.new()" in mg_src,
		"Career office shares interior lighting, adaptive music and the responsive map grid"
	)

	# 110. Surat dari Kampung: twelve bilingual letters, timed unlocks, replies and a new phone app
	_assert_eq(VillageLetters.LETTERS.size(), 12, "Surat dari Kampung has twelve letters")
	var letter_ids := {}
	var letter_content_ok := true
	var letter_max_body_chars := 0
	for raw_letter in VillageLetters.LETTERS:
		var letter: Dictionary = raw_letter
		var letter_id := String(letter.get("id", ""))
		letter_ids[letter_id] = true
		var title_id := String(letter.get("title_id", ""))
		var title_en := String(letter.get("title_en", ""))
		var body_id := String(letter.get("body_id", ""))
		var body_en := String(letter.get("body_en", ""))
		letter_content_ok = letter_content_ok and letter_id != "" and title_id.length() >= 15 and title_en.length() >= 15 and body_id.length() >= 200 and body_en.length() >= 200 and String(letter.get("sender_id", "")) != "" and String(letter.get("sender_en", "")) != ""
		letter_max_body_chars = maxi(letter_max_body_chars, maxi(body_id.length(), body_en.length()))
		var replies: Array = letter.get("replies", [])
		if replies.size() != 2:
			letter_content_ok = false
		for raw_reply in replies:
			var reply: Dictionary = raw_reply
			letter_content_ok = letter_content_ok and String(reply.get("label_id", "")).length() >= 15 and String(reply.get("label_en", "")).length() >= 15 and String(reply.get("response_id", "")).length() >= 35 and String(reply.get("response_en", "")).length() >= 35
	_assert_true(letter_content_ok and letter_ids.size() == 12, "Every letter has distinct IDs, bilingual titles/bodies and two fully localised replies")
	_assert_true(letter_max_body_chars <= 360, "Letter bodies stay within the tested reading-length bound")

	var letters_save := Progression.create_player_save()
	_assert_true(int(letters_save.get("remittance_completed_day", -1)) == 0 and int(letters_save.get("letters_seen_count", -1)) == 0 and (letters_save.get("letters_replied", {}) as Dictionary).is_empty(), "New saves start with no letter history")
	letters_save["day"] = 7
	letters_save["balance_rp"] = 200000
	var letters_part := ArtWishlistStory.send_remittance(letters_save, 50000)
	letters_save = letters_part["save"]
	_assert_eq(VillageLetters.unlocked_count(letters_save, 7), 0, "Letters stay locked until the remittance goal is complete")
	var letters_done := ArtWishlistStory.send_remittance(letters_save, 100000)
	letters_save = letters_done["save"]
	_assert_eq(int(letters_save.get("remittance_completed_day", 0)), 7, "Completing the remittance goal records its completion day")
	_assert_eq(VillageLetters.unlocked_count(letters_save, 7), 1, "The first family letter arrives on the completion day")
	_assert_eq(VillageLetters.unlocked_count(letters_save, 9), 2, "The second letter arrives two days later")
	_assert_eq(VillageLetters.unlocked_count(letters_save, 29), 12, "All twelve letters are available after the final interval")
	_assert_eq(VillageLetters.unlocked_count(letters_save, 40), 12, "Letter unlocks cap at the twelve-letter collection")
	var letters_day9 := letters_save.duplicate(true)
	letters_day9["day"] = 9
	_assert_eq(VillageLetters.unread_count(letters_day9, 9), 2, "Unread count reflects newly unlocked letters")
	var letters_seen := VillageLetters.mark_seen(letters_day9, 9)
	var letters_seen_save: Dictionary = letters_seen["save"]
	_assert_true(bool(letters_seen.get("changed", false)) and int(letters_seen_save.get("letters_seen_count", 0)) == 2 and VillageLetters.unread_count(letters_seen_save, 9) == 0, "Opening the letters marks unlocked letters as seen")
	var letters_seen_again := VillageLetters.mark_seen(letters_seen_save, 9)
	_assert_true(not bool(letters_seen_again.get("changed", true)), "Marking an already-seen letter collection is idempotent")

	var letters_reply_save := letters_save.duplicate(true)
	letters_reply_save["day"] = 9
	letters_reply_save["mood"] = 60
	letters_reply_save["balance_rp"] = 50000
	var letters_reply := VillageLetters.reply(letters_reply_save, "letter_01", 1, 9)
	_assert_true(bool(letters_reply.get("ok", false)) and int((letters_reply["save"] as Dictionary).get("mood", 0)) == 62 and int(letters_reply.get("mood_gain", 0)) == 2, "Replying to a family letter grants +2 mood")
	_assert_eq(int((((letters_reply["save"] as Dictionary).get("letters_replied", {}) as Dictionary)).get("letter_01", -1)), 1, "The chosen reply is stored")
	_assert_eq(int((letters_reply["save"] as Dictionary).get("balance_rp", 0)), 50000, "Replying to a letter never changes the player's balance")
	var letters_repeat := VillageLetters.reply(letters_reply["save"], "letter_01", 0, 9)
	_assert_true(not bool(letters_repeat.get("ok", true)) and String(letters_repeat.get("reason", "")) == "already_replied", "A letter can only be replied to once")
	var letters_locked := VillageLetters.reply(letters_save, "letter_03", 0, 9)
	_assert_true(not bool(letters_locked.get("ok", true)) and String(letters_locked.get("reason", "")) == "letter_locked", "Locked letters cannot be replied to early")
	var letters_bad_reply := VillageLetters.reply(letters_reply_save, "letter_01", 4, 9)
	_assert_true(not bool(letters_bad_reply.get("ok", true)) and String(letters_bad_reply.get("reason", "")) == "invalid_reply", "An invalid reply index is rejected")
	var letters_bad_letter := VillageLetters.reply(letters_reply_save, "letter_missing", 0, 9)
	_assert_true(not bool(letters_bad_letter.get("ok", true)) and String(letters_bad_letter.get("reason", "")) == "unknown_letter", "An unknown letter ID is rejected")

	var letters_tampered := letters_save.duplicate(true)
	letters_tampered["day"] = 15
	letters_tampered["remittance_completed_day"] = 99
	letters_tampered["letters_seen_count"] = 999
	letters_tampered["letters_replied"] = {"letter_01": 1, "letter_02": 99, "letter_fake": 0}
	var letters_clean: Dictionary = SaveStore.deserialize(SaveStore.serialize(letters_tampered))
	_assert_eq(int(letters_clean.get("remittance_completed_day", 0)), 15, "SaveStore clamps the remittance completion day to the current day")
	_assert_eq(int(letters_clean.get("letters_seen_count", 0)), 12, "SaveStore caps the seen-letter count at the collection size")
	_assert_true((letters_clean.get("letters_replied", {}) as Dictionary).has("letter_01") and not (letters_clean.get("letters_replied", {}) as Dictionary).has("letter_02") and not (letters_clean.get("letters_replied", {}) as Dictionary).has("letter_fake"), "SaveStore keeps only valid letter reply records")
	var letters_migrate := Progression.create_player_save()
	letters_migrate["day"] = 4
	letters_migrate["unlocked_wishlist"] = ["kirim_kampung"]
	letters_migrate["remittance_completed_day"] = 0
	var letters_migrated: Dictionary = SaveStore.deserialize(SaveStore.serialize(letters_migrate))
	_assert_eq(int(letters_migrated.get("remittance_completed_day", 0)), 4, "Old completed remittance saves get a safe completion-day migration")
	var letters_negative := Progression.create_player_save()
	letters_negative["letters_seen_count"] = -5
	letters_negative["letters_replied"] = {"letter_01": 0}
	var letters_negative_clean: Dictionary = SaveStore.deserialize(SaveStore.serialize(letters_negative))
	_assert_true(int(letters_negative_clean.get("letters_seen_count", -1)) == 0 and (letters_negative_clean.get("letters_replied", {}) as Dictionary).is_empty(), "An incomplete remittance save cannot retain letter progress")

	var letters_board := VillageLettersBoardScene.new()
	root.add_child(letters_board)
	var letters_board_save := letters_save.duplicate(true)
	letters_board_save["day"] = 29
	letters_board.setup(letters_board_save, "id", "letter_01")
	await process_frame
	var letters_board_text := ""
	for raw_label in letters_board.find_children("*", "Label", true, false):
		letters_board_text += String((raw_label as Label).text) + " "
	_assert_true("Surat 1 dari 12" in letters_board_text and "Seragam Kebesaran" in letters_board_text and "Sari, adikmu sudah resmi sekolah." in letters_board_text, "The letters board renders the selected Indonesian letter")
	var letters_clicked := [0]
	letters_board.reply_requested.connect(func(_letter_id: String, _reply_index: int): letters_clicked[0] += 1)
	var letters_reply_button: Button = null
	for raw_button in letters_board.find_children("*", "Button", true, false):
		var letters_button := raw_button as Button
		if letters_button.has_meta("letter_reply_index"):
			letters_reply_button = letters_button
			break
	_assert_true(letters_reply_button != null and not letters_reply_button.disabled, "The board exposes enabled reply buttons for an unanswered letter")
	if letters_reply_button != null:
		letters_reply_button.emit_signal("pressed")
	_assert_eq(int(letters_clicked[0]), 1, "The letters board emits a reply request")
	letters_board.setup(letters_board_save, "id", "letter_12")
	await process_frame
	var letters_next_button: Button = null
	for raw_next_button in letters_board.find_children("*", "Button", true, false):
		var letters_next_candidate := raw_next_button as Button
		if String(letters_next_candidate.get_meta("letters_nav", "")) == "next":
			letters_next_button = letters_next_candidate
			break
	_assert_true(letters_next_button != null and letters_next_button.disabled, "Next-letter navigation is disabled at the latest unlocked letter")
	var letters_replied_save := letters_board_save.duplicate(true)
	letters_replied_save["letters_replied"] = {"letter_12": 0}
	letters_board.setup(letters_replied_save, "en", "letter_12")
	await process_frame
	var letters_replied_text := ""
	for raw_replied_label in letters_board.find_children("*", "Label", true, false):
		letters_replied_text += String((raw_replied_label as Label).text) + " "
	_assert_true("Your reply" in letters_replied_text and "News from home" in letters_replied_text and "I miss you too." in letters_replied_text, "A replied English letter shows the chosen reply and the family response")
	var letters_reply_buttons_after := 0
	for raw_replied_button in letters_board.find_children("*", "Button", true, false):
		if (raw_replied_button as Button).has_meta("letter_reply_index"):
			letters_reply_buttons_after += 1
	_assert_eq(letters_reply_buttons_after, 0, "Reply controls are hidden after the letter is answered")
	var letters_locked_board := Progression.create_player_save()
	letters_board.setup(letters_locked_board, "en")
	await process_frame
	var letters_locked_text := ""
	for raw_locked_label in letters_board.find_children("*", "Label", true, false):
		letters_locked_text += String((raw_locked_label as Label).text) + " "
	_assert_true("No letters yet" in letters_locked_text and "Village Remittance" in letters_locked_text, "The board explains how to unlock family letters before the goal is complete")
	letters_board.queue_free()
	await process_frame
	_assert_true(
		"const VillageLetters := preload(\"res://src/core/village_letters.gd\")" in mg_src and
		"func _open_village_letters_modal" in mg_src and
		"func _reply_village_letter" in mg_src and
		"\"id\": \"letters\"" in mg_src and
		"func _open_village_letters_modal" in mg_src and
		"VillageLetters.unread_count" in mg_src and
		"VillageLetters.reply(_save" in mg_src,
		"main_game registers Surat Kampung, opens the letters modal, replies through the core and counts unread letters"
	)
	var letters_save_src := FileAccess.get_file_as_string("res://src/core/save_store.gd")
	var letters_prog_src := FileAccess.get_file_as_string("res://src/core/progression.gd")
	_assert_true("remittance_completed_day" in letters_save_src and "letters_seen_count" in letters_save_src and "letters_replied" in letters_save_src and "remittance_completed_day" in letters_prog_src and "letters_replied" in letters_prog_src, "Letters and remittance completion persist through the save schema and sanitizer")

	# 111. Accessibility: Text & UI Size scales the whole interface and persists safely
	_assert_true(ArtSettings.UI_SCALE_VALUES.size() == 3 and "100" in ArtSettings.UI_SCALE_VALUES and "115" in ArtSettings.UI_SCALE_VALUES and "130" in ArtSettings.UI_SCALE_VALUES, "The Text & UI Size setting offers 100, 115 and 130 percent")
	_assert_eq(ArtSettings.sanitize_ui_scale("115"), "115", "A supported UI scale is preserved")
	_assert_eq(ArtSettings.sanitize_ui_scale("tiny"), "100", "An unknown UI scale falls back to 100 percent")
	_assert_eq(ArtSettings.sanitize_ui_scale(null), "100", "A missing UI scale falls back to 100 percent")
	_assert_eq(ArtSettings.next_ui_scale("100"), "115", "The Text & UI Size cycle moves from 100 to 115")
	_assert_eq(ArtSettings.next_ui_scale("115"), "130", "The Text & UI Size cycle moves from 115 to 130")
	_assert_eq(ArtSettings.next_ui_scale("130"), "100", "The Text & UI Size cycle wraps from 130 to 100")
	_assert_eq(ArtSettings.next_ui_scale("broken"), "115", "The Text & UI Size cycle sanitizes before advancing")
	var ui_scale_new: Dictionary = Progression.create_player_save()
	_assert_true(ui_scale_new.has("ui_scale") and String(ui_scale_new["ui_scale"]) == "100", "New saves include the 100 percent UI scale")
	var ui_scale_saved: Dictionary = SaveStore.sanitize({"ui_scale": "130"})
	_assert_eq(String(ui_scale_saved.get("ui_scale", "")), "130", "SaveStore preserves a valid UI scale")
	var ui_scale_bad: Dictionary = SaveStore.sanitize({"ui_scale": "900"})
	_assert_eq(String(ui_scale_bad.get("ui_scale", "")), "100", "SaveStore rejects an invalid UI scale")
	var ui_scale_round: Dictionary = SaveStore.deserialize(SaveStore.serialize(ui_scale_saved))
	_assert_eq(String(ui_scale_round.get("ui_scale", "")), "130", "The UI scale survives a save round-trip")
	_assert_true("Text & UI Size" in mg_src and "btn_ui_scale" in mg_src and "Settings.next_ui_scale" in mg_src and "func _apply_ui_scale" in mg_src, "Settings exposes the Text & UI Size cycle")
	_assert_true("_apply_ui_scale()" in mg_src and "Settings.apply_ui_scale(get_window()" in mg_src, "Main game applies the saved UI scale at boot and after reset")
	var ui_scale_before := root.content_scale_factor
	ArtSettings.apply_ui_scale(root, "115")
	_assert_true(absf(root.content_scale_factor - 1.15) < 0.001, "Applying 115 percent sets the window content scale factor")
	ArtSettings.apply_ui_scale(root, "130")
	_assert_true(absf(root.content_scale_factor - 1.30) < 0.001, "Applying 130 percent sets the window content scale factor")
	ArtSettings.apply_ui_scale(root, "invalid")
	_assert_true(absf(root.content_scale_factor - 1.0) < 0.001, "An invalid UI scale restores the default content scale factor")
	root.content_scale_factor = ui_scale_before
	var ui_scale_game = (load("res://scenes/main_game.tscn") as PackedScene).instantiate()
	ui_scale_game._skip_onboarding = true
	root.add_child(ui_scale_game)
	for _ui_scale_frame in range(3):
		await process_frame
	ui_scale_game._save["ui_scale"] = "130"
	ui_scale_game._apply_ui_scale()
	_assert_true(absf(root.content_scale_factor - 1.30) < 0.001, "The in-game Text & UI Size control applies the global UI scale")
	root.content_scale_factor = ui_scale_before
	ui_scale_game.queue_free()
	await process_frame

	# 112. Posyandu Melati: ninth walkable area, ten days of toddler growth records and a daily weigh-in board
	_assert_eq(Posyandu.record_count(), 30, "Posyandu Melati rotates thirty child growth records")
	_assert_eq(Posyandu.DAILY_RECORDS.size(), 10, "Posyandu Melati rotates ten days of records")
	var posy_trend_ok := true
	var posy_names := {}
	for posy_day in range(1, 11):
		var posy_day_records: Array = Posyandu.records_for_day(posy_day)
		if posy_day_records.size() != Posyandu.CHILDREN_PER_DAY:
			posy_trend_ok = false
		for raw_posy_record in posy_day_records:
			var posy_record: Dictionary = raw_posy_record
			var posy_prev := int(posy_record.get("weight_prev_g", 0))
			var posy_now := int(posy_record.get("weight_now_g", 0))
			var posy_expected := "up" if posy_now > posy_prev else ("down" if posy_now < posy_prev else "same")
			posy_trend_ok = posy_trend_ok and String(posy_record.get("trend", "")) == posy_expected
			posy_names[String(posy_record.get("name", ""))] = true
	_assert_true(posy_trend_ok, "Every Posyandu day has three children and a weight-derived trend")
	_assert_eq(posy_names.size(), 30, "Thirty distinct names populate the Posyandu rotation")
	var posy_day_one: Array = Posyandu.records_for_day(1)
	var posy_day_eleven: Array = Posyandu.records_for_day(11)
	_assert_eq(String((posy_day_eleven[0] as Dictionary).get("child_id", "")), String((posy_day_one[0] as Dictionary).get("child_id", "")), "Posyandu records wrap after ten days")
	_assert_eq(Posyandu.trend_label("up", "id"), "Naik", "The upward trend is labelled in Indonesian")
	_assert_eq(Posyandu.trend_label("same", "en"), "Same", "The steady trend is labelled in English")
	_assert_eq(Posyandu.trend_label("down", "id"), "Turun", "The downward trend is labelled in Indonesian")
	_assert_eq(Posyandu.TIPS.size(), 5, "Posyandu rotates five health notes")
	var posy_tip_keys := {}
	var posy_tips_ok := true
	for raw_posy_tip in Posyandu.TIPS:
		var posy_tip: Dictionary = raw_posy_tip
		var posy_tip_id := String(posy_tip.get("id", ""))
		var posy_tip_en := String(posy_tip.get("en", ""))
		posy_tips_ok = posy_tips_ok and posy_tip_id.length() >= 40 and posy_tip_en.length() >= 40
		posy_tip_keys[posy_tip_id] = true
	_assert_true(posy_tips_ok and posy_tip_keys.size() == 5, "Every Posyandu health note has substantial Indonesian and English copy")
	_assert_eq(String(Posyandu.tip_for_day(6).get("id", "")), String(Posyandu.tip_for_day(1).get("id", "")), "Posyandu notes wrap after five days")

	var posy_walk: Rect2 = Posyandu.WALK_RECT
	_assert_true(
		posy_walk.has_point(Vector2(Posyandu.PLAYER_SPAWN.x, Posyandu.PLAYER_SPAWN.z)) and
		posy_walk.has_point(Vector2(Posyandu.EXIT_PORTAL_POS.x, Posyandu.EXIT_PORTAL_POS.z)) and
		posy_walk.has_point(Vector2(Posyandu.BOARD_PORTAL_POS.x, Posyandu.BOARD_PORTAL_POS.z)),
		"Posyandu spawn, exit and board portals sit inside the walkable room"
	)

	var posy_save: Dictionary = Progression.create_player_save()
	_assert_true(int(posy_save.get("posyandu_day", -1)) == 0 and int(posy_save.get("posyandu_records", -1)) == 0, "New saves start with no Posyandu visit or records")
	var posy_tampered: Dictionary = posy_save.duplicate(true)
	posy_tampered["posyandu_day"] = -4
	posy_tampered["posyandu_records"] = -3
	var posy_clean: Dictionary = SaveStore.deserialize(SaveStore.serialize(posy_tampered))
	_assert_true(int(posy_clean.get("posyandu_day", -1)) == 0 and int(posy_clean.get("posyandu_records", -1)) == 0, "SaveStore clamps negative Posyandu fields")
	posy_tampered["posyandu_day"] = 6
	posy_tampered["posyandu_records"] = 12
	posy_clean = SaveStore.deserialize(SaveStore.serialize(posy_tampered))
	_assert_true(int(posy_clean.get("posyandu_day", -1)) == 6 and int(posy_clean.get("posyandu_records", -1)) == 12, "SaveStore preserves valid Posyandu fields")
	posy_tampered["posyandu_records"] = 999999
	posy_clean = SaveStore.deserialize(SaveStore.serialize(posy_tampered))
	_assert_true(int(posy_clean.get("posyandu_records", -1)) == Posyandu.MAX_RECORDS, "SaveStore caps the Posyandu record count")

	posy_save["day"] = 1
	posy_save["xp"] = 0
	posy_save["mood"] = 60
	posy_save["balance_rp"] = 12345
	var posy_day1_answers: Array = []
	for raw_posy_answer in Posyandu.records_for_day(1):
		posy_day1_answers.append(String((raw_posy_answer as Dictionary).get("trend", "")))
	var posy_incomplete: Dictionary = Posyandu.record(posy_save, 1, ["up"])
	_assert_true(not bool(posy_incomplete.get("ok", true)) and String(posy_incomplete.get("reason", "")) == "incomplete", "An incomplete Posyandu answer set is rejected")
	var posy_result: Dictionary = Posyandu.record(posy_save, 1, posy_day1_answers)
	_assert_true(bool(posy_result.get("ok", false)) and int(posy_result.get("correct", 0)) == 3, "A fully correct Posyandu visit is recorded")
	var posy_after: Dictionary = posy_result["save"]
	_assert_true(int(posy_after["xp"]) == 4 and int(posy_after["mood"]) == 63 and int(posy_after["balance_rp"]) == 12345, "A perfect Posyandu visit grants 4 XP and 3 mood without charging cash")
	_assert_true(int(posy_result.get("xp_gain", 0)) == 4 and int(posy_result.get("mood_gain", 0)) == 3 and int(posy_after["posyandu_day"]) == 1 and int(posy_after["posyandu_records"]) == 3, "Posyandu reports its rewards and stamps the day and three child records")
	_assert_true(Posyandu.recorded_today(posy_after, 1) and not Posyandu.recorded_today(posy_after, 2), "Posyandu is available again on the next day")
	var posy_again: Dictionary = Posyandu.record(posy_after, 1, posy_day1_answers)
	_assert_true(not bool(posy_again.get("ok", true)) and String(posy_again.get("reason", "")) == "already_recorded", "A second Posyandu visit on the same day is blocked")
	var posy_partial: Dictionary = Posyandu.record(posy_after, 2, ["up", "up", "down"])
	var posy_partial_save: Dictionary = posy_partial["save"]
	_assert_true(bool(posy_partial.get("ok", false)) and int(posy_partial.get("correct", -1)) == 1, "A partial Posyandu answer set is still scored")
	_assert_true(int(posy_partial_save["xp"]) == 5 and int(posy_partial_save["mood"]) == 64 and int(posy_partial_save["posyandu_records"]) == 6, "A partial Posyandu visit still earns participation rewards and saves three observations")
	var posy_cap: Dictionary = posy_save.duplicate(true)
	posy_cap["mood"] = 100
	posy_cap["posyandu_day"] = 0
	posy_cap["posyandu_records"] = 0
	var posy_cap_result: Dictionary = Posyandu.record(posy_cap, 1, posy_day1_answers)
	_assert_true(bool(posy_cap_result.get("ok", false)) and int(posy_cap_result["save"]["mood"]) == 100 and int(posy_cap_result.get("mood_gain", -1)) == 0, "Posyandu never raises mood above 100")

	var posy_map: Array = ArtPortraits.get_map_destinations(Progression.create_player_save(), "posyandu")
	var posy_map_found := false
	var posy_map_active := false
	for raw_posy_node in posy_map:
		var posy_node: Dictionary = raw_posy_node
		if String(posy_node.get("action", "")) == "posyandu":
			posy_map_found = true
			posy_map_active = bool(posy_node.get("active", false))
	_assert_true(posy_map_found and posy_map_active, "The neighborhood map lists Posyandu Melati and marks it active")
	_assert_true(ResourceLoader.exists(Posyandu.SCENE) and PosyanduStageScene != null, "Posyandu Melati reuses a real interior stage")
	var posy_stage_src := FileAccess.get_file_as_string("res://src/scenes/posyandu_stage.gd")
	_assert_true("func build" in posy_stage_src and "POSYANDU MELATI" in posy_stage_src and "func _build_scale" in posy_stage_src and "func _build_handwash" in posy_stage_src, "Posyandu stage builds its own health-post dressing and weighing scale")

	var posy_board := PosyanduBoardScene.new()
	root.add_child(posy_board)
	var posy_board_save: Dictionary = Progression.create_player_save()
	posy_board.setup(1, posy_board_save, "id")
	var posy_board_answers := []
	posy_board.record_requested.connect(func(answers: Array): posy_board_answers.append(answers))
	var posy_child_buttons: Array = []
	var posy_save_button: Button = null
	for raw_posy_button in posy_board.find_children("*", "Button", true, false):
		var posy_button := raw_posy_button as Button
		if posy_button.has_meta("posyandu_child_index"):
			posy_child_buttons.append(posy_button)
		elif String(posy_button.get_meta("posyandu_action", "")) == "save":
			posy_save_button = posy_button
	_assert_true(posy_child_buttons.size() == 3 and posy_save_button != null and posy_save_button.disabled, "Posyandu board presents three trend controls and starts with Save disabled")
	_assert_true(posy_save_button != null and posy_save_button.text == "Simpan Catatan", "The Indonesian Posyandu board labels its save control")
	for raw_posy_cycle in posy_child_buttons:
		(raw_posy_cycle as Button).emit_signal("pressed")
	_assert_true(posy_save_button != null and not posy_save_button.disabled, "Choosing a trend for every child enables Save")
	if posy_save_button != null:
		posy_save_button.emit_signal("pressed")
	_assert_eq(posy_board_answers.size(), 1, "Posyandu board emits one answer set on save")
	if posy_board_answers.size() == 1:
		_assert_eq((posy_board_answers[0] as Array).size(), 3, "The Posyandu answer set covers all three children")
		_assert_eq(String(posy_board_answers[0][0]), "up", "The first child record selects the upward trend first")
		_assert_eq(String(posy_board_answers[0][1]), "up", "The second child record selects the upward trend first")
		_assert_eq(String(posy_board_answers[0][2]), "up", "The third child record selects the upward trend first")

	var posy_en_board := PosyanduBoardScene.new()
	root.add_child(posy_en_board)
	posy_en_board.setup(2, Progression.create_player_save(), "en")
	var posy_en_labels := ""
	for raw_posy_en_label in posy_en_board.find_children("*", "Label", true, false):
		posy_en_labels += String((raw_posy_en_label as Label).text) + " "
	_assert_true("Posyandu Melati weighs toddlers" in posy_en_labels and "Posyandu Note" in posy_en_labels and "Three correct answers" in posy_en_labels, "The English Posyandu board has bilingual copy")
	var posy_en_save_button: Button = null
	for raw_posy_en_button in posy_en_board.find_children("*", "Button", true, false):
		var posy_en_button := raw_posy_en_button as Button
		if String(posy_en_button.text) == "Save Notes":
			posy_en_save_button = posy_en_button
	_assert_true(posy_en_save_button != null and posy_en_save_button.disabled, "The English Posyandu board localises the Save Notes control and holds it until all children are chosen")

	var posy_recorded_board := PosyanduBoardScene.new()
	root.add_child(posy_recorded_board)
	posy_recorded_board.setup(1, posy_after, "en", posy_result)
	var posy_recorded_text := ""
	var posy_recorded_controls := 0
	var posy_recorded_enabled := 0
	for raw_posy_recorded_label in posy_recorded_board.find_children("*", "Label", true, false):
		posy_recorded_text += String((raw_posy_recorded_label as Label).text) + " "
	for raw_posy_recorded_button in posy_recorded_board.find_children("*", "Button", true, false):
		var posy_recorded_button := raw_posy_recorded_button as Button
		if posy_recorded_button.has_meta("posyandu_child_index"):
			posy_recorded_controls += 1
			if not posy_recorded_button.disabled:
				posy_recorded_enabled += 1
	_assert_true(posy_recorded_controls == 3 and posy_recorded_enabled == 0, "A recorded Posyandu day locks all child trend controls")
	_assert_true("Correct 3 of 3" in posy_recorded_text and "Correct trend" in posy_recorded_text and "Growth records saved: 3" in posy_recorded_text, "A recorded Posyandu day shows the score, correct trends and saved count")
	posy_board.queue_free()
	posy_en_board.queue_free()
	posy_recorded_board.queue_free()
	await process_frame

	var posy_mg_src := FileAccess.get_file_as_string("res://src/scenes/main_game.gd")
	var posy_qa_src := FileAccess.get_file_as_string("res://tests/qa_metrics.gd")
	_assert_true(
		"const Posyandu := preload(\"res://src/core/posyandu.gd\")" in posy_mg_src and
		"func _enter_posyandu_mode" in posy_mg_src and
		"PosyanduStage.build(stage_root)" in posy_mg_src and
		"_spawn_portal(\"enter_posyandu\"" in posy_mg_src and
		"_spawn_portal(\"papan_tumbuh\"" in posy_mg_src and
		"_spawn_portal(\"exit_posyandu\"" in posy_mg_src and
		"func _open_posyandu_modal" in posy_mg_src and
		"func _record_posyandu" in posy_mg_src and
		"elif act == \"posyandu\" and not _in_shift" in posy_mg_src,
		"main_game wires Posyandu Melati entry, map action, board and recording handler"
	)
	_assert_true("_enter_posyandu_mode" in posy_qa_src and "\"posyandu\": game._open_posyandu_modal()" in posy_qa_src, "Posyandu Melati is in the ten-stage performance sweep and modal audits")
	_assert_true("posyandu_day" in FileAccess.get_file_as_string("res://src/core/save_store.gd") and "posyandu_records" in FileAccess.get_file_as_string("res://src/core/progression.gd"), "Posyandu day and record count persist through the save schema and sanitizer")

	# 113. Accessibility: self-voicing narration, screen-reader semantics and OS reduce-motion support
	_assert_eq(ArtAccessibility.clean_speech("  ★  Papan Rezeki\n  & Misi  "), "Papan Rezeki & Misi", "Narrator text strips decorative glyphs and excess whitespace")
	_assert_eq(ArtAccessibility.clean_speech("[b]Halo[/b] [color=red]dunia[/color]"), "Halo dunia", "Narrator text strips BBCode markup")
	_assert_eq(ArtAccessibility.clean_speech(null), "", "Narrator text handles a missing value")
	var a11y_long := "A".repeat(400)
	_assert_true(ArtAccessibility.clean_speech(a11y_long).length() <= ArtAccessibility.SPEECH_MAX_CHARS, "Narrator text keeps a bounded length")
	var a11y_voices := [
		{"id": "en-voice", "name": "English", "language": "en-US"},
		{"id": "id-voice", "name": "Indonesian", "language": "id-ID"},
		{"id": "fr-voice", "name": "French", "language": "fr-FR"},
	]
	_assert_eq(ArtAccessibility.choose_voice(a11y_voices, "id"), "id-voice", "The narrator prefers an Indonesian system voice for Indonesian")
	_assert_eq(ArtAccessibility.choose_voice(a11y_voices, "en"), "en-voice", "The narrator prefers an English system voice for English")
	_assert_eq(ArtAccessibility.choose_voice([{"id": "fr-voice", "language": "fr-FR"}], "id"), "fr-voice", "The narrator falls back to any system voice when the preferred language is missing")
	_assert_eq(ArtAccessibility.choose_voice([], "id"), "", "No system voice yields no narrator voice")
	_assert_true(ArtAccessibility.os_flag_is_on(1) and not ArtAccessibility.os_flag_is_on(0) and not ArtAccessibility.os_flag_is_on(-1), "OS accessibility flags resolve correctly")
	var a11y_button := Button.new()
	a11y_button.text = "★ Bacakan UI"
	_assert_eq(ArtAccessibility.speech_name_for(a11y_button), "Bacakan UI", "Button text becomes a clean narrator label")
	a11y_button.accessibility_name = "Mulai sesi"
	_assert_eq(ArtAccessibility.speech_name_for(a11y_button), "Mulai sesi", "An explicit accessibility name overrides visible button text")
	var a11y_tooltip_control := Control.new()
	a11y_tooltip_control.tooltip_text = "Petunjuk kontrol"
	_assert_eq(ArtAccessibility.speech_name_for(a11y_tooltip_control), "Petunjuk kontrol", "A tooltip names a textless control for the narrator")
	a11y_button.free()
	a11y_tooltip_control.free()
	var a11y_prefs: Dictionary = ArtAccessibility.system_preferences()
	_assert_true(a11y_prefs.has("screen_reader") and a11y_prefs.has("reduce_motion") and a11y_prefs.has("reduce_transparency") and a11y_prefs.has("increase_contrast"), "System accessibility preferences expose all four platform signals")

	var a11y_save: Dictionary = Progression.create_player_save()
	_assert_true(a11y_save.has("read_aloud") and not bool(a11y_save["read_aloud"]), "New saves start with narration off")
	var a11y_saved: Dictionary = SaveStore.sanitize({"read_aloud": true})
	_assert_true(bool(a11y_saved.get("read_aloud", false)), "SaveStore preserves read_aloud")
	var a11y_default: Dictionary = SaveStore.sanitize({})
	_assert_true(not bool(a11y_default.get("read_aloud", true)), "SaveStore defaults read_aloud off")
	var a11y_round: Dictionary = SaveStore.deserialize(SaveStore.serialize(a11y_saved))
	_assert_true(bool(a11y_round.get("read_aloud", false)), "read_aloud survives a save round-trip")

	var a11y_game = (load("res://scenes/main_game.tscn") as PackedScene).instantiate()
	a11y_game._skip_onboarding = true
	root.add_child(a11y_game)
	for _a11y_frame in range(3):
		await process_frame
	a11y_game._save["reduce_motion"] = false
	a11y_game._system_accessibility["reduce_motion"] = true
	_assert_true(a11y_game._reduce_motion_enabled(), "An OS reduce-motion preference enables reduced camera motion")
	a11y_game._system_accessibility["reduce_motion"] = false
	_assert_true(not a11y_game._reduce_motion_enabled(), "Manual reduce-motion stays off when the OS preference clears")
	a11y_game._save["reduce_motion"] = true
	_assert_true(a11y_game._reduce_motion_enabled(), "The manual reduce-motion setting still enables reduced camera motion")
	a11y_game._save["reduce_motion"] = false
	_assert_true(a11y_game._toast_lbl.accessibility_live == ArtAccessibility.ACCESSIBILITY_LIVE_POLITE, "The toast label is a polite accessibility live region")
	_assert_true(a11y_game._modal_title.accessibility_live == ArtAccessibility.ACCESSIBILITY_LIVE_POLITE, "The modal title is a polite accessibility live region")
	_assert_true(a11y_game._dlg_body.accessibility_live == ArtAccessibility.ACCESSIBILITY_LIVE_POLITE, "Dialogue text is a polite accessibility live region")
	_assert_true(String(a11y_game._bar_energy.accessibility_name) != "" and String(a11y_game._bar_mood.accessibility_name) != "", "HUD energy and mood bars carry accessible names")
	a11y_game._open_settings_modal()
	await process_frame
	_assert_true(not String(a11y_game._btn_modal_close.accessibility_name).is_empty(), "The modal close control has an accessible name")
	var a11y_settings_button: Button = null
	for raw_a11y_setting in a11y_game._modal_card.find_children("*", "Button", true, false):
		var a11y_setting := raw_a11y_setting as Button
		if a11y_setting.text.begins_with("Bacakan UI"):
			a11y_settings_button = a11y_setting
			break
	_assert_true(a11y_settings_button != null, "Settings exposes the Bacakan UI narrator control")
	if a11y_settings_button != null:
		_assert_true("Bacakan UI:" in a11y_settings_button.text, "The narrator control reports its state or system-voice availability")
	a11y_game.queue_free()
	await process_frame

	var a11y_mg_src := FileAccess.get_file_as_string("res://src/scenes/main_game.gd")
	_assert_true("func _speak_ui" in a11y_mg_src and "ArtAccessibility.speak" in a11y_mg_src and "gui_focus_changed.connect" in a11y_mg_src and "ArtAccessibility.system_preferences" in a11y_mg_src, "Main game wires narration, focus announcements and OS accessibility preferences")
	_assert_true("\"Read UI Aloud: On\"" in a11y_mg_src and "\"Read UI Aloud: Off\"" in a11y_mg_src and "No system voice" in a11y_mg_src, "Settings exposes the narrator toggle and its system-voice availability state")
	_assert_true("_modal_title.accessibility_live = ArtAccessibility.ACCESSIBILITY_LIVE_POLITE" in a11y_mg_src and "_toast_lbl.accessibility_live = ArtAccessibility.ACCESSIBILITY_LIVE_POLITE" in a11y_mg_src and "_dlg_body.accessibility_live = ArtAccessibility.ACCESSIBILITY_LIVE_POLITE" in a11y_mg_src, "Modal titles, toasts and dialogue are live regions for screen readers")

	print("GODOT TDD RESULT: %d passed, %d failed" % [_passed, _failed])
	quit(0 if _failed == 0 else 1)
