class_name ArtFridgeSortBoard
extends Control

const UiScale := preload("res://src/core/ui_scale.gd")

signal sorted(answer_index: int)

const BOARD_HEIGHT := 310.0
const INK := Color(0.176, 0.129, 0.094)
const PAPER := Color(1.0, 0.973, 0.933)
const FOCUS_GOLD := Color(0.72, 0.52, 0.24)
const SHELF := Color(0.36, 0.52, 0.55)
const BIN_DARK := Color(0.22, 0.32, 0.24)

var item_id := ""
var item_text := ""
var option_labels: Array = []
var _font: Font
var _dragging := false
var _drag_pos := Vector2.ZERO
var _drag_offset := Vector2.ZERO
var _hover_zone := -1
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
	_hover_zone = -1
	queue_redraw()

func _item_home_rect() -> Rect2:
	var card_w := clampf(size.x * 0.30, 170.0, 236.0)
	var card_h := clampf(size.y * 0.38, 100.0, 122.0)
	return Rect2((size.x - card_w) * 0.5, 10.0, card_w, card_h)

func _current_item_rect() -> Rect2:
	var home := _item_home_rect()
	if _dragging:
		return Rect2(_drag_pos - _drag_offset, home.size)
	return home

func _zone_rect(index: int) -> Rect2:
	var gap := clampf(size.x * 0.035, 14.0, 28.0)
	var zone_w := (size.x - gap * 3.0) * 0.5
	var zone_h := clampf(size.y * 0.42, 108.0, 138.0)
	return Rect2(gap + float(index) * (zone_w + gap), size.y - zone_h - 12.0, zone_w, zone_h)

func _zone_at(point: Vector2) -> int:
	for index in range(2):
		if _zone_rect(index).grow(8.0).has_point(point):
			return index
	return -1

func _start_pointer(point: Vector2) -> bool:
	if _dragging:
		return true
	grab_focus()
	var zone := _zone_at(point)
	if zone >= 0:
		_emit_sort(zone)
		return true
	var home := _item_home_rect()
	if home.has_point(point):
		_dragging = true
		_drag_offset = point - home.position
		_drag_pos = point
		_hover_zone = -1
		queue_redraw()
		return true
	return false

func _move_pointer(point: Vector2) -> void:
	if not _dragging:
		return
	_drag_pos = point
	_hover_zone = _zone_at(point)
	queue_redraw()

func _release_pointer(point: Vector2) -> void:
	if not _dragging:
		return
	_drag_pos = point
	var dropped_on := _zone_at(point)
	_dragging = false
	_hover_zone = -1
	queue_redraw()
	if dropped_on >= 0:
		_emit_sort(dropped_on)

func _emit_sort(answer_index: int) -> void:
	_dragging = false
	_hover_zone = -1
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
	draw_style_box(_box(Color(0.885, 0.925, 0.915, 0.82), Color(0.70, 0.78, 0.75, 0.85), UiScale.RADIUS_LG, 2), bounds)
	_draw_fridge_rails(bounds)
	if has_focus():
		draw_style_box(_box(Color(0, 0, 0, 0), FOCUS_GOLD, UiScale.RADIUS_LG, 3), bounds.grow(-3.0))
	_draw_zone(0, _zone_rect(0))
	_draw_zone(1, _zone_rect(1))
	_draw_item_card(_current_item_rect())

func _draw_fridge_rails(bounds: Rect2) -> void:
	# Quiet interior panel seams and a cold light wash, kept inside the board.
	var wash := Rect2(bounds.position.x + 12.0, bounds.position.y + 10.0, bounds.size.x - 24.0, bounds.size.y * 0.36)
	draw_style_box(_box(Color(0.72, 0.88, 0.90, 0.12), Color(0, 0, 0, 0), UiScale.RADIUS_LG, 0), wash)
	var x := bounds.position.x + 36.0
	while x < bounds.end.x - 24.0:
		draw_line(Vector2(x, bounds.position.y + 12.0), Vector2(x, bounds.position.y + bounds.size.y * 0.40), Color(0.42, 0.58, 0.60, 0.06), 1.0)
		x += 34.0

func _draw_zone(index: int, rect: Rect2) -> void:
	var hovered := _dragging and _hover_zone == index
	var cold := index == 0
	var fill := Color(0.90, 0.96, 0.95) if cold else Color(0.78, 0.68, 0.55)
	if hovered:
		fill = fill.lightened(0.08)
	var border := Color(0.98, 0.91, 0.73) if hovered else (SHELF if cold else Color(0.42, 0.31, 0.20))
	draw_style_box(_box(fill, border, UiScale.RADIUS_LG, 4 if hovered else 2), rect)
	if cold:
		# Frosted glass sheen across the top of the compartment.
		draw_style_box(_box(Color(0.78, 0.94, 0.96, 0.25), Color(0, 0, 0, 0), UiScale.RADIUS_LG, 0), Rect2(rect.position.x + 3.0, rect.position.y + 3.0, rect.size.x - 6.0, rect.size.y * 0.40))
	else:
		# Warm compost-bin base shadow.
		draw_style_box(_box(Color(0.40, 0.30, 0.20, 0.10), Color(0, 0, 0, 0), UiScale.RADIUS_LG, 0), Rect2(rect.position.x + 3.0, rect.position.y + rect.size.y * 0.72, rect.size.x - 6.0, rect.size.y * 0.24))
	var plate := Rect2(rect.position.x + 14.0, rect.position.y + 10.0, rect.size.x - 28.0, 34.0)
	draw_style_box(_box(Color(1.0, 0.973, 0.933, 0.96), Color(0.66, 0.50, 0.29), UiScale.RADIUS_SM, 1), plate)
	var label := String(option_labels[index]) if index < option_labels.size() else ""
	_draw_centered(label.to_upper(), plate.get_center().x, plate.position.y + 23.0, UiScale.TYPE_BODY, INK)
	if cold:
		_draw_fridge_shelf(rect)
		_draw_centered("TAP", rect.get_center().x, rect.end.y - 12.0, UiScale.TYPE_CAPTION, Color(0.32, 0.47, 0.49, 0.92))
	else:
		_draw_bin(rect)
		_draw_centered("TAP", rect.get_center().x, rect.end.y - 12.0, UiScale.TYPE_CAPTION, Color(0.98, 0.93, 0.82, 0.92))

func _draw_fridge_shelf(rect: Rect2) -> void:
	var cx := rect.get_center().x
	var shelf_y := rect.position.y + rect.size.y * 0.64
	draw_line(Vector2(rect.position.x + 22.0, shelf_y), Vector2(rect.end.x - 22.0, shelf_y), Color(0.60, 0.80, 0.83, 0.90), 3.0)
	draw_line(Vector2(rect.position.x + 22.0, shelf_y + 6.0), Vector2(rect.end.x - 22.0, shelf_y + 6.0), Color(0.60, 0.80, 0.83, 0.35), 2.0)
	# Two cool jars rest on the shelf, leaving the snowflake marker clear in the middle.
	for jar_offset in [-58.0, 58.0]:
		var jar_x := cx + float(jar_offset)
		var jar_h := 24.0 if jar_offset < 0.0 else 32.0
		var jar := Rect2(jar_x - 12.0, shelf_y - jar_h, 24.0, jar_h)
		draw_style_box(_box(Color(0.72, 0.87, 0.88, 0.55), Color(0.44, 0.63, 0.66, 0.55), UiScale.RADIUS_SM, 1), jar)
		draw_style_box(_box(Color(0.48, 0.66, 0.68, 0.65), Color(0, 0, 0, 0), UiScale.RADIUS_SM, 0), Rect2(jar.position.x, jar.position.y - 4.0, jar.size.x, 6.0))
	_draw_snowflake(Vector2(cx, rect.position.y + rect.size.y * 0.46), minf(rect.size.y * 0.070, 11.0))

func _draw_snowflake(center: Vector2, radius: float) -> void:
	var color := Color(0.42, 0.64, 0.67, 0.92)
	for i in range(3):
		var ang := PI * float(i) / 3.0
		var dir := Vector2(cos(ang), sin(ang)) * radius
		draw_line(center - dir, center + dir, color, 2.0)
		for side in [-1.0, 1.0]:
			var side_f := float(side)
			var tip: Vector2 = center + dir * side_f
			var branch: Vector2 = -(dir * side_f).normalized().rotated(0.72) * (radius * 0.40)
			draw_line(tip, tip + branch, color, 1.7)
			draw_line(tip, tip + branch.rotated(-1.44), color, 1.7)

func _draw_bin(rect: Rect2) -> void:
	var cx := rect.get_center().x
	var cy := rect.position.y + rect.size.y * 0.58
	var u := minf(rect.size.x, rect.size.y) * 0.11
	# Handle behind the lid.
	draw_style_box(_box(Color(0, 0, 0, 0), BIN_DARK, UiScale.RADIUS_SM, 2), Rect2(cx - 0.55 * u, cy - 1.85 * u, 1.10 * u, 12.0))
	var body := PackedVector2Array([
		Vector2(cx - 1.35 * u, cy - 0.9 * u), Vector2(cx + 1.35 * u, cy - 0.9 * u),
		Vector2(cx + 1.05 * u, cy + 1.5 * u), Vector2(cx - 1.05 * u, cy + 1.5 * u),
	])
	draw_colored_polygon(body, Color(0.38, 0.51, 0.39))
	draw_polyline(PackedVector2Array(Array(body) + [body[0]]), BIN_DARK, 2.0, true)
	for i in range(3):
		var bx := cx - 0.55 * u + i * 0.55 * u
		draw_line(Vector2(bx, cy - 0.5 * u), Vector2(bx, cy + 1.2 * u), Color(0.22, 0.32, 0.24, 0.42), 2.0)
	draw_style_box(_box(Color(0.44, 0.58, 0.44), BIN_DARK, UiScale.RADIUS_SM, 2), Rect2(cx - 1.58 * u, cy - 1.28 * u, 3.16 * u, 9.0))
	# A couple of scraps that did not make it into the bin.
	draw_circle(Vector2(cx - 1.72 * u, cy + 1.36 * u), 0.17 * u, Color(0.52, 0.39, 0.24, 0.78))
	draw_circle(Vector2(cx + 1.68 * u, cy + 1.15 * u), 0.13 * u, Color(0.62, 0.50, 0.30, 0.72))

func _draw_item_card(rect: Rect2) -> void:
	var shadow_alpha := 0.26 if _dragging else 0.13
	draw_style_box(_box(Color(0.10, 0.08, 0.06, shadow_alpha), Color(0, 0, 0, 0), UiScale.RADIUS_LG, 0), Rect2(rect.position + Vector2(0.0, 4.0), rect.size))
	draw_style_box(_box(PAPER, Color(0.72, 0.57, 0.36), UiScale.RADIUS_LG, 2), rect)
	for i in range(3):
		draw_circle(Vector2(rect.get_center().x - 7.0 + i * 7.0, rect.position.y + 10.0), 1.7, Color(0.48, 0.38, 0.27, 0.75))
	var cx := rect.get_center().x
	var cy := rect.position.y + rect.size.y * 0.40
	var u := minf(rect.size.x, rect.size.y) * 0.20
	_draw_food(cx, cy, u)
	var font_size := UiScale.TYPE_BODY
	if _font != null and _font.get_string_size(item_text, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x > rect.size.x - 12.0:
		font_size = UiScale.TYPE_CAPTION
	_draw_centered(item_text, cx, rect.end.y - 12.0, font_size, INK)

func _food_kind() -> String:
	var low := item_id.to_lower()
	if "ayam" in low or "chicken" in low:
		return "chicken"
	if "sayur" in low or "greens" in low or "vegetable" in low:
		return "greens"
	if "nasi" in low or "rice" in low:
		return "rice"
	if "telur" in low or "egg" in low:
		return "egg"
	if "wortel" in low or "carrot" in low:
		return "carrot"
	return "jar"

func _draw_food(cx: float, cy: float, u: float) -> void:
	match _food_kind():
		"chicken":
			_draw_chicken(cx, cy, u)
		"greens":
			_draw_greens(cx, cy, u)
		"rice":
			_draw_rice(cx, cy, u)
		"egg":
			_draw_egg(cx, cy, u)
		"carrot":
			_draw_carrot(cx, cy, u)
		_:
			_draw_jar(cx, cy, u)

func _draw_chicken(cx: float, cy: float, u: float) -> void:
	# Chilled tray under a raw drumstick with a cold sheen.
	_ellipse(Vector2(cx, cy + 0.95 * u), 1.95 * u, 0.5 * u, Color(0.24, 0.42, 0.47, 0.16))
	draw_style_box(_box(Color(0.85, 0.93, 0.94), Color(0.55, 0.72, 0.75), UiScale.RADIUS_MD, 2), Rect2(cx - 2.0 * u, cy - 0.10 * u, 4.0 * u, 1.20 * u))
	draw_line(Vector2(cx - 1.4 * u, cy + 0.15 * u), Vector2(cx + 1.4 * u, cy + 0.15 * u), Color(0.70, 0.84, 0.86, 0.6), 2.0)
	_ellipse(Vector2(cx - 0.45 * u, cy + 0.05 * u), 1.15 * u, 0.85 * u, Color(0.96, 0.70, 0.68))
	_ellipse(Vector2(cx - 0.35 * u, cy - 0.08 * u), 0.85 * u, 0.60 * u, Color(0.99, 0.82, 0.80))
	draw_arc(Vector2(cx - 0.45 * u, cy + 0.05 * u), 0.86 * u, 0.15, 2.5, 20, Color(0.82, 0.50, 0.48), 2.0, true)
	draw_arc(Vector2(cx - 0.55 * u, cy - 0.10 * u), 0.35 * u, 0.4, 2.2, 12, Color(1.0, 0.92, 0.90), 2.0, true)
	draw_line(Vector2(cx + 0.45 * u, cy - 0.18 * u), Vector2(cx + 1.5 * u, cy - 0.58 * u), Color(1.0, 0.97, 0.90), 0.34 * u)
	draw_circle(Vector2(cx + 1.55 * u, cy - 0.60 * u), 0.22 * u, Color(1.0, 0.97, 0.90))
	draw_circle(Vector2(cx - 1.32 * u, cy - 0.88 * u), 0.09 * u, Color(0.85, 0.97, 1.0, 0.95))
	draw_circle(Vector2(cx + 1.02 * u, cy + 0.55 * u), 0.07 * u, Color(0.88, 0.98, 1.0, 0.90))

func _draw_greens(cx: float, cy: float, u: float) -> void:
	# A limp bundle of broad leaves droops outward, with beads of slime on the tips.
	var base := Vector2(cx, cy + 1.28 * u)
	var angles := [-164.0, -132.0, -100.0, -66.0, -34.0, -14.0]
	var colors := [Color(0.56, 0.63, 0.32), Color(0.48, 0.57, 0.30), Color(0.62, 0.68, 0.36), Color(0.50, 0.59, 0.31), Color(0.58, 0.65, 0.34), Color(0.45, 0.54, 0.28)]
	for i in range(angles.size()):
		var ang := deg_to_rad(float(angles[i]))
		var dir := Vector2(cos(ang), sin(ang))
		var stem_len := (0.95 + float(i % 2) * 0.12) * u
		var leaf_center := base + dir * (stem_len + 0.45 * u)
		draw_line(base, leaf_center, Color(0.45, 0.53, 0.28), 0.13 * u)
		_ellipse_rot(leaf_center, 0.88 * u, 0.43 * u, ang, colors[i])
		var tip := base + dir * (stem_len + 1.28 * u)
		draw_line(base, tip, colors[i].darkened(0.22), 1.6)
	_ellipse(Vector2(cx, base.y), 0.45 * u, 0.20 * u, Color(0.86, 0.80, 0.62))
	draw_arc(Vector2(cx, base.y), 0.45 * u, 0.0, PI, 14, Color(0.62, 0.54, 0.38), 2.0, true)
	var slime1 := base + Vector2(cos(deg_to_rad(-164.0)), sin(deg_to_rad(-164.0))) * 1.82 * u
	var slime2 := base + Vector2(cos(deg_to_rad(-66.0)), sin(deg_to_rad(-66.0))) * 1.82 * u
	draw_circle(slime1, 0.16 * u, Color(0.55, 0.72, 0.52, 0.85))
	draw_circle(slime2, 0.13 * u, Color(0.55, 0.72, 0.52, 0.80))
	draw_circle(slime1 + Vector2(-0.05 * u, -0.06 * u), 0.05 * u, Color(0.88, 0.97, 0.86, 0.9))

func _draw_rice(cx: float, cy: float, u: float) -> void:
	# A bowl of old rice with grey-green mould creeping over the mound.
	_ellipse(Vector2(cx, cy + 1.02 * u), 1.85 * u, 0.30 * u, Color(0.10, 0.08, 0.06, 0.12))
	draw_style_box(_box(Color(0.82, 0.89, 0.93), Color(0.46, 0.60, 0.68), UiScale.RADIUS_MD, 2), Rect2(cx - 1.55 * u, cy - 0.05 * u, 3.1 * u, 1.40 * u))
	draw_line(Vector2(cx - 1.45 * u, cy + 0.16 * u), Vector2(cx + 1.45 * u, cy + 0.16 * u), Color(0.60, 0.74, 0.81, 0.8), 2.0)
	_ellipse(Vector2(cx, cy - 0.08 * u), 1.35 * u, 0.82 * u, Color(0.97, 0.94, 0.86))
	_ellipse(Vector2(cx - 0.34 * u, cy - 0.34 * u), 0.74 * u, 0.45 * u, Color(0.99, 0.97, 0.91))
	for i in range(7):
		var gx := cx - 0.9 * u + float(i) * 0.3 * u
		var gy := cy - 0.42 * u + float(i % 3) * 0.24 * u
		draw_line(Vector2(gx, gy), Vector2(gx + 0.14 * u, gy - 0.10 * u), Color(0.85, 0.80, 0.68, 0.85), 2.0)
	draw_circle(Vector2(cx + 0.72 * u, cy - 0.12 * u), 0.20 * u, Color(0.50, 0.62, 0.45, 0.88))
	draw_circle(Vector2(cx + 0.96 * u, cy + 0.10 * u), 0.13 * u, Color(0.44, 0.56, 0.40, 0.82))
	draw_circle(Vector2(cx - 0.84 * u, cy - 0.20 * u), 0.11 * u, Color(0.50, 0.62, 0.45, 0.75))
	# Cold steam wisps above the bowl.
	for i in range(2):
		var sx := cx - 0.5 * u + float(i) * 1.0 * u
		draw_arc(Vector2(sx, cy - 1.12 * u), 0.16 * u, -PI * 0.6, PI * 0.4, 10, Color(0.76, 0.86, 0.88, 0.55), 2.0, true)

func _draw_egg(cx: float, cy: float, u: float) -> void:
	# Cracked egg: white puddle, golden yolk and two jagged shell halves.
	_ellipse(Vector2(cx, cy + 0.72 * u), 1.82 * u, 0.62 * u, Color(1.0, 0.985, 0.95))
	draw_arc(Vector2(cx, cy + 0.72 * u), 1.70 * u, 0.1, PI - 0.1, 24, Color(0.86, 0.82, 0.72, 0.8), 2.0, true)
	draw_circle(Vector2(cx + 0.18 * u, cy + 0.42 * u), 0.60 * u, Color(0.98, 0.76, 0.22))
	draw_circle(Vector2(cx + 0.40 * u, cy + 0.24 * u), 0.16 * u, Color(1.0, 0.93, 0.65, 0.85))
	var left := PackedVector2Array([
		Vector2(cx - 1.50 * u, cy - 0.18 * u), Vector2(cx - 1.32 * u, cy - 0.82 * u),
		Vector2(cx - 0.88 * u, cy - 1.16 * u), Vector2(cx - 0.56 * u, cy - 0.82 * u),
		Vector2(cx - 0.72 * u, cy - 0.56 * u), Vector2(cx - 0.46 * u, cy - 0.38 * u),
		Vector2(cx - 0.62 * u, cy - 0.02 * u), Vector2(cx - 1.02 * u, cy + 0.28 * u),
	])
	draw_colored_polygon(left, Color(0.98, 0.93, 0.84))
	draw_polyline(PackedVector2Array(Array(left) + [left[0]]), Color(0.72, 0.62, 0.48), 2.0, true)
	var right := PackedVector2Array([
		Vector2(cx + 1.10 * u, cy - 0.38 * u), Vector2(cx + 1.46 * u, cy - 0.74 * u),
		Vector2(cx + 1.66 * u, cy - 0.34 * u), Vector2(cx + 1.30 * u, cy - 0.20 * u),
		Vector2(cx + 1.48 * u, cy + 0.02 * u), Vector2(cx + 1.12 * u, cy + 0.10 * u),
		Vector2(cx + 1.24 * u, cy + 0.32 * u), Vector2(cx + 0.94 * u, cy + 0.22 * u),
	])
	draw_colored_polygon(right, Color(0.95, 0.89, 0.78))
	draw_polyline(PackedVector2Array(Array(right) + [right[0]]), Color(0.72, 0.62, 0.48), 2.0, true)
	for i in range(3):
		draw_circle(Vector2(cx - 0.95 * u + float(i) * 0.26 * u, cy + 0.92 * u), 0.05 * u, Color(0.86, 0.82, 0.72, 0.8))

func _draw_carrot(cx: float, cy: float, u: float) -> void:
	# A firm carrot lying diagonally with its leafy tops fanned out.
	for i in range(3):
		var leaf_angle := deg_to_rad(-118.0 + float(i) * 27.0)
		_leaf(Vector2(cx - 0.62 * u, cy - 0.88 * u), leaf_angle, 0.90 * u, 0.34 * u, Color(0.40, 0.66, 0.32))
	var body := PackedVector2Array([
		Vector2(cx - 0.62 * u, cy - 0.94 * u), Vector2(cx + 0.78 * u, cy - 0.34 * u),
		Vector2(cx + 1.80 * u, cy + 1.02 * u), Vector2(cx + 0.50 * u, cy + 1.18 * u),
		Vector2(cx - 0.60 * u, cy - 0.02 * u),
	])
	draw_colored_polygon(body, Color(0.95, 0.58, 0.24))
	draw_polyline(PackedVector2Array(Array(body) + [body[0]]), Color(0.72, 0.38, 0.14), 2.0, true)
	for i in range(4):
		var t := 0.20 + float(i) * 0.17
		var from := Vector2(cx - 0.62 * u, cy - 0.94 * u).lerp(Vector2(cx + 1.80 * u, cy + 1.02 * u), t)
		var across := Vector2(0.70 * u, 0.30 * u) * (1.0 - t * 0.55)
		draw_line(from - across * 0.5, from + across * 0.5, Color(0.77, 0.43, 0.16, 0.75), 2.0)
	draw_line(Vector2(cx - 0.30 * u, cy - 0.70 * u), Vector2(cx - 0.06 * u, cy - 0.42 * u), Color(1.0, 0.80, 0.55, 0.8), 2.0)

func _draw_jar(cx: float, cy: float, u: float) -> void:
	_ellipse(Vector2(cx, cy + 0.95 * u), 1.2 * u, 0.28 * u, Color(0.10, 0.08, 0.06, 0.12))
	draw_style_box(_box(Color(0.86, 0.90, 0.88, 0.95), Color(0.44, 0.57, 0.54), UiScale.RADIUS_MD, 2), Rect2(cx - 0.9 * u, cy - 0.75 * u, 1.8 * u, 1.95 * u))
	draw_style_box(_box(Color(0.42, 0.55, 0.51), Color(0.30, 0.40, 0.37), UiScale.RADIUS_SM, 2), Rect2(cx - 1.0 * u, cy - 1.05 * u, 2.0 * u, 0.38 * u))
	draw_style_box(_box(Color(0.98, 0.94, 0.84), Color(0.66, 0.56, 0.40), UiScale.RADIUS_SM, 1), Rect2(cx - 0.68 * u, cy - 0.34 * u, 1.36 * u, 0.88 * u))
	draw_line(Vector2(cx - 0.44 * u, cy - 0.04 * u), Vector2(cx + 0.44 * u, cy - 0.04 * u), Color(0.48, 0.39, 0.27, 0.8), 2.0)
	draw_line(Vector2(cx - 0.44 * u, cy + 0.20 * u), Vector2(cx + 0.28 * u, cy + 0.20 * u), Color(0.48, 0.39, 0.27, 0.6), 2.0)

func _leaf(base: Vector2, angle: float, length: float, width: float, color: Color) -> void:
	var dir := Vector2(cos(angle), sin(angle))
	var tip := base + dir * length
	var normal := Vector2(-dir.y, dir.x) * width * 0.5
	var mid := base + dir * length * 0.46
	var pts := PackedVector2Array([base, mid + normal, tip, mid - normal])
	draw_colored_polygon(pts, color)
	draw_line(base, tip, color.darkened(0.28), 1.5)

func _ellipse(center: Vector2, rx: float, ry: float, color: Color) -> void:
	var pts := PackedVector2Array()
	for i in range(28):
		var a := TAU * float(i) / 28.0
		pts.append(center + Vector2(cos(a) * rx, sin(a) * ry))
	draw_colored_polygon(pts, color)

func _ellipse_rot(center: Vector2, rx: float, ry: float, angle: float, color: Color) -> void:
	var pts := PackedVector2Array()
	for i in range(24):
		var a := TAU * float(i) / 24.0
		pts.append(center + Vector2(cos(a) * rx, sin(a) * ry).rotated(angle))
	draw_colored_polygon(pts, color)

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
