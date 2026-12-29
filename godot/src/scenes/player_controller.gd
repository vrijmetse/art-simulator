class_name ArtPlayerController
extends CharacterBody3D

const SceneVisuals := preload("res://src/core/scene_visuals.gd")
const CharacterMotion := preload("res://src/core/character_motion.gd")
const CharacterGestures := preload("res://src/core/character_gestures.gd")
const CharacterLife := preload("res://src/scenes/character_life.gd")
const PadInput := preload("res://src/core/pad_input.gd")

signal arrived_at_target

@export var move_speed := CharacterMotion.PLAYER_WALK_SPEED_MPS

var walk_bounds := Rect2(-2.1, -2.0, 4.2, 4.0)
var joystick_input := Vector2.ZERO
var _tap_target := Vector3.ZERO
var _has_tap_target := false
var _busy_cleaning := false
var movement_locked := false
var _model_root: Node3D = null
var _anim_player: AnimationPlayer = null
var _character_life: Node3D = null
var _current_anim := ""
var _gesture_until_msec := 0
var _queued_gesture_name := ""
var _queued_gesture_at_msec := 0
var _idle_face_active := false
var _idle_face_yaw := 0.0
var _model_base_rotation := Vector3.ZERO
var _lean_forward := 0.0
var _lean_turn := 0.0
var _equipped_outfit_id := ""
var _equipped_model_path := ""
var _equipped_color_hex := "#4E7D63"
var _equipped_skin_hex := "#CA8E5E"

func _ready() -> void:
	floor_stop_on_slope = true

func set_walk_bounds(min_x: float, max_x: float, min_z: float, max_z: float) -> void:
	walk_bounds = Rect2(min_x, min_z, maxf(0.5, max_x - min_x), maxf(0.5, max_z - min_z))
	position.x = clampf(position.x, walk_bounds.position.x, walk_bounds.end.x)
	position.z = clampf(position.z, walk_bounds.position.y, walk_bounds.end.y)

func set_tap_target(world_pos: Vector3) -> void:
	if _busy_cleaning:
		return
	_tap_target = Vector3(
		clampf(world_pos.x, walk_bounds.position.x, walk_bounds.end.x),
		0.0,
		clampf(world_pos.z, walk_bounds.position.y, walk_bounds.end.y)
	)
	_has_tap_target = true

func cancel_movement() -> void:
	_has_tap_target = false
	_idle_face_active = false
	velocity = Vector3.ZERO

func face_point(world_pos: Vector3) -> void:
	var to := world_pos - global_position
	to.y = 0.0
	if to.length_squared() < 0.0025:
		return
	_idle_face_yaw = atan2(to.x, to.z)
	_idle_face_active = true

func set_cleaning(active: bool) -> void:
	_busy_cleaning = active
	if active:
		cancel_movement()
		_gesture_until_msec = 0
		_queued_gesture_name = ""
		_lean_forward = 0.0
		_lean_turn = 0.0
		_apply_model_lean()
		_play_anim("Clean")
	else:
		_play_anim("Idle")

func play_celebrate() -> void:
	play_emote("Celebrate")

func play_emote(anim_name: String) -> bool:
	if _anim_player == null or _busy_cleaning or movement_locked:
		return false
	if not _anim_player.has_animation(anim_name):
		return false
	var length := _anim_player.get_animation(anim_name).length
	_queued_gesture_name = ""
	_queued_gesture_at_msec = 0
	_gesture_until_msec = Time.get_ticks_msec() + int(ceil(length * 1000.0))
	_has_tap_target = false
	_idle_face_active = false
	_play_anim(anim_name)
	return true

func pause_for_ui() -> void:
	cancel_movement()
	_gesture_until_msec = 0
	_queued_gesture_name = ""
	_queued_gesture_at_msec = 0
	_idle_face_active = false
	_play_anim("Idle")

func play_wave() -> bool:
	if _anim_player == null or _busy_cleaning or not _anim_player.has_animation(CharacterGestures.WAVE_NAME):
		return false
	_queued_gesture_name = ""
	_gesture_until_msec = Time.get_ticks_msec() + int(ceil(_anim_player.get_animation(CharacterGestures.WAVE_NAME).length * 1000.0))
	_has_tap_target = false
	_play_anim(CharacterGestures.WAVE_NAME)
	return true

func play_greeting() -> bool:
	if _anim_player == null or _busy_cleaning or not _anim_player.has_animation(CharacterGestures.WAVE_NAME):
		return false
	if not _anim_player.has_animation("Talk"):
		return play_wave()
	var wave_msec := int(ceil((_anim_player.get_animation(CharacterGestures.WAVE_NAME).length - CharacterGestures.GREETING_HANDOFF_SECONDS) * 1000.0))
	var now := Time.get_ticks_msec()
	_gesture_until_msec = now + wave_msec
	_queued_gesture_name = "Talk"
	_queued_gesture_at_msec = now + wave_msec
	_has_tap_target = false
	_play_anim(CharacterGestures.WAVE_NAME)
	return true

func load_outfit(outfit_id: String, model_path: String, color_hex: String, skin_hex: String = "") -> void:
	if _equipped_outfit_id != outfit_id or _equipped_model_path != model_path or _model_root == null:
		if _model_root != null:
			_model_root.queue_free()
			_model_root = null
			_anim_player = null
			_character_life = null
		var resolved_path := model_path
		if not ResourceLoader.exists(resolved_path):
			resolved_path = "res://assets/models/char_art_pro.glb"
		if not ResourceLoader.exists(resolved_path):
			resolved_path = "res://assets/models/char_art.glb"
		var packed: PackedScene = load(resolved_path)
		if packed != null:
			_model_root = packed.instantiate() as Node3D
			_model_root.scale = Vector3.ONE * CharacterMotion.MODEL_SCALE
			_model_base_rotation = _model_root.rotation
			add_child(_model_root)
			_anim_player = _find_anim_player(_model_root)
			CharacterGestures.ensure_wave_animation(_anim_player)
			SceneVisuals.apply_character_polish(_model_root)
			_character_life = CharacterLife.attach_to(_model_root)
			SceneVisuals.attach_contact_shadow(self, 0.38)
			_lean_forward = 0.0
			_lean_turn = 0.0
	_equipped_outfit_id = outfit_id
	_equipped_model_path = model_path
	_gesture_until_msec = 0
	_queued_gesture_name = ""

	_equipped_color_hex = color_hex
	if skin_hex != "" and Color.html_is_valid(skin_hex):
		_equipped_skin_hex = skin_hex
	if _model_root != null and Color.html_is_valid(color_hex):
		_apply_outfit_tint(_model_root, Color.html(color_hex))
	if _model_root != null and Color.html_is_valid(_equipped_skin_hex):
		_apply_skin_tint(_model_root, Color.html(_equipped_skin_hex))
	_play_anim("Idle")

func get_character_life() -> Node3D:
	return _character_life

func _apply_skin_tint(node: Node, skin_col: Color) -> void:
	if node is MeshInstance3D:
		var mi := node as MeshInstance3D
		if mi.mesh != null:
			for s in range(mi.mesh.get_surface_count()):
				var mat: Material = mi.get_active_material(s)
				if mat is StandardMaterial3D:
					var std := mat as StandardMaterial3D
					var mname := std.resource_name.to_lower()
					var is_skin := ("skin" in mname or "nose" in mname or "human.body" in mname or mname == "body") and not ("shoe" in mname or "iris" in mname or "eye" in mname or "hair" in mname)
					if is_skin:
						var dup := std.duplicate() as StandardMaterial3D
						if std.albedo_texture == null:
							dup.albedo_color = skin_col.darkened(0.08) if "nose" in mname else skin_col
						else:
							# Calibrated against remastered Indonesian base texture (#CA8E5E)
							var base_col := Color.html("#CA8E5E")
							var scale_r := clampf(skin_col.r / maxf(0.05, base_col.r), 0.70, 1.25)
							var scale_g := clampf(skin_col.g / maxf(0.05, base_col.g), 0.70, 1.25)
							var scale_b := clampf(skin_col.b / maxf(0.05, base_col.b), 0.70, 1.25)
							dup.albedo_color = Color(scale_r, scale_g, scale_b, 1.0)
						mi.set_surface_override_material(s, dup)
	for child in node.get_children():
		_apply_skin_tint(child, skin_col)

func reapply_tints() -> void:
	if _model_root == null:
		return
	if Color.html_is_valid(_equipped_color_hex):
		_apply_outfit_tint(_model_root, Color.html(_equipped_color_hex))
	if Color.html_is_valid(_equipped_skin_hex):
		_apply_skin_tint(_model_root, Color.html(_equipped_skin_hex))

func _apply_outfit_tint(node: Node, tint: Color) -> void:
	if node is MeshInstance3D:
		var mi := node as MeshInstance3D
		if mi.mesh != null:
			for s in range(mi.mesh.get_surface_count()):
				var mat: Material = mi.get_active_material(s)
				if mat is StandardMaterial3D:
					var std := mat as StandardMaterial3D
					var mname := std.resource_name.to_lower()
					var is_tintable_batik := ("batik" in mname or "daster" in mname) and ("char_art.glb" in _equipped_model_path or "char_art_hijab.glb" in _equipped_model_path)
					if ("shirt" in mname and not ("collar" in mname) and not ("apron" in mname) and not ("batik" in mname) and not ("daster" in mname) and std.albedo_texture == null) or is_tintable_batik:
						var dup := std.duplicate() as StandardMaterial3D
						if is_tintable_batik:
							dup.albedo_color = tint
						else:
							dup.albedo_color = tint
						mi.set_surface_override_material(s, dup)
	for child in node.get_children():
		_apply_outfit_tint(child, tint)

func _find_anim_player(node: Node) -> AnimationPlayer:
	if node is AnimationPlayer:
		return node as AnimationPlayer
	for c in node.get_children():
		var found := _find_anim_player(c)
		if found != null:
			return found
	return null

func _play_anim(target: String) -> void:
	if _anim_player == null:
		return
	var list := _anim_player.get_animation_list()
	if list.is_empty():
		return
	var t_low := target.to_lower()
	var resolved := ""
	for a_name in list:
		var al := a_name.to_lower()
		if al == t_low or al.begins_with(t_low + "_"):
			resolved = a_name
			break
	if resolved == "":
		for a_name in list:
			if t_low in a_name.to_lower():
				resolved = a_name
				break
	if resolved == "":
		resolved = list[0]
	if _current_anim != resolved:
		_anim_player.play(resolved, 0.20)
		_current_anim = resolved
	if not resolved.to_lower().begins_with("walk"):
		_anim_player.speed_scale = 1.0

func _update_walk_animation_rate(ground_speed: float, delta: float) -> void:
	if _anim_player == null or not _current_anim.to_lower().begins_with("walk"):
		return
	var target_rate := CharacterMotion.walk_animation_rate(ground_speed)
	var response := clampf(1.0 - exp(-12.0 * delta), 0.0, 1.0)
	_anim_player.speed_scale = lerpf(_anim_player.speed_scale, target_rate, response)

func walk_footstep_interval() -> float:
	var rate := _anim_player.speed_scale if _anim_player != null else 1.0
	return CharacterMotion.footstep_interval(rate)

func _physics_process(delta: float) -> void:
	if _busy_cleaning or movement_locked:
		return

	var key_vec := Vector2.ZERO
	if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT):
		key_vec.x -= 1.0
	if Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT):
		key_vec.x += 1.0
	if Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP):
		key_vec.y -= 1.0
	if Input.is_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN):
		key_vec.y += 1.0
	var move_vec := key_vec + PadInput.move_vector()

	var move_dir := Vector3.ZERO
	if move_vec.length() > 0.05:
		_has_tap_target = false
		if move_vec.length() > 1.0:
			move_vec = move_vec.normalized()
		move_dir = Vector3(move_vec.x, 0.0, move_vec.y)
	elif joystick_input.length() > 0.12:
		_has_tap_target = false
		move_dir = Vector3(joystick_input.x, 0.0, joystick_input.y).normalized()
	elif _has_tap_target:
		var to_t := _tap_target - Vector3(position.x, 0.0, position.z)
		if to_t.length() <= 0.18:
			_has_tap_target = false
			emit_signal("arrived_at_target")
		else:
			move_dir = to_t.normalized()

	if move_dir.length() > 0.05:
		_idle_face_active = false
	elif _idle_face_active:
		rotation.y = lerp_angle(rotation.y, _idle_face_yaw, minf(1.0, delta * 10.0))
		if absf(angle_difference(rotation.y, _idle_face_yaw)) < 0.01:
			rotation.y = _idle_face_yaw
			_idle_face_active = false

	var now_msec := Time.get_ticks_msec()
	var gesture_active := _gesture_until_msec > 0 and now_msec < _gesture_until_msec
	if _gesture_until_msec > 0 and not gesture_active:
		_gesture_until_msec = 0
		if _queued_gesture_name != "" and now_msec >= _queued_gesture_at_msec:
			var next_anim := _queued_gesture_name
			_queued_gesture_name = ""
			if _anim_player != null and _anim_player.has_animation(next_anim):
				var next_len := _anim_player.get_animation(next_anim).length
				_gesture_until_msec = now_msec + int(ceil(next_len * 1000.0))
				_play_anim(next_anim)
				gesture_active = true
	if gesture_active and move_dir.length() > 0.05:
		_gesture_until_msec = 0
		_queued_gesture_name = ""
		gesture_active = false
	if not gesture_active and _queued_gesture_name != "" and move_dir.length() > 0.05:
		_queued_gesture_name = ""
	var yaw_before := rotation.y
	var desired_velocity := Vector3.ZERO
	if not gesture_active and move_dir.length() > 0.05:
		var target_yaw := atan2(move_dir.x, move_dir.z)
		var prior_facing := Vector3(sin(rotation.y), 0.0, cos(rotation.y))
		var prior_alignment := clampf(prior_facing.dot(move_dir), -1.0, 1.0)
		rotation.y = lerp_angle(rotation.y, target_yaw, minf(1.0, delta * CharacterMotion.turn_response_rate(prior_alignment)))
		var facing := Vector3(sin(rotation.y), 0.0, cos(rotation.y))
		var alignment := clampf(facing.dot(move_dir), -1.0, 1.0)
		var turn_scale := CharacterMotion.turn_alignment_speed_scale(alignment)
		desired_velocity = move_dir * move_speed * turn_scale

	velocity = CharacterMotion.step_horizontal_velocity(velocity, desired_velocity, delta)
	velocity.y = 0.0
	var ground_speed := Vector2(velocity.x, velocity.z).length()
	if gesture_active:
		pass
	elif ground_speed > CharacterMotion.WALK_STOP_SPEED:
		_play_anim("Walk")
		_update_walk_animation_rate(ground_speed, delta)
	else:
		velocity.x = 0.0
		velocity.z = 0.0
		_play_anim("Idle")

	var turn_delta := angle_difference(yaw_before, rotation.y)
	var target_forward_lean := 0.0 if gesture_active else CharacterMotion.forward_lean(ground_speed, move_speed)
	var target_turn_lean := 0.0 if gesture_active else CharacterMotion.turn_lean(turn_delta)
	var lean_response := 1.0 - exp(-14.0 * delta)
	_lean_forward = lerpf(_lean_forward, target_forward_lean, lean_response)
	_lean_turn = lerpf(_lean_turn, target_turn_lean, lean_response)
	_apply_model_lean()

	move_and_slide()
	position.y = 0.0
	position.x = clampf(position.x, walk_bounds.position.x, walk_bounds.end.x)
	position.z = clampf(position.z, walk_bounds.position.y, walk_bounds.end.y)

func _apply_model_lean() -> void:
	if _model_root == null:
		return
	_model_root.rotation = Vector3(
		_model_base_rotation.x + _lean_forward,
		_model_base_rotation.y,
		_model_base_rotation.z + _lean_turn
	)
