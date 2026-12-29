class_name ArtEmoteWheel
extends Control

signal emote_chosen(anim_name: String)
signal dismissed

const UiScale := preload("res://src/core/ui_scale.gd")

const INK := Color(0.176, 0.129, 0.094)
const PAPER := Color(1.0, 0.973, 0.933)
const GOLD := Color(0.72, 0.52, 0.24)
const CARD_BORDER := Color(0.78, 0.64, 0.45)
const SCRIM := Color(0.06, 0.05, 0.04, 0.78)
const WARM_TEXT := Color(0.96, 0.90, 0.78)
const SKIN := Color(0.86, 0.66, 0.48)
const ACCENT_GREEN := Color(0.18, 0.46, 0.33)
const ACCENT_GOLD := Color(0.86, 0.62, 0.20)
const NUMBER_KEYS := [KEY_1, KEY_2, KEY_3, KEY_4]

var options: Array = []
var title_text := ""
var hint_text := ""
var center_text := ""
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
	_font = get_theme_default_font()
	if _font == null:
		_font = ThemeDB.fallback_font
	resized.connect(queue_redraw)
	focus_entered.connect(queue_redraw)
	focus_exited.connect(queue_redraw)
	mouse_exited.connect(_on_mouse_exited)
	set_process_input(true)
	set_process(false)

func configure(new_options: Array, new_title: String, new_hint: String, new_center: String) -> void:
	options = new_options.duplicate()
	title_text = new_title
	hint_text = new_hint
	center_text = new_center
	_cursor = 0
	_hover_index = -1
	_keyboard_nav = false
	queue_redraw()

func option_count() -> int:
	return options.size()

func show_wheel() -> void:
	visible = true
	set_process(true)
	_cursor = 0
	_hover_index = -1
	_keyboard_nav = false
	queue_redraw()
	if is_inside_tree():
		grab_focus()

func close() -> void:
	visible = false
	set_process(false)
	_hover_index = -1
	queue_redraw()

func _geometry() -> Dictionary:
	var center := Vector2(size.x * 0.5, size.y * 0.53)
	var radius := minf(size.x * 0.26, size.y * 0.28)
	var card := Vector2(clampf(size.x * 0.17, 150.0, 190.0), clampf(size.y * 0.14, 88.0, 108.0))
	var disc_radius := clampf(minf(size.x * 0.045, size.y * 0.085), 30.0, 62.0)
	return {"center": center, "radius": radius, "card": card, "disc": disc_radius}

func _option_rect(index: int) -> Rect2:
	var geo := _geometry()
	var center: Vector2 = geo["center"]
	var radius: float = geo["radius"]
	var card: Vector2 = geo["card"]
	var offset := Vector2.ZERO
	match index:
		0:
			offset = Vector2(0.0, -radius)
		1:
			offset = Vector2(radius, 0.0)
		2:
			offset = Vector2(0.0, radius)
		_:
			offset = Vector2(-radius, 0.0)
	return Rect2(center + offset - card * 0.5, card)

func option_rects() -> Array:
	var rects: Array = []
	for index in range(options.size()):
		rects.append(_option_rect(index))
	return rects

func _hit_test(point: Vector2) -> int:
	for index in range(options.size()):
		if _option_rect(index).grow(4.0).has_point(point):
			return index
	return -1

func _emit_choice(index: int) -> void:
	if index < 0 or index >= options.size():
		return
	var option: Dictionary = options[index]
	var anim_name := String(option.get("anim", ""))
	if anim_name == "":
		return
	emote_chosen.emit(anim_name)

func _set_cursor(index: int) -> void:
	var count := maxi(1, options.size())
	_cursor = posmod(index, count)
	queue_redraw()

func _on_mouse_exited() -> void:
	if _hover_index != -1:
		_hover_index = -1
		queue_redraw()

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		_keyboard_nav = false
		var hovered := _hit_test(event.position)
		if hovered != _hover_index:
			_hover_index = hovered
			queue_redraw()
	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		accept_event()
		var clicked := _hit_test(event.position)
		if clicked >= 0:
			_emit_choice(clicked)
		else:
			dismissed.emit()
	elif event is InputEventKey and event.pressed and not event.echo:
		accept_event()
		_keyboard_nav = true
		if event.keycode == KEY_ESCAPE or event.keycode == KEY_Q:
			dismissed.emit()
			return
		var key_index := NUMBER_KEYS.find(event.keycode)
		if key_index >= 0 and key_index < options.size():
			_emit_choice(key_index)
		elif event.keycode == KEY_UP or event.keycode == KEY_W:
			_set_cursor(0)
		elif event.keycode == KEY_RIGHT or event.keycode == KEY_D:
			_set_cursor(1)
		elif event.keycode == KEY_DOWN or event.keycode == KEY_S:
			_set_cursor(2)
		elif event.keycode == KEY_LEFT or event.keycode == KEY_A:
			_set_cursor(3)
		elif event.keycode == KEY_ENTER or event.keycode == KEY_KP_ENTER or event.keycode == KEY_SPACE:
			_emit_choice(_cursor)
	elif not _emulate_mouse_from_touch and event is InputEventScreenTouch and event.pressed:
		accept_event()
		var tapped := _hit_test(event.position)
		if tapped >= 0:
			_emit_choice(tapped)
		else:
			dismissed.emit()

func _process(delta: float) -> void:
	if not visible or not has_focus():
		return
	var pad := _pad_cursor.poll(delta)
	var move: Vector2 = pad["move"]
	if move.x < 0.0:
		_keyboard_nav = true
		_set_cursor(3)
	elif move.x > 0.0:
		_keyboard_nav = true
		_set_cursor(1)
	elif move.y < 0.0:
		_keyboard_nav = true
		_set_cursor(0)
	elif move.y > 0.0:
		_keyboard_nav = true
		_set_cursor(2)
	if bool(pad["accept"]):
		_emit_choice(_cursor)

func _draw() -> void:
	if size.x <= 1.0 or size.y <= 1.0:
		return
	draw_rect(Rect2(Vector2.ZERO, size), SCRIM)
	var geo := _geometry()
	var center: Vector2 = geo["center"]
	var radius: float = geo["radius"]
	var disc_radius: float = geo["disc"]
	_ellipse(center, radius * 0.98, radius * 0.98, Color(0.30, 0.22, 0.14, 0.32))
	draw_arc(center, radius * 0.76, 0.0, TAU, 64, Color(0.96, 0.88, 0.70, 0.16), 2.0, true)
	draw_arc(center, radius * 0.64, 0.0, TAU, 64, Color(0.96, 0.88, 0.70, 0.08), 1.0, true)
	for index in range(options.size()):
		draw_line(center, _option_rect(index).get_center(), Color(0.96, 0.88, 0.70, 0.10), 2.0, true)
	draw_circle(center, disc_radius, Color(0.13, 0.10, 0.08, 0.94))
	draw_arc(center, disc_radius, 0.0, TAU, 48, Color(0.80, 0.62, 0.35, 0.92), 3.0, true)
	if _font != null:
		var title_size := UiScale.TYPE_TITLE if size.y >= 600.0 else UiScale.TYPE_SUBHEAD
		draw_string(_font, Vector2(0.0, size.y * 0.07 + 16.0), title_text, HORIZONTAL_ALIGNMENT_CENTER, size.x, title_size, WARM_TEXT)
		var center_size := UiScale.TYPE_LABEL
		if _font.get_string_size(center_text, HORIZONTAL_ALIGNMENT_LEFT, -1, center_size).x > disc_radius * 2.0 - 12.0:
			center_size = UiScale.TYPE_CAPTION
		draw_string(_font, Vector2(center.x - disc_radius, center.y + float(center_size) * 0.35), center_text, HORIZONTAL_ALIGNMENT_CENTER, disc_radius * 2.0, center_size, WARM_TEXT)
	for index in range(options.size()):
		_draw_card(index, _option_rect(index))
	if _font != null:
		draw_string(_font, Vector2(20.0, size.y - 22.0), hint_text, HORIZONTAL_ALIGNMENT_CENTER, size.x - 40.0, UiScale.TYPE_CAPTION, Color(0.93, 0.87, 0.75, 0.92))

func _draw_card(index: int, rect: Rect2) -> void:
	var focused := index == _cursor and _keyboard_nav
	var hovered := index == _hover_index
	var fill := PAPER
	var border := CARD_BORDER
	if focused or hovered:
		border = GOLD
		fill = fill.lightened(0.03)
	draw_style_box(_box(fill, border, UiScale.RADIUS_LG, 3 if (focused or hovered) else 2), rect)
	if focused:
		draw_style_box(_box(Color(0, 0, 0, 0), GOLD, UiScale.RADIUS_LG, 3), rect.grow(4.0))
	var icon_radius := minf(rect.size.x * 0.16, 25.0)
	var icon_center := Vector2(rect.get_center().x, rect.position.y + rect.size.y * 0.36)
	draw_circle(icon_center, icon_radius, Color(0.94, 0.87, 0.74))
	var option: Dictionary = options[index]
	_draw_icon(String(option.get("icon", "wave")), icon_center, minf(icon_radius * 0.62, 16.0))
	if _font == null:
		return
	var label := String(option.get("label", ""))
	var label_size := UiScale.TYPE_BODY
	if _font.get_string_size(label, HORIZONTAL_ALIGNMENT_LEFT, -1, label_size).x > rect.size.x - 16.0:
		label_size = UiScale.TYPE_CAPTION
	draw_string(_font, Vector2(rect.position.x, rect.position.y + rect.size.y * 0.80 + float(label_size) * 0.35), label, HORIZONTAL_ALIGNMENT_CENTER, rect.size.x, label_size, INK)

func _draw_icon(kind: String, center: Vector2, u: float) -> void:
	if kind == "wave":
		for index in range(2):
			draw_arc(center + Vector2(0.80 * u, -0.20 * u), (0.42 + 0.30 * float(index)) * u, -0.55 * PI, 0.15 * PI, 12, ACCENT_GOLD, maxf(1.5, 0.10 * u), true)
		draw_style_box(_box(SKIN, INK, UiScale.RADIUS_SM, 1), Rect2(center.x - 0.48 * u, center.y - 0.10 * u, 0.96 * u, 0.92 * u))
		for index in range(4):
			draw_line(center + Vector2(-0.34 * u + float(index) * 0.23 * u, -0.06 * u), center + Vector2(-0.38 * u + float(index) * 0.25 * u, -0.85 * u), SKIN, maxf(2.0, 0.18 * u), true)
		draw_line(center + Vector2(-0.48 * u, 0.28 * u), center + Vector2(-0.95 * u, -0.05 * u), SKIN, maxf(2.0, 0.18 * u), true)
	elif kind == "cheer":
		_star(center, u * 1.05, u * 0.45, ACCENT_GOLD)
		for index in range(4):
			var sx := -0.85 * u if index % 2 == 0 else 0.85 * u
			var sy := -0.80 * u if index < 2 else 0.80 * u
			draw_circle(center + Vector2(sx, sy), maxf(1.5, 0.12 * u), Color(0.84, 0.44, 0.20))
	elif kind == "talk":
		draw_style_box(_box(PAPER, ACCENT_GREEN, UiScale.RADIUS_MD, 2), Rect2(center.x - 0.95 * u, center.y - 0.75 * u, 1.90 * u, 1.20 * u))
		draw_colored_polygon(PackedVector2Array([center + Vector2(-0.20 * u, 0.44 * u), center + Vector2(0.18 * u, 0.44 * u), center + Vector2(-0.30 * u, 0.88 * u)]), ACCENT_GREEN)
		for index in range(3):
			draw_circle(center + Vector2(-0.42 * u + float(index) * 0.42 * u, -0.15 * u), maxf(1.5, 0.11 * u), ACCENT_GREEN)
	elif kind == "jump":
		draw_circle(center + Vector2(0.0, -0.55 * u), 0.27 * u, ACCENT_GREEN)
		draw_line(center + Vector2(0.0, -0.25 * u), center + Vector2(0.0, 0.32 * u), ACCENT_GREEN, maxf(2.0, 0.17 * u), true)
		draw_line(center + Vector2(0.0, -0.14 * u), center + Vector2(-0.52 * u, -0.58 * u), ACCENT_GREEN, maxf(2.0, 0.14 * u), true)
		draw_line(center + Vector2(0.0, -0.14 * u), center + Vector2(0.52 * u, -0.58 * u), ACCENT_GREEN, maxf(2.0, 0.14 * u), true)
		draw_line(center + Vector2(0.0, 0.30 * u), center + Vector2(-0.42 * u, 0.82 * u), ACCENT_GREEN, maxf(2.0, 0.14 * u), true)
		draw_line(center + Vector2(0.0, 0.30 * u), center + Vector2(0.42 * u, 0.82 * u), ACCENT_GREEN, maxf(2.0, 0.14 * u), true)
		draw_line(center + Vector2(-1.00 * u, 0.35 * u), center + Vector2(-0.80 * u, 0.05 * u), Color(0.86, 0.62, 0.20, 0.75), maxf(1.5, 0.08 * u), true)
		draw_line(center + Vector2(1.00 * u, 0.35 * u), center + Vector2(0.80 * u, 0.05 * u), Color(0.86, 0.62, 0.20, 0.75), maxf(1.5, 0.08 * u), true)

func _star(center: Vector2, outer: float, inner: float, color: Color) -> void:
	var points := PackedVector2Array()
	for index in range(10):
		var radius := outer if index % 2 == 0 else inner
		var angle := -0.5 * PI + float(index) * PI / 5.0
		points.append(center + Vector2(cos(angle) * radius, sin(angle) * radius))
	draw_colored_polygon(points, color)

func _ellipse(center: Vector2, rx: float, ry: float, color: Color) -> void:
	var pts := PackedVector2Array()
	for i in range(32):
		var a := TAU * float(i) / 32.0
		pts.append(center + Vector2(cos(a) * rx, sin(a) * ry))
	draw_colored_polygon(pts, color)

func _box(color: Color, border: Color, radius: int, border_width: int) -> StyleBoxFlat:
	var box := StyleBoxFlat.new()
	box.bg_color = color
	box.set_border_width_all(border_width)
	box.border_color = border
	box.set_corner_radius_all(radius)
	return box
