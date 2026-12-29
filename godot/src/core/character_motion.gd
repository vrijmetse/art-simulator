extends RefCounted

# Locomotion feel targets. The source walk cycle is authored for 1.024 m/s at
# scale 1.0; ART's characters are rendered at 0.92 scale, so their natural
# world-space walk speed is 0.94208 m/s. Keeping ground speed and animation
# playback rate in this ratio removes the "gliding" foot slide.
const MODEL_SCALE := 0.92
const WALK_SOURCE_SPEED_MPS := 1.024
const WALK_CYCLE_SECONDS := 1.0833333
const WALK_ANIM_RATE_MIN := 0.65
const WALK_ANIM_RATE_MAX := 2.0
const WALK_STOP_SPEED := 0.08
const PLAYER_WALK_SPEED_MPS := 1.25
const ACCELERATION_MPS2 := 12.0
const DECELERATION_MPS2 := 18.0
const PIVOT_ALIGNMENT := 0.15
const PIVOT_MOVE_SCALE := 0.35
const PIVOT_TURN_RATE := 18.0
const ALIGNED_TURN_RATE := 11.0
const FORWARD_LEAN_RADIANS := 0.04
const TURN_LEAN_FACTOR := 0.24
const TURN_LEAN_LIMIT_RADIANS := 0.06

static func natural_walk_speed() -> float:
	return WALK_SOURCE_SPEED_MPS * MODEL_SCALE

static func walk_animation_rate(ground_speed: float) -> float:
	var natural := maxf(natural_walk_speed(), 0.001)
	return clampf(ground_speed / natural, WALK_ANIM_RATE_MIN, WALK_ANIM_RATE_MAX)

static func step_horizontal_velocity(current: Vector3, desired: Vector3, delta: float) -> Vector3:
	var horizontal_speed_sq := desired.x * desired.x + desired.z * desired.z
	var rate := ACCELERATION_MPS2 if horizontal_speed_sq > 0.0001 else DECELERATION_MPS2
	return current.move_toward(desired, rate * delta)

static func footstep_interval(animation_rate: float) -> float:
	return WALK_CYCLE_SECONDS * 0.5 / maxf(animation_rate, 0.01)

static func turn_alignment_speed_scale(alignment: float) -> float:
	if alignment <= PIVOT_ALIGNMENT:
		return 0.0
	return lerpf(PIVOT_MOVE_SCALE, 1.0, smoothstep(PIVOT_ALIGNMENT, 0.92, alignment))

static func turn_response_rate(alignment: float) -> float:
	if alignment <= PIVOT_ALIGNMENT:
		return PIVOT_TURN_RATE
	return lerpf(PIVOT_TURN_RATE, ALIGNED_TURN_RATE, smoothstep(PIVOT_ALIGNMENT, 0.92, alignment))

static func forward_lean(speed: float, reference_speed: float) -> float:
	return FORWARD_LEAN_RADIANS * clampf(speed / maxf(reference_speed, 0.01), 0.0, 1.0)

static func turn_lean(yaw_delta: float) -> float:
	return clampf(-yaw_delta * TURN_LEAN_FACTOR, -TURN_LEAN_LIMIT_RADIANS, TURN_LEAN_LIMIT_RADIANS)
