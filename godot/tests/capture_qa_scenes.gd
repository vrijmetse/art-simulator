extends SceneTree

const MainScene := preload("res://scenes/main_game.tscn")
const PasarPagi := preload("res://src/core/pasar_pagi.gd")
const BalaiWarga := preload("res://src/core/balai_warga.gd")
const TamanBibit := preload("res://src/core/taman_bibit.gd")
const DEFAULT_OUT := "/home/ubuntu/.hermes/profiles/dsa-commerce/cache/scratch/qa_vision"

func _snap(out_dir: String, name: String) -> void:
	await process_frame
	await process_frame
	var img := root.get_viewport().get_texture().get_image()
	if img != null:
		img.save_png("%s/%s.png" % [out_dir, name])
		print("QA_VIS_SAVED:", name)

func _initialize() -> void:
	var env_tmp := OS.get_environment("TMPDIR")
	var out_dir := (env_tmp if not env_tmp.is_empty() else "/tmp") + "/qa_vision"
	var args := OS.get_cmdline_user_args()
	for i in range(args.size()):
		if args[i] == "--out" and i + 1 < args.size():
			out_dir = args[i + 1]
	DirAccess.make_dir_recursive_absolute(out_dir)

	var game := MainScene.instantiate()
	game._skip_onboarding = true
	root.add_child(game)
	for _i in range(4):
		await process_frame

	# 0. Flagship title cover
	game._title_entrance_played = true
	game._open_title_screen()
	await _snap(out_dir, "qa_vis_title_1280")

	# 1. Onboarding (inward Kos camera + Variant A UI + adult mh_3183 character)
	game._open_onboarding()
	await process_frame
	await _snap(out_dir, "qa_vis_onboarding_1280")

	# 2. Home HUD
	game._finish_onboarding()
	# Capture the post-intro HUD; advancing the real intro would auto-open the guide.
	game._dlg_queue.clear()
	game._dlg_on_done = Callable()
	if game._dialogue_bar != null:
		game._dialogue_bar.visible = false
	if game._modal_backdrop != null:
		game._modal_backdrop.visible = false
	game._refresh_hud()
	await _snap(out_dir, "qa_vis_home_1280")

	# 2a. Storybook idle framing: camera eases in after the room settles
	await create_timer(3.3).timeout
	await _snap(out_dir, "qa_vis_home_hero_1280")

	# 2a-ii. Emote wheel and a selected pose
	var emote_tutorial_was_visible: bool = game._tutorial_panel != null and game._tutorial_panel.visible
	var emote_spotlight_was_visible: bool = game._spotlight_wrap != null and game._spotlight_wrap.visible
	if game._tutorial_panel != null:
		game._tutorial_panel.visible = false
	if game._spotlight_wrap != null:
		game._spotlight_wrap.visible = false
	game._open_emote_wheel()
	await _snap(out_dir, "qa_vis_emote_wheel_1280")
	game._on_emote_chosen("Wave")
	await create_timer(0.35).timeout
	await _snap(out_dir, "qa_vis_emote_wave_1280")
	if game._tutorial_panel != null:
		game._tutorial_panel.visible = emote_tutorial_was_visible
	if game._spotlight_wrap != null:
		game._spotlight_wrap.visible = emote_spotlight_was_visible
	game._refresh_hud()

	# 2a-iii. Papan Rezeki: 30-stamp, two-track retention board
	game._open_retention_modal()
	await _snap(out_dir, "qa_vis_rezeki_board_1280")
	if game._modal_backdrop != null:
		game._modal_backdrop.visible = false
	game.get_viewport().gui_release_focus()
	game._refresh_hud()

	# 2b. Smartphone OS: 21-app home grid and new in-phone skills/achievements pages
	game._open_phone_os("home")
	await _snap(out_dir, "qa_vis_phone_home_1280")
	game._open_phone_os("skills")
	await _snap(out_dir, "qa_vis_phone_skills_1280")
	game._phone_skills_tab = "practice"
	game._render_phone_app()
	game._reset_phone_scroll_top()
	await _snap(out_dir, "qa_vis_phone_practice_1280")
	game._phone_skills_tab = "skills"
	game._open_phone_os("achievements")
	await _snap(out_dir, "qa_vis_phone_achievements_1280")
	game._phone_os_wrap.visible = false

	# 2c. Daily Practice overlay mechanics
	game._open_practice_activity("dust_target", false)
	await _snap(out_dir, "qa_vis_practice_target_1280")
	game._close_practice_activity()
	game._open_practice_activity("fold_sequence", false)
	await _snap(out_dir, "qa_vis_practice_sequence_1280")
	game._close_practice_activity()
	game._open_practice_activity("stain_pick", false)
	await _snap(out_dir, "qa_vis_practice_stain_1280")
	game._close_practice_activity()
	game._open_practice_activity("spice_pick", false)
	await _snap(out_dir, "qa_vis_practice_spice_1280")
	game._close_practice_activity()
	game._open_practice_activity("table_count", false)
	game._practice_count_change(3)
	await _snap(out_dir, "qa_vis_practice_table_1280")
	game._close_practice_activity()
	game._open_practice_activity("rice_count", false)
	game._practice_count_change(4)
	await _snap(out_dir, "qa_vis_practice_rice_1280")
	game._close_practice_activity()
	game._open_practice_activity("guest_sequence", false)
	for _guest_step in range(2):
		var guest_correct: Array = game._practice_state.get("correct_steps", [])
		game._practice_order_step_pressed(String(guest_correct[int(game._practice_state.get("progress", 0))]))
	await _snap(out_dir, "qa_vis_practice_guest_1280")
	game._close_practice_activity()
	game._open_practice_activity("kitchen_sequence", false)
	for _kitchen_step in range(3):
		var kitchen_correct: Array = game._practice_state.get("correct_steps", [])
		game._practice_order_step_pressed(String(kitchen_correct[int(game._practice_state.get("progress", 0))]))
	await _snap(out_dir, "qa_vis_practice_kitchen_1280")
	game._close_practice_activity()
	game._open_practice_activity("sock_match", false)
	await _snap(out_dir, "qa_vis_practice_match_1280")
	var match_labels: Array = game._practice_state.get("labels", [])
	var pair_shown := false
	for i in range(match_labels.size()):
		for j in range(i + 1, match_labels.size()):
			if String(match_labels[i]) == String(match_labels[j]):
				game._practice_match_press(i)
				game._practice_match_press(j)
				pair_shown = true
				break
		if pair_shown:
			break
	if pair_shown:
		await create_timer(0.25).timeout
		await _snap(out_dir, "qa_vis_practice_match_pair_1280")
	game._close_practice_activity()
	game._open_practice_activity("tea_stop", false)
	game._practice_state["value"] = 0.52
	if game._practice_bar != null:
		game._practice_bar.value = 0.52
	await _snap(out_dir, "qa_vis_practice_stop_1280")
	game._close_practice_activity()
	game._open_practice_activity("laundry_sort", false)
	await _snap(out_dir, "qa_vis_practice_laundry_1280")
	game._close_practice_activity()
	game._open_practice_activity("fridge_sort", false)
	await _snap(out_dir, "qa_vis_practice_fridge_1280")
	game._close_practice_activity()

	# 3. Guide Modal (Variant A Passbook)
	game._open_guide_modal(0)
	await _snap(out_dir, "qa_vis_guide_1280")
	if game._modal_backdrop != null:
		game._modal_backdrop.visible = false

	# 3b. Privacy & Data Center
	game._open_privacy_center_modal()
	await _snap(out_dir, "qa_vis_privacy_1280")
	if game._modal_backdrop != null:
		game._modal_backdrop.visible = false

	# 4. Walk Stride Pose (checking DasterSkirt / leg / hem clearance in motion)
	if game.player != null:
		game.player.set_tap_target(game.player.position + Vector3(-0.7, 0.0, 0.4))
		await process_frame
		await process_frame
	await _snap(out_dir, "qa_vis_walk_1280")
	if game.player != null:
		game.player.cancel_movement()

	# 5. Street Mode
	game._enter_street_mode("home")
	await _snap(out_dir, "qa_vis_street_1280")

	# 6. Employer Living Room Shift Mode
	game._start_shift(true)
	await _snap(out_dir, "qa_vis_shift_1280")

	# 7. Original wave gesture
	if game.player != null:
		game.player.play_wave()
		await create_timer(0.30).timeout
		await _snap(out_dir, "qa_vis_wave_1280")

	# 8. Neighborhood reactions: nearby neighbors pause and mirror the player's Wave
	game._enter_street_mode("home")
	for _street_react_frame in range(3):
		await process_frame
	if game._modal_backdrop != null:
		game._modal_backdrop.visible = false
	if game._toast_panel != null:
		game._toast_panel.visible = false
	if game._street_ticker_panel != null:
		game._street_ticker_panel.visible = false
	if game._tutorial_panel != null:
		game._tutorial_panel.visible = false
	if game._spotlight_wrap != null:
		game._spotlight_wrap.visible = false
	if game._call_banner != null:
		game._call_banner.visible = false
	game._refresh_hud()
	game._open_emote_wheel()
	game._on_emote_chosen("Wave")
	await create_timer(0.30).timeout
	await _snap(out_dir, "qa_vis_npc_reactions_1280")
	await create_timer(1.7).timeout
	game._small_talk_cd = 0.0
	await create_timer(0.30).timeout
	await _snap(out_dir, "qa_vis_small_talk_1280")
	await create_timer(3.5).timeout

	# 9. Pasar Pagi: a fourth walkable area with four vendor stalls
	# Fixture only: a funded player so the market board shows usable buy states.
	game._save["balance_rp"] = 50000
	game._refresh_hud()
	game._enter_market_mode()
	for _market_frame in range(4):
		await process_frame
	if game._modal_backdrop != null:
		game._modal_backdrop.visible = false
	if game._toast_panel != null:
		game._toast_panel.visible = false
	if game._world_prompt != null:
		game._world_prompt.visible = false
	if game._tutorial_panel != null:
		game._tutorial_panel.visible = false
	if game._spotlight_wrap != null:
		game._spotlight_wrap.visible = false
	if game._call_banner != null:
		game._call_banner.visible = false
	game._refresh_hud()
	await _snap(out_dir, "qa_vis_market_1280")
	game._open_market_modal(game._street_npcs_data[0])
	await create_timer(0.20).timeout
	await _snap(out_dir, "qa_vis_market_board_1280")

	# 10. Balai Warga: fifth walkable area, community board and hall upgrades
	if game._modal_backdrop != null:
		game._modal_backdrop.visible = false
	game._save["balance_rp"] = 100000
	game._save["community_fund_rp"] = 0
	game._save["community_donated_day"] = 0
	game._save["community_notice_day"] = 0
	game._save["community_tier_awarded"] = 0
	game._refresh_hud()
	game._enter_hall_mode()
	for _hall_frame in range(4):
		await process_frame
	game.player.position = Vector3(0.0, 0.0, 1.5)
	await process_frame
	if game._modal_backdrop != null:
		game._modal_backdrop.visible = false
	if game._toast_panel != null:
		game._toast_panel.visible = false
	if game._world_prompt != null:
		game._world_prompt.visible = false
	if game._tutorial_panel != null:
		game._tutorial_panel.visible = false
	if game._spotlight_wrap != null:
		game._spotlight_wrap.visible = false
	if game._call_banner != null:
		game._call_banner.visible = false
	game._refresh_hud()
	await _snap(out_dir, "qa_vis_hall_1280")
	game._open_hall_modal()
	await create_timer(0.20).timeout
	await _snap(out_dir, "qa_vis_hall_board_1280")
	if game._modal_backdrop != null:
		game._modal_backdrop.visible = false
	# Fixture: the fully funded hall to capture the three unlockable upgrade sets.
	game._save["community_fund_rp"] = 250000
	game._save["community_tier_awarded"] = 3
	game._refresh_hall_props()
	for _hall_up_frame in range(4):
		await process_frame
	game.player.position = Vector3(0.0, 0.0, 1.5)
	if game._toast_panel != null:
		game._toast_panel.visible = false
	if game._world_prompt != null:
		game._world_prompt.visible = false
	game._refresh_hud()
	await _snap(out_dir, "qa_vis_hall_upgraded_1280")

	# 11. Seasonal ambient calls: a Ramadhan market vendor and a Lebaran hall steward
	game._save["day"] = 11
	game._save["weather_fx"] = false
	game._save["game_minutes"] = 450
	game._refresh_atmosphere()
	game._refresh_hud()
	game._enter_market_mode()
	for _season_market_frame in range(4):
		await process_frame
	for _season_popup_i in range(game._float_popups.size() - 1, -1, -1):
		var season_old_popup: Variant = (game._float_popups[_season_popup_i] as Dictionary).get("node", null)
		if season_old_popup is Control and is_instance_valid(season_old_popup):
			(season_old_popup as Control).queue_free()
		game._float_popups.remove_at(_season_popup_i)
	if game._modal_backdrop != null:
		game._modal_backdrop.visible = false
	if game._toast_panel != null:
		game._toast_panel.visible = false
	if game._world_prompt != null:
		game._world_prompt.visible = false
	var season_market_candidates: Array = []
	for raw_season_vendor in game._street_npcs_data:
		if String((raw_season_vendor as Dictionary).get("id", "")) == "mbak_rina":
			season_market_candidates.append(raw_season_vendor)
	game._street_npcs_data = season_market_candidates
	var season_market_seed := -1
	for season_seed in range(30):
		var season_market_line: Dictionary = PasarPagi.ambient_line("mbak_rina", 11, 450, "cerah", "ramadhan", season_seed, "")
		if String(season_market_line.get("tag", "")) == "ramadhan":
			season_market_seed = season_seed
			break
	game._small_talk_last.clear()
	game._small_talk_serial = season_market_seed
	game._small_talk_cd = 0.0
	game._try_ambient_small_talk()
	await create_timer(0.20).timeout
	await _snap(out_dir, "qa_vis_market_season_1280")

	for _season_clear_i in range(game._float_popups.size() - 1, -1, -1):
		var season_clear_popup: Variant = (game._float_popups[_season_clear_i] as Dictionary).get("node", null)
		if season_clear_popup is Control and is_instance_valid(season_clear_popup):
			(season_clear_popup as Control).queue_free()
		game._float_popups.remove_at(_season_clear_i)
	game._save["day"] = 11
	game._save["seasonal_event_day"] = 0
	game._save["balance_rp"] = maxi(100000, int(game._save.get("balance_rp", 0)))
	game._refresh_atmosphere()
	game._refresh_hud()
	game._enter_hall_mode()
	for _ramadhan_hall_frame in range(4):
		await process_frame
	game.player.position = Vector3(0.0, 0.0, 1.5)
	await process_frame
	if game._modal_backdrop != null:
		game._modal_backdrop.visible = false
	if game._toast_panel != null:
		game._toast_panel.visible = false
	if game._world_prompt != null:
		game._world_prompt.visible = false
	await _snap(out_dir, "qa_vis_hall_ramadhan_1280")
	game._open_hall_modal()
	await create_timer(0.20).timeout
	await _snap(out_dir, "qa_vis_hall_ramadhan_board_1280")
	if game._modal_backdrop != null:
		game._modal_backdrop.visible = false
	game._save["day"] = 16
	game._refresh_atmosphere()
	game._refresh_hud()
	game._enter_hall_mode()
	for _season_hall_frame in range(4):
		await process_frame
	game.player.position = Vector3(0.0, 0.0, 1.5)
	await process_frame
	if game._modal_backdrop != null:
		game._modal_backdrop.visible = false
	if game._toast_panel != null:
		game._toast_panel.visible = false
	if game._world_prompt != null:
		game._world_prompt.visible = false
	var season_hall_candidates: Array = []
	for raw_season_steward in game._street_npcs_data:
		if String((raw_season_steward as Dictionary).get("id", "")) == "pak_rt":
			season_hall_candidates.append(raw_season_steward)
	game._street_npcs_data = season_hall_candidates
	var season_hall_seed := -1
	for season_seed2 in range(30):
		var season_hall_line: Dictionary = BalaiWarga.ambient_line("pak_rt", 16, 450, "cerah", "lebaran", int(game._save.get("community_fund_rp", 0)), season_seed2, "")
		if String(season_hall_line.get("tag", "")) == "lebaran":
			season_hall_seed = season_seed2
			break
	game._small_talk_last.clear()
	game._small_talk_serial = season_hall_seed
	game._small_talk_cd = 0.0
	game._try_ambient_small_talk()
	await create_timer(0.20).timeout
	await _snap(out_dir, "qa_vis_hall_season_1280")

	# 12. Taman Bibit: four raised beds, persistent crops and the garden board
	for _garden_popup_i in range(game._float_popups.size() - 1, -1, -1):
		var garden_old_popup: Variant = (game._float_popups[_garden_popup_i] as Dictionary).get("node", null)
		if garden_old_popup is Control and is_instance_valid(garden_old_popup):
			(garden_old_popup as Control).queue_free()
		game._float_popups.remove_at(_garden_popup_i)
	game._save["day"] = 2
	game._save["weather_fx"] = false
	game._save["game_minutes"] = 450
	game._save["balance_rp"] = 100000
	game._save["garden_plots"] = [
		{"crop_id": "", "water": 0, "watered_day": 0},
		{"crop_id": "cabai", "water": 2, "watered_day": 1},
		{"crop_id": "tomat", "water": 3, "watered_day": 1},
		{"crop_id": "jahe", "water": 2, "watered_day": 2},
	]
	game._refresh_hud()
	game._enter_garden_mode()
	for _garden_frame in range(5):
		await process_frame
	if game._modal_backdrop != null:
		game._modal_backdrop.visible = false
	if game._toast_panel != null:
		game._toast_panel.visible = false
	if game._tutorial_panel != null:
		game._tutorial_panel.visible = false
	if game._spotlight_wrap != null:
		game._spotlight_wrap.visible = false
	if game._call_banner != null:
		game._call_banner.visible = false
	game._refresh_hud()
	await _snap(out_dir, "qa_vis_garden_1280")
	game._open_garden_modal()
	await create_timer(0.20).timeout
	await _snap(out_dir, "qa_vis_garden_board_1280")

	# 13. Warung Bu Tini: ART's neighborhood shop, shelf goods and daily kasbon
	if game._modal_backdrop != null:
		game._modal_backdrop.visible = false
	game._save["day"] = 2
	game._save["energy"] = 60
	game._save["mood"] = 50
	game._save["balance_rp"] = 100000
	game._save["debt_book"] = []
	game._save["warung_kasbon_day"] = 0
	game._refresh_hud()
	game._enter_warung_mode()
	for _warung_frame in range(6):
		await process_frame
	if game._modal_backdrop != null:
		game._modal_backdrop.visible = false
	if game._toast_panel != null:
		game._toast_panel.visible = false
	if game._world_prompt != null:
		game._world_prompt.visible = false
	if game._dialogue_bar != null:
		game._dialogue_bar.visible = false
	game._refresh_hud()
	await _snap(out_dir, "qa_vis_warung_1280")
	game._open_warung_modal()
	await create_timer(0.20).timeout
	await _snap(out_dir, "qa_vis_warung_board_1280")

	# 14. Kantor Agensi ART: eighth walkable area, career board and daily consultation
	if game._modal_backdrop != null:
		game._modal_backdrop.visible = false
	game._save["day"] = 2
	game._save["xp"] = 120
	game._save["mood"] = 68
	game._save["career_office_day"] = 0
	game._refresh_hud()
	game._enter_office_mode()
	for _office_frame in range(6):
		await process_frame
	if game._modal_backdrop != null:
		game._modal_backdrop.visible = false
	if game._toast_panel != null:
		game._toast_panel.visible = false
	if game._world_prompt != null:
		game._world_prompt.visible = false
	if game._dialogue_bar != null:
		game._dialogue_bar.visible = false
	game._refresh_hud()
	await _snap(out_dir, "qa_vis_office_1280")
	game._open_office_modal()
	await create_timer(0.20).timeout
	await _snap(out_dir, "qa_vis_office_board_1280")

	# 15. Posyandu Melati: ninth walkable area, growth board and daily toddler weigh-in
	if game._modal_backdrop != null:
		game._modal_backdrop.visible = false
	game._save["day"] = 3
	game._save["posyandu_day"] = 0
	game._save["posyandu_records"] = 0
	game._refresh_hud()
	game._enter_posyandu_mode()
	for _posyandu_frame in range(6):
		await process_frame
	if game._modal_backdrop != null:
		game._modal_backdrop.visible = false
	if game._toast_panel != null:
		game._toast_panel.visible = false
	if game._world_prompt != null:
		game._world_prompt.visible = false
	if game._dialogue_bar != null:
		game._dialogue_bar.visible = false
	game._refresh_hud()
	await _snap(out_dir, "qa_vis_posyandu_1280")
	game._open_posyandu_modal()
	await create_timer(0.20).timeout
	await _snap(out_dir, "qa_vis_posyandu_board_1280")

	# 16. Surat dari Kampung: family letters unlocked after the remittance goal
	if game._modal_backdrop != null:
		game._modal_backdrop.visible = false
	game._save["day"] = 20
	game._save["unlocked_wishlist"] = ["kirim_kampung"]
	game._save["remittance_completed_day"] = 10
	game._save["letters_seen_count"] = 0
	game._save["letters_replied"] = {}
	game._save["mood"] = 70
	game._refresh_hud()
	game._open_village_letters_modal()
	for _letters_frame in range(4):
		await process_frame
	if game._toast_panel != null:
		game._toast_panel.visible = false
	await _snap(out_dir, "qa_vis_letters_1280")

	# 17. Accessibility: Text & UI Size at 130% (Settings, English)
	if game._modal_backdrop != null:
		game._modal_backdrop.visible = false
	game._save["locale"] = "en"
	game._save["ui_scale"] = "130"
	game._apply_ui_scale()
	game._refresh_hud()
	game._open_settings_modal()
	for _settings_frame in range(4):
		await process_frame
	if game._modal_scroll != null:
		game._modal_scroll.scroll_vertical = 360
	for _settings_scroll_frame in range(3):
		await process_frame
	if game._toast_panel != null:
		game._toast_panel.visible = false
	await _snap(out_dir, "qa_vis_settings_large_text_1280")

	root.remove_child(game)
	game.queue_free()
	await process_frame
	await process_frame
	quit(0)
