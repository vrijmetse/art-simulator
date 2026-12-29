class_name ArtSockMatchBoard
extends Control

const UiScale := preload("res://src/core/ui_scale.gd")

signal card_pressed(index: int)

const BOARD_HEIGHT := 292.0
const CARD_ASPECT := 0.86
const INK := Color(0.176, 0.129, 0.094)
const PAPER := Color(1.0, 0.973, 0.933)
const GOLD := Color(0.72, 0.52, 0.24)
const MAT := Color(0.937, 0.918, 0.855)
const MAT_EDGE := Color(0.80, 0.70, 0.55)
const CARD_BACK := Color(0.145, 0.329, 0.353)
const CARD_BACK_EDGE := Color(0.78, 0.60, 0.32)
const CARD_BACK_MEDAL := Color(0.112, 0.259, 0.286)
const TWILL := Color(0.96, 0.91, 0.82, 0.15)
const MATCH_BG := Color(0.910, 0.961, 0.925)
const MATCH_EDGE := Color(0.129, 0.431, 0.263)
const SOCK_PALETTES := [
	{
		"base": Color(0.18, 0.43, 0.45),
		"accent": Color(0.96, 0.91, 0.80),
		"cuff": Color(0.96, 0.91, 0.80),
		"edge": Color(0.08, 0.25, 0.27),
	},
	{
		"base": Color(0.93, 0.89, 0.80),
		"accent": Color(0.73, 0.36, 0.27),
		"cuff": Color(0.73, 0.36, 0.27),
		"edge": Color(0.35, 0.25, 0.17),
	},
	{
		"base": Color(0.82, 0.34, 0.27),
		"accent": Color(0.98, 0.97, 0.94),
		"cuff": Color(0.98, 0.97, 0.94),
		"edge": Color(0.36, 0.13, 0.10),
	},
	{
		"base": Color(0.80, 0.61, 0.28),
		"accent": Color(0.36, 0.24, 0.14),
		"cuff": Color(0.36, 0.24, 0.14),
		"edge": Color(0.29, 0.19, 0.09),
	},
]

var labels: Array = []
var card_styles: Array = []
var _face_up: Array = []
var _matched: Array = []
var _flip: Array = []
var _font: Font
var _focus_index := 0
var _hover_index := -1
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
	mouse_exited.connect(_on_mouse_exited)
	focus_entered.connect(queue_redraw)
	focus_exited.connect(queue_redraw)
	set_process(true)

func configure(new_labels: Array, new_styles: Array = []) -> void:
	labels = new_labels.duplicate()
	card_styles.clear()
	_face_up.clear()
	_matched.clear()
	_flip.clear()
	for index in range(labels.size()):
		card_styles.append(int(new_styles[index]) if index < new_styles.size() else _style_from_label(String(labels[index])))
		_face_up.append(false)
		_matched.append(false)
		_flip.append(0.0)
	_focus_index = 0
	_hover_index = -1
	queue_redraw()

func card_count() -> int:
	return labels.size()

func is_face_up(index: int) -> bool:
	return index >= 0 and index < _face_up.size() and bool(_face_up[index])

func is_matched(index: int) -> bool:
	return index >= 0 and index < _matched.size() and bool(_matched[index])

func face_up(index: int) -> void:
	if index >= 0 and index < _face_up.size():
		_face_up[index] = true
		queue_redraw()

func face_down(index: int) -> void:
	if index >= 0 and index < _face_up.size() and not bool(_matched[index]):
		_face_up[index] = false
		queue_redraw()

func mark_matched(index: int) -> void:
	if index >= 0 and index < _face_up.size():
		_matched[index] = true
		_face_up[index] = true
		queue_redraw()

func card_rects() -> Array:
	var count := labels.size()
	if count <= 0 or size.x <= 1.0 or size.y <= 1.0:
		return []
	var columns := _columns()
	var rows := int(ceil(float(count) / float(columns)))
	var gap := float(UiScale.SPACE_2)
	var pad := float(UiScale.SPACE_2)
	var avail_w := size.x - pad * 2.0 - gap * float(columns - 1)
	var avail_h := size.y - pad * 2.0 - gap * float(rows - 1)
	if avail_w <= 0.0 or avail_h <= 0.0:
		return []
	var card_w := minf(avail_w / float(columns), (avail_h / float(rows)) / CARD_ASPECT)
	card_w = maxf(card_w, 1.0)
	var card_h := card_w * CARD_ASPECT
	var grid_w := card_w * float(columns) + gap * float(columns - 1)
	var grid_h := card_h * float(rows) + gap * float(rows - 1)
	var x0 := (size.x - grid_w) * 0.5
	var y0 := (size.y - grid_h) * 0.5
	var rects: Array = []
	for index in range(count):
		var col := index % columns
		var row := int(index / columns)
		rects.append(Rect2(x0 + float(col) * (card_w + gap), y0 + float(row) * (card_h + gap), card_w, card_h))
	return rects

func _columns() -> int:
	var count := labels.size()
	if count <= 0:
		return 4
	return maxi(1, mini(4 if size.x >= 520.0 else 3, count))

func _style_from_label(label: String) -> int:
	var low := label.to_lower()
	if "garis" in low or "stripe" in low:
		return 0
	if "polos" in low or "plain" in low:
		return 1
	if "olahraga" in low or "sport" in low:
		return 2
	if "wol" in low or "wool" in low:
		return 3
	return abs(label.hash()) % SOCK_PALETTES.size()

func _process(delta: float) -> void:
	var moving := false
	for index in range(_flip.size()):
		var target := 1.0 if (bool(_face_up[index]) or bool(_matched[index])) else 0.0
		var current := float(_flip[index])
		if not is_equal_approx(current, target):
			_flip[index] = move_toward(current, target, delta * 8.0)
			moving = true
	if moving:
		queue_redraw()
	if has_focus():
		var pad := _pad_cursor.poll(delta)
		var move: Vector2 = pad["move"]
		if move.x != 0.0 or move.y != 0.0:
			_focus_step(int(move.x), int(move.y))
			_hover_index = -1
			queue_redraw()
		if bool(pad["accept"]) and _focus_index >= 0 and _focus_index < labels.size():
			card_pressed.emit(_focus_index)

func _draw() -> void:
	if size.x <= 1.0 or size.y <= 1.0:
		return
	draw_style_box(_box(MAT, MAT_EDGE, UiScale.RADIUS_LG, 2), Rect2(Vector2.ZERO, size))
	draw_style_box(_box(Color(0.0, 0.0, 0.0, 0.0), Color(MAT_EDGE.r, MAT_EDGE.g, MAT_EDGE.b, 0.35), UiScale.RADIUS_MD, 1), Rect2(Vector2(4.0, 4.0), size - Vector2(8.0, 8.0)))
	var rects := card_rects()
	for index in range(rects.size()):
		_draw_card(index, rects[index])
	if has_focus() and _focus_index >= 0 and _focus_index < rects.size():
		draw_style_box(_box(Color(0.0, 0.0, 0.0, 0.0), GOLD, UiScale.RADIUS_MD, 3), rects[_focus_index].grow(3.0))

func _draw_card(index: int, rect: Rect2) -> void:
	if index >= _flip.size():
		return
	var progress := clampf(float(_flip[index]), 0.0, 1.0)
	var scale_x := maxf(0.06, absf(cos(progress * PI)))
	var local := Rect2(-rect.size * 0.5, rect.size)
	var shadow_alpha := 0.10 if bool(_matched[index]) else 0.17
	draw_set_transform(rect.get_center(), 0.0, Vector2(scale_x, 1.0))
	draw_style_box(_box(Color(0.13, 0.09, 0.05, shadow_alpha), Color(0.0, 0.0, 0.0, 0.0), UiScale.RADIUS_MD, 0), Rect2(local.position + Vector2(0.0, 3.0), local.size))
	if progress >= 0.5:
		_draw_card_face(index, local)
	else:
		_draw_card_back(index, local)
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)

func _draw_card_back(index: int, rect: Rect2) -> void:
	var edge := CARD_BACK_EDGE.lightened(0.14) if index == _hover_index else CARD_BACK_EDGE
	draw_style_box(_box(CARD_BACK, edge, UiScale.RADIUS_MD, 2), rect)
	_draw_twill(rect.grow(-UiScale.SPACE_1), TWILL, 9.0)
	var radius := minf(rect.size.x, rect.size.y) * 0.20
	draw_circle(Vector2.ZERO, radius, CARD_BACK_MEDAL)
	draw_arc(Vector2.ZERO, radius, 0.0, TAU, 36, GOLD, 2.0, true)
	var font_size := UiScale.TYPE_TITLE if rect.size.y >= 110.0 else UiScale.TYPE_SUBHEAD
	draw_string(_font, Vector2(-rect.size.x * 0.5, font_size * 0.36), "?", HORIZONTAL_ALIGNMENT_CENTER, rect.size.x, font_size, GOLD)

func _draw_card_face(index: int, rect: Rect2) -> void:
	var matched := bool(_matched[index])
	var style_index := int(card_styles[index]) % SOCK_PALETTES.size()
	var palette: Dictionary = SOCK_PALETTES[style_index]
	var edge: Color = palette["edge"]
	if matched:
		edge = MATCH_EDGE
	elif index == _hover_index:
		edge = edge.lightened(0.20)
	draw_style_box(_box(MATCH_BG if matched else PAPER, edge, UiScale.RADIUS_MD, 2), rect)
	_draw_sock(Vector2(0.0, -rect.size.y * 0.10), rect.size.y * 0.20, palette, style_index)
	var font_w := rect.size.x - float(UiScale.SPACE_2) * 2.0
	var text := _fit_label(_display_label(String(labels[index])), font_w)
	var baseline := rect.end.y - float(UiScale.SPACE_2) - 2.0
	draw_string(_font, Vector2(rect.position.x + float(UiScale.SPACE_2), baseline), text, HORIZONTAL_ALIGNMENT_CENTER, font_w, UiScale.TYPE_CAPTION, INK)
	if matched:
		var badge := Vector2(rect.end.x - 14.0, rect.position.y + 14.0)
		draw_circle(badge, 8.0, MATCH_EDGE)
		draw_polyline(PackedVector2Array([badge + Vector2(-4.0, 0.0), badge + Vector2(-1.0, 3.0), badge + Vector2(4.0, -3.0)]), Color(1.0, 1.0, 1.0), 2.2, true)

func _draw_sock(center: Vector2, unit: float, palette: Dictionary, style_index: int) -> void:
	var base: Color = palette["base"]
	var accent: Color = palette["accent"]
	var cuff: Color = palette["cuff"]
	var edge: Color = palette["edge"]
	var shape: Array[Vector2] = [
		Vector2(-0.72, -1.70), Vector2(0.30, -1.70), Vector2(0.30, 0.05),
		Vector2(1.35, 0.05), Vector2(1.72, 0.28), Vector2(1.78, 0.62),
		Vector2(1.50, 0.92), Vector2(1.25, 1.00), Vector2(-0.30, 1.00),
		Vector2(-0.55, 0.86), Vector2(-0.68, 0.58), Vector2(-0.72, 0.30),
	]
	var points := PackedVector2Array()
	for point in shape:
		points.append(center + point * unit)
	draw_colored_polygon(points, base)
	draw_circle(center + Vector2(-0.38, 0.58) * unit, 0.28 * unit, accent)
	draw_circle(center + Vector2(1.35, 0.58) * unit, 0.36 * unit, accent)
	match style_index % SOCK_PALETTES.size():
		0:
			for yy in [-1.12, -0.52, 0.08]:
				draw_rect(Rect2(center.x - 0.70 * unit, center.y + float(yy) * unit, 0.98 * unit, 0.18 * unit), accent)
			draw_rect(Rect2(center.x + 0.46 * unit, center.y + 0.18 * unit, 0.20 * unit, 0.78 * unit), accent)
		2:
			draw_rect(Rect2(center.x - 0.70 * unit, center.y - 0.62 * unit, 0.98 * unit, 0.22 * unit), accent)
			draw_rect(Rect2(center.x - 0.70 * unit, center.y - 1.34 * unit, 0.98 * unit, 0.16 * unit), accent)
		3:
			for xx in [-0.40, -0.10, 0.20]:
				draw_line(center + Vector2(float(xx), -1.40) * unit, center + Vector2(float(xx), 0.92) * unit, accent, maxf(1.0, unit * 0.06), true)
		_:
			pass
	draw_polyline(PackedVector2Array(Array(points) + [points[0]]), edge, maxf(1.4, unit * 0.075), true)
	var cuff_rect := Rect2(center + Vector2(-0.78, -1.92) * unit, Vector2(1.14, 0.42) * unit)
	draw_style_box(_box(cuff, edge, UiScale.RADIUS_SM, 1), cuff_rect)

func _draw_twill(rect: Rect2, color: Color, step: float) -> void:
	var x0 := rect.position.x
	var y0 := rect.position.y
	var x1 := rect.end.x
	var y1 := rect.end.y
	if x1 <= x0 or y1 <= y0:
		return
	var offset := y0 - x1
	var offset_max := y1 - x0
	while offset <= offset_max:
		var hits: Array[Vector2] = []
		var y_left := x0 + offset
		if y_left >= y0 and y_left <= y1:
			hits.append(Vector2(x0, y_left))
		var y_right := x1 + offset
		if y_right >= y0 and y_right <= y1:
			hits.append(Vector2(x1, y_right))
		var x_top := y0 - offset
		if x_top > x0 and x_top < x1:
			hits.append(Vector2(x_top, y0))
		var x_bottom := y1 - offset
		if x_bottom > x0 and x_bottom < x1:
			hits.append(Vector2(x_bottom, y1))
		if hits.size() >= 2:
			var first := hits[0]
			var second := hits[1]
			for candidate in hits:
				if candidate.distance_squared_to(first) > 0.01:
					second = candidate
					break
			if first.distance_squared_to(second) > 0.01:
				draw_line(first, second, color, 1.0, true)
		offset += step

func _display_label(raw: String) -> String:
	var text := raw
	var low := raw.to_lower()
	if low.begins_with("kaus kaki "):
		text = raw.substr(10)
	elif low.ends_with(" sock"):
		text = raw.substr(0, raw.length() - 5)
	return text.strip_edges().capitalize()

func _fit_label(text: String, width: float) -> String:
	if _font == null or width <= 1.0:
		return text
	var result := text
	while result.length() > 1 and _font.get_string_size(result, HORIZONTAL_ALIGNMENT_LEFT, -1, UiScale.TYPE_CAPTION).x > width:
		result = result.left(result.length() - 2) + "…"
	return result

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		accept_event()
		_activate_at(event.position)
	elif not _emulate_mouse_from_touch and event is InputEventScreenTouch and event.pressed:
		accept_event()
		_activate_at(event.position)
	elif event is InputEventMouseMotion:
		var hovered := _card_index_at(event.position)
		if hovered != _hover_index:
			_hover_index = hovered
			queue_redraw()
	elif event is InputEventKey and event.pressed and not event.echo:
		_handle_key(event)

func _handle_key(event: InputEventKey) -> void:
	var key := event.keycode
	var moved := false
	if key == KEY_LEFT or key == KEY_A:
		_focus_step(-1, 0)
		moved = true
	elif key == KEY_RIGHT or key == KEY_D:
		_focus_step(1, 0)
		moved = true
	elif key == KEY_UP or key == KEY_W:
		_focus_step(0, -1)
		moved = true
	elif key == KEY_DOWN or key == KEY_S:
		_focus_step(0, 1)
		moved = true
	elif key == KEY_ENTER or key == KEY_KP_ENTER or key == KEY_SPACE:
		accept_event()
		if _focus_index >= 0 and _focus_index < labels.size():
			card_pressed.emit(_focus_index)
		return
	if moved:
		accept_event()
		_hover_index = -1
		queue_redraw()

func _focus_step(dx: int, dy: int) -> void:
	var count := labels.size()
	if count <= 0:
		return
	var columns := _columns()
	var row := int(_focus_index / columns)
	var col := _focus_index % columns
	if dx != 0:
		var next_col := clampi(col + dx, 0, columns - 1)
		var candidate := row * columns + next_col
		if candidate < count:
			_focus_index = candidate
	elif dy != 0:
		var candidate_row := _focus_index + dy * columns
		if candidate_row >= 0 and candidate_row < count:
			_focus_index = candidate_row

func _activate_at(point: Vector2) -> void:
	var index := _card_index_at(point)
	if index < 0:
		return
	grab_focus()
	_focus_index = index
	_hover_index = index
	queue_redraw()
	card_pressed.emit(index)

func _card_index_at(point: Vector2) -> int:
	var rects := card_rects()
	for index in range(rects.size()):
		var rect: Rect2 = rects[index]
		if rect.has_point(point):
			return index
	return -1

func _on_mouse_exited() -> void:
	if _hover_index != -1:
		_hover_index = -1
		queue_redraw()

func _box(color: Color, border: Color, radius: int, border_width: int) -> StyleBoxFlat:
	var box := StyleBoxFlat.new()
	box.bg_color = color
	box.border_color = border
	box.set_border_width_all(border_width)
	box.set_corner_radius_all(radius)
	return box
