extends RefCounted

const WAVE_NAME := "Wave"
const WAVE_LENGTH := 1.40
const GREETING_HANDOFF_SECONDS := 0.10

static func ensure_wave_animation(anim_player: AnimationPlayer) -> bool:
	if anim_player == null or anim_player.has_animation(WAVE_NAME):
		return anim_player != null and anim_player.has_animation(WAVE_NAME)
	if not anim_player.has_animation("Idle"):
		return false
	var idle := anim_player.get_animation("Idle")
	var idle_upper_idx := _find_bone_track(idle, "upperarm_r")
	var idle_lower_idx := _find_bone_track(idle, "lowerarm_r")
	if idle_upper_idx < 0 or idle_lower_idx < 0:
		return false
	var idle_upper := idle.rotation_track_interpolate(idle_upper_idx, 0.0)
	var idle_lower := idle.rotation_track_interpolate(idle_lower_idx, 0.0)
	# Raised shoulder, elbow folded upward, hand above shoulder height. These
	# angles are authored for ART's 22-bone MakeHuman/UE-style arm rig.
	var raised_upper := _euler_quat(-55.0, 0.0, -110.0)
	var bent_lower := _euler_quat(-85.0, 0.0, 0.0)
	var upper_path := idle.track_get_path(idle_upper_idx)
	var lower_path := idle.track_get_path(idle_lower_idx)
	var wave := idle.duplicate(true) as Animation
	wave.resource_name = WAVE_NAME
	wave.length = WAVE_LENGTH
	wave.loop_mode = Animation.LOOP_NONE
	for track in range(wave.get_track_count() - 1, -1, -1):
		var track_path := str(wave.track_get_path(track))
		if track_path.ends_with(":upperarm_r") or track_path.ends_with(":lowerarm_r"):
			wave.remove_track(track)
	var upper_track := wave.add_track(Animation.TYPE_ROTATION_3D)
	wave.track_set_path(upper_track, upper_path)
	var lower_track := wave.add_track(Animation.TYPE_ROTATION_3D)
	wave.track_set_path(lower_track, lower_path)
	_insert_wave_key(wave, upper_track, 0.0, idle_upper)
	_insert_wave_key(wave, upper_track, 0.24, raised_upper)
	_insert_wave_key(wave, lower_track, 0.0, idle_lower)
	_insert_wave_key(wave, lower_track, 0.24, bent_lower)
	var wave_times := [0.40, 0.56, 0.72, 0.88, 1.04]
	var wave_directions := [-1.0, 1.0, -1.0, 1.0, -1.0]
	for i in range(wave_times.size()):
		var direction := float(wave_directions[i])
		_insert_wave_key(wave, upper_track, float(wave_times[i]), _with_local_roll(raised_upper, 10.0 * direction))
		_insert_wave_key(wave, lower_track, float(wave_times[i]), _with_local_roll(bent_lower, 18.0 * direction))
	_insert_wave_key(wave, upper_track, 1.16, raised_upper)
	_insert_wave_key(wave, lower_track, 1.16, bent_lower)
	_insert_wave_key(wave, upper_track, WAVE_LENGTH, idle_upper)
	_insert_wave_key(wave, lower_track, WAVE_LENGTH, idle_lower)
	for library_name in anim_player.get_animation_library_list():
		var library := anim_player.get_animation_library(library_name)
		if library.has_animation("Idle"):
			library.add_animation(WAVE_NAME, wave)
			return true
	return false

static func _insert_wave_key(wave: Animation, track: int, time: float, rotation: Quaternion) -> void:
	wave.track_insert_key(track, time, rotation.normalized())

static func _with_local_roll(base: Quaternion, degrees: float) -> Quaternion:
	return base * Quaternion(Vector3(0.0, 0.0, 1.0), deg_to_rad(degrees))

static func _euler_quat(x_deg: float, y_deg: float, z_deg: float) -> Quaternion:
	return (
		Quaternion(Vector3(1.0, 0.0, 0.0), deg_to_rad(x_deg))
		* Quaternion(Vector3(0.0, 1.0, 0.0), deg_to_rad(y_deg))
		* Quaternion(Vector3(0.0, 0.0, 1.0), deg_to_rad(z_deg))
	)

static func _find_bone_track(anim: Animation, bone_name: String) -> int:
	for track in range(anim.get_track_count()):
		if anim.track_get_type(track) != Animation.TYPE_ROTATION_3D:
			continue
		if str(anim.track_get_path(track)).ends_with(":" + bone_name):
			return track
	return -1
