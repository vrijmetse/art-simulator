extends SceneTree

const MainScene := preload("res://scenes/main_game.tscn")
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

	# 1. Onboarding (inward Kos camera + Variant A UI + adult mh_3183 character)
	game._open_onboarding()
	await process_frame
	await _snap(out_dir, "qa_vis_onboarding_1280")

	# 2. Home HUD
	game._finish_onboarding()
	if game._modal_backdrop != null:
		game._modal_backdrop.visible = false
	game._refresh_hud()
	await _snap(out_dir, "qa_vis_home_1280")

	# 3. Guide Modal (Variant A Passbook)
	game._open_guide_modal(0)
	await _snap(out_dir, "qa_vis_guide_1280")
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

	quit(0)
