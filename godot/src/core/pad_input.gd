class_name ArtPadInput
extends RefCounted

const MOVE_DEADZONE := 0.30
const NAV_THRESHOLD := 0.55

static func move_vector() -> Vector2:
	var value := Vector2(Input.get_joy_axis(0, JOY_AXIS_LEFT_X), Input.get_joy_axis(0, JOY_AXIS_LEFT_Y))
	if value.length() < MOVE_DEADZONE:
		value = Vector2.ZERO
	if Input.is_joy_button_pressed(0, JOY_BUTTON_DPAD_LEFT):
		value.x -= 1.0
	if Input.is_joy_button_pressed(0, JOY_BUTTON_DPAD_RIGHT):
		value.x += 1.0
	if Input.is_joy_button_pressed(0, JOY_BUTTON_DPAD_UP):
		value.y -= 1.0
	if Input.is_joy_button_pressed(0, JOY_BUTTON_DPAD_DOWN):
		value.y += 1.0
	if value.length() > 1.0:
		value = value.normalized()
	return value

static func nav_dir() -> Vector2:
	var value := move_vector()
	if value.length() < NAV_THRESHOLD:
		return Vector2.ZERO
	if absf(value.x) >= absf(value.y):
		return Vector2(signf(value.x), 0.0)
	return Vector2(0.0, signf(value.y))

static func accept_pressed() -> bool:
	return Input.is_joy_button_pressed(0, JOY_BUTTON_A)

static func back_pressed() -> bool:
	return Input.is_joy_button_pressed(0, JOY_BUTTON_B)

static func ensure_native_actions() -> void:
	if not InputMap.has_action("ui_accept"):
		return
	for existing in InputMap.action_get_events("ui_accept"):
		if existing is InputEventJoypadButton and (existing as InputEventJoypadButton).button_index == JOY_BUTTON_A:
			return
	var pad_a := InputEventJoypadButton.new()
	pad_a.device = -1
	pad_a.button_index = JOY_BUTTON_A
	pad_a.pressed = true
	InputMap.action_add_event("ui_accept", pad_a)
