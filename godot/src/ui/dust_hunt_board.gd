class_name ArtDustHuntBoard
extends Control

const UiScale := preload("res://src/core/ui_scale.gd")

signal target_pressed(index: int)

const BOARD_HEIGHT := 320.0
const INK := Color(0.176, 0.129, 0.094)
const PAPER := Color(1.0, 0.973, 0.933)
const FOCUS_GOLD := Color(0.72, 0.52, 0.24)
const SPOT_KEYS := [KEY_1, KEY_2, KEY_3, KEY_4, KEY_5, KEY_6]
# Scene-space layout for the six original hiding spots, in the same order as
# ArtHomeActivities.items_id: under table, cupboard corner, behind door,
# shelf edge, under chair, between rug folds.
const SPOT_LAYOUT := [
	Vector2(0.360, 0.800),
	Vector2(0.115, 0.700),
	Vector2(0.812, 0.700),
	Vector2(0.445, 0.315),
	Vector2(0.665, 0.840),
	Vector2(0.505, 0.895),
]

var labels: Array = []
var target_index := 0
var hits := 0
var round_count := 3
var _found: Array = []
var _pulse := 0.0
var _cursor := 0
var _hover_spot := -1
var _keyboard_nav := false
var _font: Font
var _emulate_mouse_from_touch := true
var _pad_cursor := ArtPadCursor.new()

func _ready() -> void:
	_emulate_mouse_from_touch = bool(ProjectSettings.get_setting("input_devices/pointing/emulate_mouse_from_touch", true))
	mouse_filter = Control.MOUSE_FILTER_STOP
	focus_mode = Control.FOCUS_ALL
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

func configure(new_labels: Array, target_total: int) -> void:
	labels = new_labels.duplicate()
	round_count = maxi(1, target_total)
	target_index = 0
	hits = 0
	_found.clear()
	_cursor = 0
	_hover_spot = -1
	_pulse = 0.0
	queue_redraw()

func set_state(new_target: int, new_hits: int, new_total: int, found_indices: Array = []) -> void:
	target_index = clampi(new_target, 0, maxi(0, labels.size() - 1))
	hits = new_hits
	round_count = maxi(1, new_total)
	_found = found_indices.duplicate()
	queue_redraw()

func is_found(index: int) -> bool:
	return _found.has(index)

func set_pulse(phase: float) -> void:
	_pulse = phase
	queue_redraw()

func _scene_rect() -> Rect2:
	return Rect2(9.0, 9.0, maxf(0.0, size.x - 18.0), maxf(0.0, size.y - 18.0))

func _spot_local(index: int) -> Vector2:
	var scene := _scene_rect()
	var layout: Vector2 = SPOT_LAYOUT[index % SPOT_LAYOUT.size()]
	return Vector2(scene.size.x * layout.x, scene.size.y * layout.y)

func _spot_center(index: int) -> Vector2:
	return _scene_rect().position + _spot_local(index)

func _spot_radius() -> float:
	return clampf(size.x * 0.040, 23.0, 28.8)

func _spot_hit_radius() -> float:
	return _spot_radius() * 1.10

func _spot_rect(index: int) -> Rect2:
	var hit := _spot_hit_radius()
	return Rect2(_spot_center(index) - Vector2(hit, hit), Vector2(hit * 2.0, hit * 2.0))

func _spot_at(point: Vector2) -> int:
	var hit := _spot_hit_radius()
	for index in range(mini(SPOT_LAYOUT.size(), labels.size())):
		if point.distance_to(_spot_center(index)) <= hit:
			return index
	return -1

func _emit_target(index: int) -> void:
	if index < 0 or index >= labels.size():
		return
	_hover_spot = -1
	queue_redraw()
	target_pressed.emit(index)

func _move_cursor(delta_index: int) -> void:
	var count := maxi(1, labels.size())
	_cursor = posmod(_cursor + delta_index, count)
	queue_redraw()

func _process(delta: float) -> void:
	if not has_focus():
		return
	var pad := _pad_cursor.poll(delta)
	var move: Vector2 = pad["move"]
	if move.x < 0.0 or move.y < 0.0:
		_keyboard_nav = true
		_move_cursor(-1)
	elif move.x > 0.0 or move.y > 0.0:
		_keyboard_nav = true
		_move_cursor(1)
	if bool(pad["accept"]):
		_emit_target(_cursor)

func _on_mouse_exited() -> void:
	if _hover_spot != -1:
		_hover_spot = -1
		queue_redraw()

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		_keyboard_nav = false
		var hovered := _spot_at(event.position)
		if hovered != _hover_spot:
			_hover_spot = hovered
			queue_redraw()
	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		accept_event()
		grab_focus()
		var clicked := _spot_at(event.position)
		if clicked >= 0:
			_emit_target(clicked)
	elif event is InputEventKey and event.pressed and not event.echo:
		accept_event()
		_keyboard_nav = true
		var key_index := SPOT_KEYS.find(event.keycode)
		if key_index >= 0 and key_index < labels.size():
			_emit_target(key_index)
		elif event.keycode == KEY_LEFT or event.keycode == KEY_A or event.keycode == KEY_UP or event.keycode == KEY_W:
			_move_cursor(-1)
		elif event.keycode == KEY_RIGHT or event.keycode == KEY_D or event.keycode == KEY_DOWN or event.keycode == KEY_S:
			_move_cursor(1)
		elif event.keycode == KEY_ENTER or event.keycode == KEY_KP_ENTER or event.keycode == KEY_SPACE:
			_emit_target(_cursor)
	elif not _emulate_mouse_from_touch and event is InputEventScreenTouch and event.pressed:
		accept_event()
		grab_focus()
		var tapped := _spot_at(event.position)
		if tapped >= 0:
			_emit_target(tapped)

func _draw() -> void:
	if size.x <= 1.0 or size.y <= 1.0:
		return
	var bounds := Rect2(Vector2.ZERO, size)
	draw_style_box(_box(Color(0.955, 0.925, 0.885), Color(0.80, 0.72, 0.60), UiScale.RADIUS_LG, 2), bounds)
	var scene := _scene_rect()
	draw_set_transform(scene.position, 0.0, Vector2.ONE)
	_draw_room(scene.size.x, scene.size.y)
	for index in range(mini(SPOT_LAYOUT.size(), labels.size())):
		_draw_dust(_spot_local(index), _spot_radius(), index == target_index, _found.has(index))
	if _keyboard_nav and has_focus():
		_draw_cursor(_spot_local(clampi(_cursor, 0, labels.size() - 1)))
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
	draw_style_box(_box(Color(0, 0, 0, 0), Color(0.70, 0.59, 0.44, 0.88), UiScale.RADIUS_SM, 2), scene)
	if has_focus():
		draw_style_box(_box(Color(0, 0, 0, 0), FOCUS_GOLD, UiScale.RADIUS_LG, 3), bounds.grow(-3.0))
	var tooltip := ""
	if _hover_spot >= 0 and _hover_spot < labels.size():
		tooltip = String(labels[_hover_spot])
	elif _keyboard_nav and has_focus() and _cursor < labels.size():
		tooltip = String(labels[_cursor])
	if tooltip != "":
		_draw_tooltip(tooltip)

func _draw_room(w: float, h: float) -> void:
	var floor_y := h * 0.72
	draw_rect(Rect2(0.0, 0.0, w, floor_y), Color(0.927, 0.886, 0.806))
	var stripe_step := maxf(24.0, w * 0.045)
	var stripe_x := stripe_step * 0.5
	while stripe_x < w:
		draw_line(Vector2(stripe_x, 0.0), Vector2(stripe_x, floor_y - 8.0), Color(0.72, 0.63, 0.50, 0.10), 1.0)
		stripe_x += stripe_step
	draw_line(Vector2(0.0, floor_y * 0.78), Vector2(w, floor_y * 0.78), Color(0.78, 0.70, 0.58, 0.40), 1.0)
	draw_rect(Rect2(0.0, floor_y, w, h - floor_y), Color(0.635, 0.495, 0.355))
	draw_rect(Rect2(0.0, floor_y, w, minf(12.0, h - floor_y)), Color(0.25, 0.17, 0.11, 0.10))
	var rows := 5
	for row in range(1, rows):
		var fy := floor_y + (h - floor_y) * float(row) / float(rows)
		draw_line(Vector2(0.0, fy), Vector2(w, fy), Color(0.40, 0.29, 0.19, 0.18), 1.0)
	for row in range(rows):
		var y0 := floor_y + (h - floor_y) * float(row) / float(rows)
		var y1 := floor_y + (h - floor_y) * float(row + 1) / float(rows)
		var seam_x := w * (0.20 if row % 2 == 0 else 0.62)
		draw_line(Vector2(seam_x, y0 + 2.0), Vector2(seam_x, y1 - 1.0), Color(0.40, 0.29, 0.19, 0.12), 1.0)
	draw_rect(Rect2(0.0, floor_y - 8.0, w, 8.0), Color(0.882, 0.824, 0.706))
	draw_line(Vector2(0.0, floor_y - 8.0), Vector2(w, floor_y - 8.0), Color(0.58, 0.48, 0.36, 0.60), 1.0)
	_draw_window(w, h)
	_draw_picture(w, h)
	_draw_shelf(w, h)
	_draw_cupboard(w, h)
	_draw_door(w, h)
	_draw_rug(w, h)
	_draw_table(w, h)
	_draw_chair(w, h)

func _window_rect(w: float, h: float) -> Rect2:
	return Rect2(w * 0.60, h * 0.10, w * 0.17, h * 0.32)

func _draw_window(w: float, h: float) -> void:
	var wr := _window_rect(w, h)
	draw_style_box(_box(Color(0.93, 0.87, 0.74), Color(0.55, 0.43, 0.30), UiScale.RADIUS_SM, 3), wr.grow(5.0))
	draw_style_box(_box(Color(0.72, 0.86, 0.92), Color(0.58, 0.55, 0.45, 0.80), UiScale.RADIUS_SM, 1), wr)
	draw_rect(Rect2(wr.position.x + 2.0, wr.position.y + 2.0, wr.size.x - 4.0, wr.size.y * 0.40), Color(1.0, 1.0, 1.0, 0.16))
	draw_circle(Vector2(wr.position.x + wr.size.x * 0.32, wr.position.y + wr.size.y * 0.35), wr.size.y * 0.11, Color(1.0, 1.0, 1.0, 0.55))
	draw_circle(Vector2(wr.position.x + wr.size.x * 0.45, wr.position.y + wr.size.y * 0.31), wr.size.y * 0.14, Color(1.0, 1.0, 1.0, 0.60))
	draw_rect(Rect2(wr.position.x + 1.0, wr.end.y - wr.size.y * 0.22, wr.size.x - 2.0, wr.size.y * 0.22), Color(0.48, 0.62, 0.42, 0.85))
	draw_line(Vector2(wr.get_center().x, wr.position.y), Vector2(wr.get_center().x, wr.end.y), Color(0.90, 0.85, 0.74), 3.0)
	draw_line(Vector2(wr.position.x, wr.get_center().y), Vector2(wr.end.x, wr.get_center().y), Color(0.90, 0.85, 0.74), 3.0)
	draw_style_box(_box(Color(0.86, 0.78, 0.64), Color(0.55, 0.43, 0.30), UiScale.RADIUS_SM, 1), Rect2(wr.position.x - 8.0, wr.end.y + 4.0, wr.size.x + 16.0, 6.0))
	var beam := PackedVector2Array([
		Vector2(wr.position.x + wr.size.x * 0.15, wr.end.y),
		Vector2(wr.position.x + wr.size.x * 0.85, wr.end.y),
		Vector2(w * 0.78, h * 0.98),
		Vector2(w * 0.55, h * 0.98),
	])
	draw_colored_polygon(beam, Color(1.0, 0.94, 0.74, 0.09))

func _draw_picture(w: float, h: float) -> void:
	var frame := Rect2(w * 0.315, h * 0.10, w * 0.16, h * 0.15)
	draw_style_box(_box(Color(0.58, 0.42, 0.28), Color(0.34, 0.23, 0.14), UiScale.RADIUS_SM, 3), frame)
	var inner := frame.grow(-5.0)
	draw_rect(inner, Color(0.94, 0.88, 0.74))
	draw_circle(Vector2(inner.position.x + inner.size.x * 0.72, inner.position.y + inner.size.y * 0.34), minf(inner.size.y, inner.size.x) * 0.14, Color(0.90, 0.62, 0.30))
	var back_hill := PackedVector2Array([
		Vector2(inner.position.x, inner.end.y),
		Vector2(inner.position.x + inner.size.x * 0.30, inner.position.y + inner.size.y * 0.45),
		Vector2(inner.position.x + inner.size.x * 0.62, inner.end.y),
	])
	draw_colored_polygon(back_hill, Color(0.45, 0.55, 0.36))
	var front_hill := PackedVector2Array([
		Vector2(inner.position.x + inner.size.x * 0.35, inner.end.y),
		Vector2(inner.position.x + inner.size.x * 0.72, inner.position.y + inner.size.y * 0.52),
		Vector2(inner.end.x, inner.end.y),
	])
	draw_colored_polygon(front_hill, Color(0.34, 0.45, 0.30))

func _draw_shelf(w: float, h: float) -> void:
	var y := h * 0.345
	var x0 := w * 0.29
	var x1 := w * 0.505
	draw_line(Vector2(x0 + 10.0, y + 6.0), Vector2(x0 + 10.0, y + 22.0), Color(0.36, 0.25, 0.16, 0.75), 3.0)
	draw_line(Vector2(x1 - 10.0, y + 6.0), Vector2(x1 - 10.0, y + 22.0), Color(0.36, 0.25, 0.16, 0.75), 3.0)
	draw_style_box(_box(Color(0.64, 0.48, 0.32), Color(0.36, 0.25, 0.16), UiScale.RADIUS_SM, 2), Rect2(x0, y, x1 - x0, 8.0))
	var book_colors := [Color(0.55, 0.30, 0.25), Color(0.34, 0.46, 0.44), Color(0.76, 0.60, 0.32), Color(0.42, 0.36, 0.52)]
	for i in range(book_colors.size()):
		var bh := 22.0 + float(i % 2) * 6.0
		var book_color: Color = book_colors[i]
		draw_style_box(_box(book_color, book_color.darkened(0.25), UiScale.RADIUS_SM, 1), Rect2(x0 + 10.0 + float(i) * 11.0, y - bh, 9.0, bh))

func _draw_cupboard(w: float, h: float) -> void:
	var x0 := w * 0.02
	var x1 := w * 0.205
	var y0 := h * 0.27
	var y1 := h * 0.735
	var body := Rect2(x0, y0 + 10.0, x1 - x0, y1 - y0 - 10.0)
	_ellipse(Vector2((x0 + x1) * 0.5, y1), (x1 - x0) * 0.56, 6.0, Color(0.14, 0.09, 0.05, 0.16))
	draw_style_box(_box(Color(0.58, 0.43, 0.30), Color(0.36, 0.25, 0.16), UiScale.RADIUS_SM, 2), body)
	draw_style_box(_box(Color(0.66, 0.50, 0.34), Color(0.36, 0.25, 0.16), UiScale.RADIUS_SM, 2), Rect2(x0 - 2.0, y0, x1 - x0 + 4.0, 13.0))
	var door_w := (body.size.x - 6.0) * 0.5
	for side in range(2):
		var dx := body.position.x + 2.0 + float(side) * (door_w + 2.0)
		draw_style_box(_box(Color(0.52, 0.38, 0.26), Color(0.36, 0.25, 0.16), UiScale.RADIUS_SM, 1), Rect2(dx, body.position.y + 9.0, door_w, body.size.y - 20.0))
		draw_style_box(_box(Color(0.55, 0.41, 0.28), Color(0.38, 0.27, 0.18, 0.80), UiScale.RADIUS_SM, 1), Rect2(dx + 4.0, body.position.y + 16.0, door_w - 8.0, body.size.y - 38.0))
		var knob_x := dx + (door_w - 5.0 if side == 0 else 5.0)
		draw_circle(Vector2(knob_x, body.position.y + body.size.y * 0.52), 2.6, Color(0.90, 0.74, 0.40))

func _draw_door(w: float, h: float) -> void:
	var x0 := w * 0.795
	var x1 := w * 0.985
	var y0 := h * 0.15
	var y1 := h * 0.735
	draw_style_box(_box(Color(0.50, 0.37, 0.25), Color(0.32, 0.22, 0.14), UiScale.RADIUS_SM, 2), Rect2(x0, y0, x1 - x0, y1 - y0))
	var leaf_x := x0 + (x1 - x0) * 0.10
	draw_style_box(_box(Color(0.16, 0.12, 0.09, 0.85), Color(0, 0, 0, 0), UiScale.RADIUS_SM, 0), Rect2(x0 + 4.0, y0 + 6.0, leaf_x - x0 - 2.0, y1 - y0 - 10.0))
	draw_style_box(_box(Color(0.89, 0.80, 0.64), Color(0.62, 0.50, 0.35), UiScale.RADIUS_SM, 2), Rect2(leaf_x, y0 + 6.0, x1 - leaf_x - 4.0, y1 - y0 - 10.0))
	var panel_x := leaf_x + 8.0
	var panel_w := x1 - leaf_x - 24.0
	draw_style_box(_box(Color(0.86, 0.76, 0.59), Color(0.62, 0.50, 0.35, 0.80), UiScale.RADIUS_SM, 1), Rect2(panel_x, y0 + 22.0, panel_w, (y1 - y0) * 0.30))
	draw_style_box(_box(Color(0.86, 0.76, 0.59), Color(0.62, 0.50, 0.35, 0.80), UiScale.RADIUS_SM, 1), Rect2(panel_x, y0 + 24.0 + (y1 - y0) * 0.30, panel_w, (y1 - y0) * 0.39))
	draw_circle(Vector2(x1 - 18.0, y0 + (y1 - y0) * 0.52), 3.2, Color(0.90, 0.74, 0.40))
	draw_circle(Vector2(x1 - 18.0, y0 + (y1 - y0) * 0.52), 1.4, Color(0.62, 0.46, 0.24))

func _draw_table(w: float, h: float) -> void:
	var top_y := h * 0.60
	var x0 := w * 0.285
	var x1 := w * 0.565
	_ellipse(Vector2((x0 + x1) * 0.5, h * 0.80), (x1 - x0) * 0.42, h * 0.035, Color(0.16, 0.11, 0.07, 0.13))
	for leg_offset in [0.035, 0.965]:
		var lx := x0 + (x1 - x0) * float(leg_offset)
		draw_style_box(_box(Color(0.48, 0.34, 0.22), Color(0.32, 0.22, 0.14), UiScale.RADIUS_SM, 1), Rect2(lx - 5.0, top_y + 10.0, 10.0, h * 0.24))
	draw_style_box(_box(Color(0.52, 0.37, 0.24), Color(0.32, 0.22, 0.14), UiScale.RADIUS_SM, 1), Rect2(x0 + 12.0, top_y + 6.0, x1 - x0 - 24.0, 10.0))
	draw_style_box(_box(Color(0.64, 0.47, 0.30), Color(0.36, 0.25, 0.16), UiScale.RADIUS_SM, 2), Rect2(x0, top_y, x1 - x0, h * 0.055))
	draw_line(Vector2(x0 + 10.0, top_y + 4.0), Vector2(x1 - 10.0, top_y + 4.0), Color(0.80, 0.62, 0.40, 0.50), 1.5)
	draw_style_box(_box(Color(0.84, 0.88, 0.86), Color(0.45, 0.55, 0.55), UiScale.RADIUS_SM, 1), Rect2(x0 + (x1 - x0) * 0.20, top_y - 15.0, 34.0, 15.0))
	draw_style_box(_box(Color(0.80, 0.52, 0.34), Color(0.55, 0.35, 0.22), UiScale.RADIUS_SM, 1), Rect2(x0 + (x1 - x0) * 0.56, top_y - 7.0, 46.0, 7.0))

func _draw_chair(w: float, h: float) -> void:
	var x0 := w * 0.60
	var x1 := w * 0.73
	var seat_y := h * 0.685
	_ellipse(Vector2((x0 + x1) * 0.5, h * 0.865), (x1 - x0) * 0.5, h * 0.03, Color(0.16, 0.11, 0.07, 0.13))
	draw_style_box(_box(Color(0.56, 0.41, 0.27), Color(0.34, 0.23, 0.14), UiScale.RADIUS_SM, 2), Rect2(x0 + 8.0, h * 0.50, x1 - x0 - 16.0, h * 0.055))
	draw_style_box(_box(Color(0.52, 0.38, 0.25), Color(0.34, 0.23, 0.14), UiScale.RADIUS_SM, 1), Rect2(x0 + 8.0, h * 0.50 + 14.0, 6.0, seat_y - h * 0.50 - 8.0))
	draw_style_box(_box(Color(0.52, 0.38, 0.25), Color(0.34, 0.23, 0.14), UiScale.RADIUS_SM, 1), Rect2(x1 - 14.0, h * 0.50 + 14.0, 6.0, seat_y - h * 0.50 - 8.0))
	for slat in range(2):
		var sy := h * 0.50 + 23.0 + float(slat) * 13.0
		draw_line(Vector2(x0 + 15.0, sy), Vector2(x1 - 15.0, sy), Color(0.42, 0.29, 0.17, 0.85), 3.0)
	draw_style_box(_box(Color(0.64, 0.47, 0.30), Color(0.36, 0.25, 0.16), UiScale.RADIUS_SM, 2), Rect2(x0, seat_y, x1 - x0, h * 0.035))
	draw_style_box(_box(Color(0.46, 0.32, 0.21), Color(0.32, 0.22, 0.14), UiScale.RADIUS_SM, 1), Rect2(x0 + 3.0, seat_y + 10.0, 7.0, h * 0.18))
	draw_style_box(_box(Color(0.46, 0.32, 0.21), Color(0.32, 0.22, 0.14), UiScale.RADIUS_SM, 1), Rect2(x1 - 10.0, seat_y + 10.0, 7.0, h * 0.18))

func _draw_rug(w: float, h: float) -> void:
	var center := Vector2(w * 0.505, h * 0.915)
	var rx := w * 0.20
	var ry := h * 0.085
	_ellipse(center + Vector2(0.0, 6.0), rx * 1.02, ry * 0.95, Color(0.12, 0.08, 0.05, 0.15))
	_ellipse(center, rx, ry, Color(0.50, 0.22, 0.18))
	_ellipse(center, rx * 0.90, ry * 0.82, Color(0.80, 0.59, 0.30))
	_ellipse(center, rx * 0.82, ry * 0.72, Color(0.55, 0.25, 0.20))
	_ellipse(center, rx * 0.50, ry * 0.45, Color(0.84, 0.66, 0.38))
	for k in range(2):
		var fy := center.y - ry * 0.45 + float(k) * ry * 0.55
		draw_arc(Vector2(center.x, fy + ry * 0.6), rx * 1.15, PI * 1.2, PI * 1.8, 20, Color(0.28, 0.13, 0.10, 0.35), 2.0, true)

func _draw_dust(center: Vector2, radius: float, is_target: bool, found: bool) -> void:
	if found:
		draw_circle(center, radius * 0.62, Color(0.86, 0.98, 0.90, 0.28))
		_draw_sparkle(center, radius * 0.50, Color(0.45, 0.72, 0.55, 0.92))
		return
	if is_target:
		var boost := 0.5 + 0.5 * sin(_pulse * 6.283185 / 0.95)
		draw_circle(center, radius * (1.55 + 0.10 * boost), Color(1.0, 0.84, 0.42, 0.20 + 0.12 * boost))
		draw_arc(center, radius * (1.25 + 0.08 * boost), 0.0, TAU, 40, Color(1.0, 0.80, 0.30, 0.92), 3.0, true)
		for k in range(4):
			var ang := -PI * 0.5 + float(k) * PI * 0.5 + _pulse * 0.6
			var spark := center + Vector2(cos(ang), sin(ang)) * radius * 1.55
			_draw_sparkle(spark, radius * 0.16, Color(1.0, 0.90, 0.55, 0.95))
	else:
		draw_circle(center, radius * 1.25, Color(1.0, 0.97, 0.90, 0.40))
	_ellipse(center + Vector2(0.0, radius * 0.52), radius * 0.95, radius * 0.30, Color(0.16, 0.11, 0.07, 0.22))
	var fluff := Color(0.58, 0.56, 0.52) if not is_target else Color(0.66, 0.62, 0.55)
	draw_circle(center + Vector2(-0.80 * radius, 0.28 * radius), 0.28 * radius, fluff.darkened(0.05))
	draw_circle(center + Vector2(0.80 * radius, 0.30 * radius), 0.26 * radius, fluff.darkened(0.08))
	draw_circle(center + Vector2(-0.45 * radius, 0.12 * radius), 0.55 * radius, fluff)
	draw_circle(center + Vector2(0.42 * radius, 0.16 * radius), 0.50 * radius, fluff)
	draw_circle(center + Vector2(0.0, -0.18 * radius), 0.68 * radius, fluff.lightened(0.08))
	# Cute, minimal eyes so the dust reads as an ART character rather than noise.
	draw_circle(center + Vector2(-0.20 * radius, -0.08 * radius), 0.075 * radius, INK)
	draw_circle(center + Vector2(0.20 * radius, -0.08 * radius), 0.075 * radius, INK)
	draw_circle(center + Vector2(-0.18 * radius, -0.11 * radius), 0.025 * radius, Color(1.0, 1.0, 1.0, 0.90))
	draw_circle(center + Vector2(0.22 * radius, -0.11 * radius), 0.025 * radius, Color(1.0, 1.0, 1.0, 0.90))

func _draw_sparkle(center: Vector2, radius: float, color: Color) -> void:
	var short := radius * 0.26
	draw_colored_polygon(PackedVector2Array([
		center + Vector2(0.0, -radius), center + Vector2(short, 0.0),
		center + Vector2(0.0, radius), center + Vector2(-short, 0.0),
	]), color)
	draw_colored_polygon(PackedVector2Array([
		center + Vector2(-radius, 0.0), center + Vector2(0.0, -short),
		center + Vector2(radius, 0.0), center + Vector2(0.0, short),
	]), color)
	draw_circle(center, short * 0.85, color.lightened(0.30))

func _draw_cursor(center: Vector2) -> void:
	var radius := _spot_radius() * 1.72
	for step in range(12):
		var start := TAU * float(step) / 12.0
		draw_arc(center, radius, start, start + TAU / 24.0, 5, Color(1.0, 0.97, 0.90, 0.95), 2.5, true)

func _draw_tooltip(text: String) -> void:
	if _font == null or text == "":
		return
	var font_size := UiScale.TYPE_CAPTION
	var text_w := _font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x
	var pill_w := minf(text_w + 26.0, size.x - 24.0)
	var rect := Rect2((size.x - pill_w) * 0.5, 7.0, pill_w, 26.0)
	draw_style_box(_box(Color(0.14, 0.11, 0.08, 0.88), Color(0.72, 0.52, 0.24, 0.92), UiScale.RADIUS_PILL, 1), rect)
	draw_string(_font, Vector2(rect.position.x + 13.0, rect.position.y + 18.0), text, HORIZONTAL_ALIGNMENT_LEFT, pill_w - 20.0, font_size, Color(1.0, 0.94, 0.82))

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
