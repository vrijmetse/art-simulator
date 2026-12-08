extends SceneTree

const MainScene := preload("res://scenes/main_game.tscn")

func _snap(out_path: String) -> void:
	await process_frame
	await process_frame
	var img := root.get_viewport().get_texture().get_image()
	if img != null:
		img.save_png(out_path)
		print("SCREEN_SAVED:", out_path)

func _initialize() -> void:
	var screen_id := "s01_title"
	var out_path := "/home/ubuntu/.hermes/profiles/dsa-commerce/cache/scratch/s01_title_1280.png"
	var res_w := 1280
	var res_h := 720

	var args := OS.get_cmdline_user_args()
	for i in range(args.size()):
		if args[i] == "--screen" and i + 1 < args.size():
			screen_id = args[i + 1]
		elif args[i] == "--out" and i + 1 < args.size():
			out_path = args[i + 1]
		elif args[i] == "--res" and i + 1 < args.size():
			var parts := args[i + 1].split("x")
			if parts.size() == 2:
				res_w = int(parts[0])
				res_h = int(parts[1])

	root.size = Vector2i(res_w, res_h)

	var game := MainScene.instantiate()
	game._skip_onboarding = false
	root.add_child(game)
	for _i in range(5):
		await process_frame

	match screen_id:
		"s01_title":
			game._open_title_screen()
			await process_frame
			await _snap(out_path)
		"s01_slots":
			game._open_title_screen()
			game._open_save_slots_modal()
			await process_frame
			await _snap(out_path)
		"s02_onboarding":
			game._open_onboarding()
			await process_frame
			await _snap(out_path)
		"s03_home":
			game._save["onboarding_done"] = true
			game._save["guide_seen"] = true
			if game._title_wrap != null:
				game._title_wrap.visible = false
			game._enter_home_mode()
			if game._modal_backdrop != null:
				game._modal_backdrop.visible = false
			game._refresh_hud()
			await process_frame
			await _snap(out_path)
		"s04_street":
			game._save["onboarding_done"] = true
			game._save["guide_seen"] = true
			if game._title_wrap != null:
				game._title_wrap.visible = false
			game._enter_home_mode()
			game._enter_street_mode()
			if game._modal_backdrop != null:
				game._modal_backdrop.visible = false
			game._refresh_hud()
			await process_frame
			await _snap(out_path)
		"s05_shift":
			game._save["onboarding_done"] = true
			game._save["guide_seen"] = true
			if game._title_wrap != null:
				game._title_wrap.visible = false
			game._enter_home_mode()
			game._start_shift()
			if game._modal_backdrop != null:
				game._modal_backdrop.visible = false
			game._refresh_hud()
			await process_frame
			await _snap(out_path)
		"s06_chore":
			game._save["onboarding_done"] = true
			game._save["guide_seen"] = true
			if game._title_wrap != null:
				game._title_wrap.visible = false
			game._enter_home_mode()
			game._start_shift()
			game._active_chore_id = "sweep_floor"
			game._chore_duration = 6.0
			game._chore_progress = 3.2
			if game.player != null:
				game.player.set_cleaning(true)
			if game._modal_backdrop != null:
				game._modal_backdrop.visible = false
			game._refresh_hud()
			await process_frame
			await _snap(out_path)
		"s07_summary":
			game._save["onboarding_done"] = true
			game._save["guide_seen"] = true
			if game._title_wrap != null:
				game._title_wrap.visible = false
			game._enter_home_mode()
			var dummy_res := {
				"ok": true,
				"aborted": false,
				"fired": false,
				"payout_rp": 36000,
				"xp_gained": 36,
				"clean_pct": 100,
				"meal_cost_rp": 5000
			}
			game._open_summary_modal(dummy_res)
			game._refresh_hud()
			await process_frame
			await _snap(out_path)
		"s08_phone":
			game._save["onboarding_done"] = true
			game._save["guide_seen"] = true
			if game._title_wrap != null:
				game._title_wrap.visible = false
			game._enter_home_mode()
			game._open_phone_os()
			game._refresh_hud()
			await process_frame
			await _snap(out_path)
		"s09_career":
			game._save["onboarding_done"] = true
			game._save["guide_seen"] = true
			if game._title_wrap != null:
				game._title_wrap.visible = false
			game._enter_home_mode()
			game._open_career_modal()
			game._refresh_hud()
			await process_frame
			await _snap(out_path)
		"s10_wardrobe":
			game._save["onboarding_done"] = true
			game._save["guide_seen"] = true
			if game._title_wrap != null:
				game._title_wrap.visible = false
			game._enter_home_mode()
			game._open_wardrobe_modal()
			game._refresh_hud()
			await process_frame
			await _snap(out_path)
		"s11_decor":
			game._save["onboarding_done"] = true
			game._save["guide_seen"] = true
			if game._title_wrap != null:
				game._title_wrap.visible = false
			game._enter_home_mode()
			game._open_kos_modal("decor")
			game._refresh_hud()
			await process_frame
			await _snap(out_path)
		"s12_map":
			game._save["onboarding_done"] = true
			game._save["guide_seen"] = true
			if game._title_wrap != null:
				game._title_wrap.visible = false
			game._enter_home_mode()
			game._open_map_modal()
			game._refresh_hud()
			await process_frame
			await _snap(out_path)
		"s12_missions":
			game._save["onboarding_done"] = true
			game._save["guide_seen"] = true
			if game._title_wrap != null:
				game._title_wrap.visible = false
			game._enter_home_mode()
			game._open_retention_modal()
			game._refresh_hud()
			await process_frame
			await _snap(out_path)
		"s13_settings":
			game._save["onboarding_done"] = true
			game._save["guide_seen"] = true
			if game._title_wrap != null:
				game._title_wrap.visible = false
			game._enter_home_mode()
			game._open_settings_modal()
			game._refresh_hud()
			await process_frame
			await _snap(out_path)
		_:
			game._open_title_screen()
			await process_frame
			await _snap(out_path)

	quit(0)
