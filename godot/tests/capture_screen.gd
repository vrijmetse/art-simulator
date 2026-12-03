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
			game._finish_onboarding()
			if game._modal_backdrop != null:
				game._modal_backdrop.visible = false
			game._refresh_hud()
			await process_frame
			await _snap(out_path)
		_:
			game._open_title_screen()
			await process_frame
			await _snap(out_path)

	quit(0)
