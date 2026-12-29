class_name ArtFoldSequenceBoard
extends Control

const UiScale := preload("res://src/core/ui_scale.gd")

signal step_pressed(step_label: String)

const BOARD_HEIGHT := 324.0
const INK := Color(0.176, 0.129, 0.094)
const PAPER := Color(1.0, 0.973, 0.933)
const GOLD := Color(0.72, 0.52, 0.24)
const TABLE := Color(0.845, 0.880, 0.835)
const DONE_GREEN := Color(0.28, 0.47, 0.34)
const STEP_KEYS := [KEY_1, KEY_2, KEY_3, KEY_4, KEY_5]
const CARD_GAP := 8.0
const CARD_HEIGHT := 56.0
const SIDE_PAD := 14.0

var steps: Array = []
var _progress := 0
var _done: Array = []
var _cursor := 0
var _hover_index := -1
var _keyboard_nav := false
var _font: Font
var _emulate_mouse_from_touch := true
var _pad_cursor := ArtPadCursor.new()

func _ready() -> void:
	_emulate_mouse_from_touch = bool(ProjectSettings.get_setting("input_devices/pointing/emulate_mouse_from_touch", true))
	mouse_filter = Control.MOUSE_FILTER_STOP
	focus_mode = Control.FOCUS_ALL
	mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	custom_minimum_size = Vector2(0.0, maxf(custom_minimum_size.y, BOARD_HEIGHT))
	size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_font = get_theme_default_font()
	if _font == null:
		_font = ThemeDB.fallback_font
	resized.connect(queue_redraw)
	focus_entered.connect(queue_redraw)
	focus_exited.connect(queue_redraw)
	mouse_exited.connect(_on_mouse_exited)
	set_process_input(true)
	set_process(true)

func configure(new_steps: Array) -> void:
	steps = new_steps.duplicate()
	_progress = 0
	_done.clear()
	_cursor = 0
	_hover_index = -1
	_keyboard_nav = false
	queue_redraw()

func set_progress(progress: int, done_labels: Array) -> void:
	_progress = clampi(progress, 0, 5)
	_done = done_labels.duplicate()
	queue_redraw()

func step_count() -> int:
	return steps.size()

func get_progress() -> int:
	return _progress

func is_step_done(index: int) -> bool:
	if index < 0 or index >= steps.size():
		return false
	return _done.has(String(steps[index]))

func _columns() -> int:
	var count := maxi(1, steps.size())
	if size.x >= 620.0:
		return count
	if size.x >= 400.0:
		return mini(count, 3)
	return mini(count, 2)

func _row_count() -> int:
	var count := maxi(1, steps.size())
	return int(ceil(float(count) / float(maxi(1, _columns()))))

func _cards_top() -> float:
	var rows := _row_count()
	var cards_h := float(rows) * CARD_HEIGHT + float(rows - 1) * CARD_GAP
	return size.y - cards_h - 12.0

func _card_rect(index: int) -> Rect2:
	var count := maxi(1, steps.size())
	var cols := _columns()
	var w := (size.x - SIDE_PAD * 2.0 - float(cols - 1) * CARD_GAP) / float(cols)
	var row := int(float(index) / float(cols))
	var col := index % cols
	var items_in_row := mini(cols, count - row * cols)
	var row_w := float(items_in_row) * w + float(items_in_row - 1) * CARD_GAP
	var row_x0 := (size.x - row_w) * 0.5
	var x := row_x0 + float(col) * (w + CARD_GAP)
	var y := _cards_top() + float(row) * (CARD_HEIGHT + CARD_GAP)
	return Rect2(x, y, w, CARD_HEIGHT)

func card_rects() -> Array:
	var rects: Array = []
	for index in range(steps.size()):
		rects.append(_card_rect(index))
	return rects

func _card_index_at(point: Vector2) -> int:
	for index in range(steps.size()):
		if _card_rect(index).grow(2.0).has_point(point):
			return index
	return -1

func _shirt_zone() -> Rect2:
	var top := 10.0
	var bottom := _cards_top() - 8.0
	return Rect2(10.0, top, maxf(0.0, size.x - 20.0), maxf(60.0, bottom - top))

func _emit_step(index: int) -> void:
	if index < 0 or index >= steps.size():
		return
	_hover_index = -1
	queue_redraw()
	step_pressed.emit(String(steps[index]))

func _move_cursor(delta_index: int) -> void:
	var count := maxi(1, steps.size())
	_cursor = posmod(_cursor + delta_index, count)
	queue_redraw()

func _process(delta: float) -> void:
	if not has_focus():
		return
	var pad := _pad_cursor.poll(delta)
	var move: Vector2 = pad["move"]
	if move.x < 0.0:
		_keyboard_nav = true
		_move_cursor(-1)
	elif move.x > 0.0:
		_keyboard_nav = true
		_move_cursor(1)
	elif move.y < 0.0:
		_keyboard_nav = true
		_move_cursor(-_columns())
	elif move.y > 0.0:
		_keyboard_nav = true
		_move_cursor(_columns())
	if bool(pad["accept"]):
		_emit_step(_cursor)

func _on_mouse_exited() -> void:
	if _hover_index != -1:
		_hover_index = -1
		queue_redraw()

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		_keyboard_nav = false
		var hovered := _card_index_at(event.position)
		if hovered != _hover_index:
			_hover_index = hovered
			queue_redraw()
	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		accept_event()
		grab_focus()
		var clicked := _card_index_at(event.position)
		if clicked >= 0:
			_emit_step(clicked)
	elif event is InputEventKey and event.pressed and not event.echo:
		accept_event()
		_keyboard_nav = true
		var key_index := STEP_KEYS.find(event.keycode)
		if key_index >= 0 and key_index < steps.size():
			_emit_step(key_index)
		elif event.keycode == KEY_LEFT or event.keycode == KEY_A:
			_move_cursor(-1)
		elif event.keycode == KEY_RIGHT or event.keycode == KEY_D:
			_move_cursor(1)
		elif event.keycode == KEY_UP or event.keycode == KEY_W:
			_move_cursor(-_columns())
		elif event.keycode == KEY_DOWN or event.keycode == KEY_S:
			_move_cursor(_columns())
		elif event.keycode == KEY_ENTER or event.keycode == KEY_KP_ENTER or event.keycode == KEY_SPACE:
			_emit_step(_cursor)
	elif not _emulate_mouse_from_touch and event is InputEventScreenTouch and event.pressed:
		accept_event()
		grab_focus()
		var tapped := _card_index_at(event.position)
		if tapped >= 0:
			_emit_step(tapped)

func _draw() -> void:
	if size.x <= 1.0 or size.y <= 1.0:
		return
	var bounds := Rect2(Vector2.ZERO, size)
	draw_style_box(_box(TABLE, Color(0.58, 0.65, 0.57), UiScale.RADIUS_LG, 2), bounds)
	_draw_linen(bounds)
	_draw_shirt(_shirt_zone(), clampi(_progress, 0, 5))
	for index in range(steps.size()):
		_draw_card(index, _card_rect(index))
	if has_focus():
		draw_style_box(_box(Color(0, 0, 0, 0), GOLD, UiScale.RADIUS_LG, 3), bounds.grow(-3.0))

func _draw_linen(bounds: Rect2) -> void:
	var y := bounds.position.y + 18.0
	while y < bounds.end.y - 10.0:
		draw_line(Vector2(bounds.position.x + 12.0, y), Vector2(bounds.end.x - 12.0, y), Color(0.45, 0.56, 0.47, 0.05), 1.0)
		y += 16.0
	var x := bounds.position.x + 30.0
	while x < bounds.end.x - 12.0:
		draw_line(Vector2(x, bounds.position.y + 12.0), Vector2(x, bounds.end.y - 12.0), Color(0.45, 0.56, 0.47, 0.04), 1.0)
		x += 30.0

func _draw_shirt(zone: Rect2, stage: int) -> void:
	var u := minf(zone.size.x * 0.105, zone.size.y * 0.30)
	if u <= 1.0:
		return
	var cx := zone.get_center().x
	var cy := zone.get_center().y + u * 0.06
	_ellipse(Vector2(cx, cy + u * 1.38), u * 2.15, u * 0.28, Color(0.15, 0.20, 0.15, 0.15))
	var shirt := Color(0.975, 0.955, 0.910)
	var shade := Color(0.855, 0.830, 0.770)
	var outline := Color(0.50, 0.46, 0.385)
	var buttons := Color(0.74, 0.50, 0.31)
	var folded := stage >= 5
	var left_side := stage >= 4
	var bx0 := cx - 1.05 * u
	var bx1 := cx + 1.05 * u
	var by0 := cy - 1.00 * u
	var by1 := cy + 1.36 * u
	if left_side:
		bx0 = cx - 0.18 * u
	if folded:
		bx0 = cx - 0.58 * u
		bx1 = cx + 0.58 * u
		by0 = cy - 0.80 * u
		by1 = cy + 1.00 * u
	if stage < 2:
		_draw_extended_sleeve(cx, cy, u, -1.0, shirt, shade, outline)
	if stage < 3:
		_draw_extended_sleeve(cx, cy, u, 1.0, shirt, shade, outline)
	var radius := int(maxf(8.0, u * 0.22))
	draw_style_box(_box(shirt, outline, radius, 2), Rect2(bx0, by0, bx1 - bx0, by1 - by0))
	draw_style_box(_box(Color(0.86, 0.83, 0.75, 0.25), Color(0, 0, 0, 0), radius, 0), Rect2(bx0 + 2.0, by0 + 3.0, minf((bx1 - bx0) * 0.22, u * 0.42), by1 - by0 - 6.0))
	draw_line(Vector2(bx0 + u * 0.10, by1 - u * 0.18), Vector2(bx1 - u * 0.10, by1 - u * 0.18), Color(0.72, 0.68, 0.60, 0.55), 1.5)
	var collar_scale := clampf((bx1 - bx0) / (2.10 * u), 0.45, 1.0)
	_draw_collar(cx, by0, u, collar_scale, shirt, shade, outline)
	if stage >= 1:
		var placket_x := (bx0 + bx1) * 0.5
		draw_line(Vector2(placket_x, by0 + 0.55 * u), Vector2(placket_x, by1 - 0.10 * u), Color(0.75, 0.71, 0.63, 0.90), 2.0)
		for button_i in range(4):
			var button_y := by0 + (0.80 + float(button_i) * 0.50) * u
			if button_y > by1 - 0.12 * u:
				break
			draw_circle(Vector2(placket_x, button_y), maxf(2.0, 0.055 * u), buttons)
			draw_circle(Vector2(placket_x - 0.02 * u, button_y - 0.02 * u), maxf(0.7, 0.018 * u), Color(1.0, 0.92, 0.78, 0.70))
	else:
		draw_line(Vector2(cx - 0.10 * u, by0 + 0.50 * u), Vector2(cx - 0.07 * u, by1 - 0.10 * u), Color(0.75, 0.71, 0.63, 0.85), 2.0)
		draw_line(Vector2(cx + 0.10 * u, by0 + 0.50 * u), Vector2(cx + 0.07 * u, by1 - 0.10 * u), Color(0.75, 0.71, 0.63, 0.85), 2.0)
	if stage >= 2 and not folded and stage < 4:
		_draw_folded_sleeve(cx - 0.68 * u, cy - 0.34 * u, u, shade, outline)
	if stage >= 3 and not folded and stage < 4:
		_draw_folded_sleeve(cx + 0.68 * u, cy - 0.34 * u, u, shade, outline)
	if stage >= 4 and not folded:
		draw_line(Vector2(bx0 + 0.08 * u, by0 + 0.25 * u), Vector2(bx0 + 0.08 * u, by1 - 0.25 * u), Color(0.68, 0.64, 0.56, 0.75), 2.0)
		_draw_folded_sleeve(cx + 0.62 * u, cy - 0.34 * u, u, shade, outline)
	if folded:
		draw_style_box(_box(Color(0, 0, 0, 0), Color(0.62, 0.58, 0.50, 0.70), radius, 1), Rect2(bx0 + 0.06 * u, by0 + 0.06 * u, bx1 - bx0 - 0.12 * u, by1 - by0 - 0.12 * u))
		draw_line(Vector2(cx, by0 + 0.16 * u), Vector2(cx, by1 - 0.16 * u), Color(0.66, 0.62, 0.54, 0.70), 2.0)

func _draw_extended_sleeve(cx: float, cy: float, u: float, side: float, shirt: Color, shade: Color, outline: Color) -> void:
	var pts := PackedVector2Array([
		Vector2(cx + side * 0.95 * u, cy - 0.95 * u),
		Vector2(cx + side * 1.95 * u, cy - 0.30 * u),
		Vector2(cx + side * 2.25 * u, cy + 0.55 * u),
		Vector2(cx + side * 1.55 * u, cy + 0.85 * u),
		Vector2(cx + side * 0.85 * u, cy + 0.15 * u),
	])
	draw_colored_polygon(pts, shirt)
	draw_polyline(PackedVector2Array(Array(pts) + [pts[0]]), outline, 2.0, true)
	draw_line(Vector2(cx + side * 1.80 * u, cy + 0.25 * u), Vector2(cx + side * 2.08 * u, cy + 0.62 * u), shade, 2.0)
	draw_line(Vector2(cx + side * 0.95 * u, cy - 0.95 * u), Vector2(cx + side * 0.85 * u, cy + 0.15 * u), Color(0.82, 0.78, 0.70, 0.90), 2.0)

func _draw_folded_sleeve(cx: float, cy: float, u: float, shade: Color, outline: Color) -> void:
	var rect := Rect2(cx - 0.37 * u, cy, 0.74 * u, 0.50 * u)
	draw_style_box(_box(shade.lightened(0.18), Color(0.58, 0.54, 0.46, 0.80), int(maxf(6.0, u * 0.12)), 1), rect)
	draw_line(Vector2(rect.position.x + 4.0, rect.position.y + rect.size.y * 0.55), Vector2(rect.end.x - 4.0, rect.position.y + rect.size.y * 0.55), Color(0.62, 0.58, 0.50, 0.55), 1.5)

func _draw_collar(cx: float, by0: float, u: float, cs: float, shirt: Color, _shade: Color, outline: Color) -> void:
	var neck := PackedVector2Array([
		Vector2(cx - 0.40 * u * cs, by0 + 0.03 * u),
		Vector2(cx + 0.40 * u * cs, by0 + 0.03 * u),
		Vector2(cx, by0 + 0.62 * u),
	])
	draw_colored_polygon(neck, Color(0.80, 0.77, 0.69))
	draw_line(neck[0], neck[1], Color(0.62, 0.57, 0.48, 0.70), 1.5)
	var left := PackedVector2Array([
		Vector2(cx - 0.64 * u * cs, by0),
		Vector2(cx - 0.12 * u * cs, by0 + 0.06 * u),
		Vector2(cx, by0 + 0.22 * u),
		Vector2(cx - 0.42 * u * cs, by0 + 0.34 * u),
	])
	draw_colored_polygon(left, shirt)
	draw_polyline(PackedVector2Array(Array(left) + [left[0]]), outline, 2.0, true)
	var right := PackedVector2Array([
		Vector2(cx + 0.64 * u * cs, by0),
		Vector2(cx + 0.12 * u * cs, by0 + 0.06 * u),
		Vector2(cx, by0 + 0.22 * u),
		Vector2(cx + 0.42 * u * cs, by0 + 0.34 * u),
	])
	draw_colored_polygon(right, shirt)
	draw_polyline(PackedVector2Array(Array(right) + [right[0]]), outline, 2.0, true)

func _draw_card(index: int, rect: Rect2) -> void:
	var done := _done.has(String(steps[index]))
	var focused := has_focus() and _keyboard_nav and index == _cursor
	var hovered := index == _hover_index
	var fill := Color(0.86, 0.93, 0.85) if done else PAPER
	var border := DONE_GREEN if done else Color(0.72, 0.58, 0.40)
	if focused or hovered:
		border = GOLD
		fill = fill.lightened(0.03)
	draw_style_box(_box(fill, border, UiScale.RADIUS_MD, 3 if (focused or hovered) else 2), rect)
	var text_color := Color(0.16, 0.33, 0.22) if done else INK
	var text := String(steps[index])
	var font_size := UiScale.TYPE_BODY
	if _font != null and _font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x > rect.size.x - 16.0:
		font_size = UiScale.TYPE_CAPTION
	if _font != null:
		draw_string(_font, Vector2(rect.position.x + 8.0, rect.get_center().y + font_size * 0.35), text, HORIZONTAL_ALIGNMENT_CENTER, rect.size.x - 16.0, font_size, text_color)
	if done:
		var badge := Vector2(rect.end.x - 14.0, rect.position.y + 14.0)
		draw_circle(badge, 8.0, DONE_GREEN)
		draw_line(badge + Vector2(-4.0, 0.0), badge + Vector2(-1.0, 3.0), Color(1.0, 1.0, 1.0), 2.0, true)
		draw_line(badge + Vector2(-1.0, 3.0), badge + Vector2(4.0, -3.0), Color(1.0, 1.0, 1.0), 2.0, true)

func _ellipse(center: Vector2, rx: float, ry: float, color: Color) -> void:
	var pts := PackedVector2Array()
	for i in range(28):
		var a := TAU * float(i) / 28.0
		pts.append(center + Vector2(cos(a) * rx, sin(a) * ry))
	draw_colored_polygon(pts, color)

func _box(color: Color, border: Color, radius: int, border_width: int) -> StyleBoxFlat:
	var box := StyleBoxFlat.new()
	box.bg_color = color
	box.set_border_width_all(border_width)
	box.border_color = border
	box.set_corner_radius_all(radius)
	return box
