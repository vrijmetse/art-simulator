class_name ArtLaundrySortBoard
extends Control

const UiScale := preload("res://src/core/ui_scale.gd")

signal sorted(answer_index: int)

const BOARD_HEIGHT := 310.0
const INK := Color(0.176, 0.129, 0.094)
const PAPER := Color(1.0, 0.973, 0.933)
const GOLD := Color(0.72, 0.52, 0.24)

var item_id := ""
var item_text := ""
var option_labels: Array = []
var _font: Font
var _dragging := false
var _drag_pos := Vector2.ZERO
var _drag_offset := Vector2.ZERO
var _hover_basket := -1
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
	set_process_input(true)
	set_process(true)

func configure(new_item_id: String, new_item_text: String, labels: Array) -> void:
	item_id = new_item_id
	item_text = new_item_text
	option_labels = labels.duplicate()
	_dragging = false
	_hover_basket = -1
	queue_redraw()

func _item_home_rect() -> Rect2:
	var card_w := clampf(size.x * 0.30, 170.0, 240.0)
	var card_h := clampf(size.y * 0.38, 96.0, 124.0)
	return Rect2((size.x - card_w) * 0.5, 12.0, card_w, card_h)

func _current_item_rect() -> Rect2:
	var home := _item_home_rect()
	if _dragging:
		return Rect2(_drag_pos - _drag_offset, home.size)
	return home

func _basket_rect(index: int) -> Rect2:
	var gap := clampf(size.x * 0.04, 14.0, 28.0)
	var basket_w := (size.x - gap * 3.0) * 0.5
	var basket_h := clampf(size.y * 0.42, 104.0, 132.0)
	return Rect2(gap + float(index) * (basket_w + gap), size.y - basket_h - 12.0, basket_w, basket_h)

func _basket_at(point: Vector2) -> int:
	for index in range(2):
		if _basket_rect(index).grow(8.0).has_point(point):
			return index
	return -1

func _start_pointer(point: Vector2) -> bool:
	if _dragging:
		return true
	grab_focus()
	var basket := _basket_at(point)
	if basket >= 0:
		_emit_sort(basket)
		return true
	var home := _item_home_rect()
	if home.has_point(point):
		_dragging = true
		_drag_offset = point - home.position
		_drag_pos = point
		_hover_basket = -1
		queue_redraw()
		return true
	return false

func _move_pointer(point: Vector2) -> void:
	if not _dragging:
		return
	_drag_pos = point
	_hover_basket = _basket_at(point)
	queue_redraw()

func _release_pointer(point: Vector2) -> void:
	if not _dragging:
		return
	_drag_pos = point
	var dropped_on := _basket_at(point)
	_dragging = false
	_hover_basket = -1
	queue_redraw()
	if dropped_on >= 0:
		_emit_sort(dropped_on)

func _emit_sort(answer_index: int) -> void:
	_dragging = false
	_hover_basket = -1
	queue_redraw()
	sorted.emit(answer_index)

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			accept_event()
			_start_pointer(event.position)
		elif _dragging:
			accept_event()
			_release_pointer(event.position)
	elif event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_LEFT or event.keycode == KEY_A:
			accept_event()
			_emit_sort(0)
		elif event.keycode == KEY_RIGHT or event.keycode == KEY_D:
			accept_event()
			_emit_sort(1)
	elif not _emulate_mouse_from_touch and event is InputEventScreenTouch:
		if event.pressed:
			accept_event()
			_start_pointer(event.position)
		else:
			accept_event()
			_release_pointer(event.position)

func _input(event: InputEvent) -> void:
	if not _dragging:
		return
	if not _emulate_mouse_from_touch and event is InputEventScreenDrag:
		_mark_handled()
		_move_pointer(_local_pointer(event.position))
	elif not _emulate_mouse_from_touch and event is InputEventScreenTouch and not event.pressed:
		_mark_handled()
		_release_pointer(_local_pointer(event.position))
	elif event is InputEventMouseMotion:
		_mark_handled()
		_move_pointer(_local_pointer(event.position))
	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and not event.pressed:
		_mark_handled()
		_release_pointer(_local_pointer(event.position))

func _mark_handled() -> void:
	if is_inside_tree():
		var viewport := get_viewport()
		if viewport != null:
			viewport.set_input_as_handled()

func _process(delta: float) -> void:
	if not has_focus():
		return
	var pad := _pad_cursor.poll(delta)
	var move: Vector2 = pad["move"]
	if move.x < 0.0:
		_emit_sort(0)
	elif move.x > 0.0:
		_emit_sort(1)

func _local_pointer(screen_pos: Vector2) -> Vector2:
	return get_global_transform_with_canvas().affine_inverse() * screen_pos

func _draw() -> void:
	var bounds := Rect2(Vector2.ZERO, size)
	draw_style_box(_box(Color(0.925, 0.925, 0.895, 0.72), Color(0.80, 0.79, 0.72, 0.72), UiScale.RADIUS_LG, 2), bounds)
	_draw_linen_pattern(bounds)
	if has_focus():
		draw_style_box(_box(Color(0, 0, 0, 0), GOLD, UiScale.RADIUS_LG, 3), bounds.grow(-3.0))
	_draw_basket(0, _basket_rect(0))
	_draw_basket(1, _basket_rect(1))
	_draw_item_card(_current_item_rect())

func _draw_linen_pattern(bounds: Rect2) -> void:
	var y := bounds.position.y + 18.0
	while y < bounds.end.y - 6.0:
		draw_line(Vector2(bounds.position.x + 18.0, y), Vector2(bounds.end.x - 18.0, y), Color(0.62, 0.67, 0.64, 0.10), 1.0)
		y += 13.0

func _draw_basket(index: int, rect: Rect2) -> void:
	var hovered := _dragging and _hover_basket == index
	var fill := Color(0.80, 0.65, 0.43) if index == 0 else Color(0.68, 0.55, 0.40)
	var border := Color(0.98, 0.91, 0.73) if hovered else Color(0.42, 0.31, 0.20)
	draw_style_box(_box(fill, border, UiScale.RADIUS_LG, 3), rect)
	# Woven wicker texture, kept inside the basket silhouette.
	var y := rect.position.y + 40.0
	while y < rect.end.y - 30.0:
		draw_line(Vector2(rect.position.x + 22.0, y), Vector2(rect.end.x - 22.0, y), Color(0.32, 0.22, 0.13, 0.22), 1.5)
		y += 12.0
	# Handle
	var handle_rect := Rect2(rect.position.x + rect.size.x * 0.28, rect.position.y - 2.0, rect.size.x * 0.44, 16.0)
	draw_style_box(_box(Color(0, 0, 0, 0), Color(0.42, 0.31, 0.20), UiScale.RADIUS_SM, 2), handle_rect)
	# Label plate
	var plate := Rect2(rect.position.x + 16.0, rect.position.y + 10.0, rect.size.x - 32.0, 34.0)
	draw_style_box(_box(Color(1.0, 0.973, 0.933, 0.96), Color(0.66, 0.50, 0.29), UiScale.RADIUS_SM, 1), plate)
	var label := String(option_labels[index]) if index < option_labels.size() else ""
	_draw_centered(label.to_upper(), plate.get_center().x, plate.position.y + 23.0, UiScale.TYPE_BODY, INK)
	# Fabric swatches
	var swatch_y := rect.position.y + rect.size.y * 0.58
	if index == 0:
		draw_style_box(_box(Color(0.98, 0.97, 0.93), Color(0.65, 0.62, 0.55), UiScale.RADIUS_SM, 2), Rect2(rect.get_center().x - 42.0, swatch_y - 20.0, 36.0, 42.0))
		draw_style_box(_box(Color(0.93, 0.92, 0.88), Color(0.65, 0.62, 0.55), UiScale.RADIUS_SM, 2), Rect2(rect.get_center().x + 6.0, swatch_y - 20.0, 36.0, 42.0))
	else:
		draw_circle(Vector2(rect.get_center().x - 30.0, swatch_y), 14.0, Color(0.78, 0.28, 0.24))
		draw_circle(Vector2(rect.get_center().x, swatch_y), 14.0, Color(0.30, 0.43, 0.66))
		draw_circle(Vector2(rect.get_center().x + 30.0, swatch_y), 14.0, Color(0.87, 0.72, 0.42))
	# Keyboard/touch hint
	_draw_centered("TAP", rect.get_center().x, rect.end.y - 14.0, UiScale.TYPE_CAPTION, Color(0.98, 0.93, 0.82, 0.88))

func _draw_item_card(rect: Rect2) -> void:
	var shadow_alpha := 0.26 if _dragging else 0.13
	draw_style_box(_box(Color(0.10, 0.08, 0.06, shadow_alpha), Color(0, 0, 0, 0), UiScale.RADIUS_LG, 0), Rect2(rect.position + Vector2(0.0, 4.0), rect.size))
	draw_style_box(_box(PAPER, Color(0.72, 0.57, 0.36), UiScale.RADIUS_LG, 2), rect)
	# Drag grip
	for i in range(3):
		draw_circle(Vector2(rect.get_center().x - 7.0 + i * 7.0, rect.position.y + 10.0), 1.7, Color(0.48, 0.38, 0.27, 0.75))
	var cloth_color := _item_color()
	var cx := rect.get_center().x
	var cy := rect.position.y + rect.size.y * 0.45
	var unit := minf(rect.size.x, rect.size.y) * 0.16
	var kind := _item_kind()
	if kind == "pants":
		_draw_pants(cx, cy, unit, cloth_color)
	elif kind == "cloth":
		_draw_cloth(cx, cy, unit, cloth_color)
	else:
		_draw_shirt(cx, cy, unit, cloth_color)
	var label_y := rect.end.y - 14.0
	_draw_centered(item_text, rect.get_center().x, label_y, UiScale.TYPE_BODY, INK)

func _item_color() -> Color:
	var low := item_id.to_lower()
	if "putih" in low or "white" in low:
		return Color(0.96, 0.95, 0.91)
	if "merah" in low or "red" in low:
		return Color(0.79, 0.29, 0.25)
	if "biru" in low or "blue" in low:
		return Color(0.31, 0.43, 0.66)
	if "krem" in low or "cream" in low:
		return Color(0.88, 0.76, 0.56)
	return Color(0.66, 0.70, 0.72)

func _item_kind() -> String:
	var low := item_id.to_lower()
	if "celana" in low or "trouser" in low:
		return "pants"
	if "lap" in low or "handuk" in low or "cloth" in low or "towel" in low:
		return "cloth"
	return "shirt"

func _draw_shirt(cx: float, cy: float, u: float, color: Color) -> void:
	var points := PackedVector2Array([
		Vector2(cx - 2.25 * u, cy - 1.0 * u), Vector2(cx - 1.25 * u, cy - 1.55 * u),
		Vector2(cx - 0.48 * u, cy - 1.35 * u), Vector2(cx + 0.48 * u, cy - 1.35 * u),
		Vector2(cx + 1.25 * u, cy - 1.55 * u), Vector2(cx + 2.25 * u, cy - 1.0 * u),
		Vector2(cx + 1.58 * u, cy - 0.15 * u), Vector2(cx + 1.08 * u, cy - 0.28 * u),
		Vector2(cx + 1.24 * u, cy + 1.55 * u), Vector2(cx - 1.24 * u, cy + 1.55 * u),
		Vector2(cx - 1.08 * u, cy - 0.28 * u), Vector2(cx - 1.58 * u, cy - 0.15 * u),
	])
	draw_colored_polygon(points, color)
	draw_polyline(PackedVector2Array(Array(points) + [points[0]]), color.darkened(0.35), 2.0, true)
	var neck := PackedVector2Array([
		Vector2(cx - 0.55 * u, cy - 1.35 * u), Vector2(cx, cy - 0.95 * u),
		Vector2(cx + 0.55 * u, cy - 1.35 * u),
	])
	draw_colored_polygon(neck, color.darkened(0.10))

func _draw_pants(cx: float, cy: float, u: float, color: Color) -> void:
	var points := PackedVector2Array([
		Vector2(cx - 1.15 * u, cy - 1.45 * u), Vector2(cx + 1.15 * u, cy - 1.45 * u),
		Vector2(cx + 1.20 * u, cy + 1.55 * u), Vector2(cx + 0.18 * u, cy + 1.55 * u),
		Vector2(cx, cy - 0.15 * u), Vector2(cx - 0.18 * u, cy + 1.55 * u),
		Vector2(cx - 1.20 * u, cy + 1.55 * u),
	])
	draw_colored_polygon(points, color)
	draw_polyline(PackedVector2Array(Array(points) + [points[0]]), color.darkened(0.35), 2.0, true)
	draw_line(Vector2(cx - 1.12 * u, cy - 0.95 * u), Vector2(cx + 1.12 * u, cy - 0.95 * u), color.darkened(0.18), 2.0)

func _draw_cloth(cx: float, cy: float, u: float, color: Color) -> void:
	var rect := Rect2(cx - 1.55 * u, cy - 1.25 * u, 3.1 * u, 2.5 * u)
	draw_style_box(_box(color, color.darkened(0.32), UiScale.RADIUS_SM, 2), rect)
	draw_line(Vector2(rect.position.x + 8.0, rect.position.y + rect.size.y * 0.35), Vector2(rect.end.x - 8.0, rect.position.y + rect.size.y * 0.35), color.darkened(0.14), 2.0)
	draw_line(Vector2(rect.position.x + 8.0, rect.position.y + rect.size.y * 0.65), Vector2(rect.end.x - 8.0, rect.position.y + rect.size.y * 0.65), color.darkened(0.14), 2.0)

func _draw_centered(text: String, center_x: float, baseline_y: float, font_size: int, color: Color) -> void:
	if _font == null:
		_font = get_theme_default_font()
	if _font == null:
		return
	var width := 300.0
	draw_string(_font, Vector2(center_x - width * 0.5, baseline_y), text, HORIZONTAL_ALIGNMENT_CENTER, width, font_size, color)

func _box(color: Color, border: Color, radius: int, border_width: int) -> StyleBoxFlat:
	var box := StyleBoxFlat.new()
	box.bg_color = color
	box.set_border_width_all(border_width)
	box.border_color = border
	box.set_corner_radius_all(radius)
	return box
