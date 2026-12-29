class_name ArtBalaiWargaStage
extends RefCounted

const BalaiWarga := preload("res://src/core/balai_warga.gd")
const COL_WOOD := Color("#6A4326")
const COL_WOOD_LIGHT := Color("#B47B45")
const COL_CREAM := Color("#F4E4C3")
const COL_DARK := Color("#2B2018")
const COL_GREEN := Color("#2F6B4F")
const COL_GOLD := Color("#D9A441")
const COL_PAPER := Color("#F1E3BE")
const COL_PAPER_BLUE := Color("#D8E5EC")
const COL_PAPER_YELLOW := Color("#F2D785")
const COL_PLANT := Color("#4C8B4A")
const COL_PLANT_DARK := Color("#2D6438")
const COL_TERRA := Color("#B5643A")
const COL_MAROON := Color("#7A2E2E")

static func build(parent: Node3D, fund_rp: int = 0, season: String = "biasa") -> Node3D:
	var root := Node3D.new()
	root.name = "BalaiWargaProps"
	parent.add_child(root)
	var tier := BalaiWarga.level_for_fund(fund_rp)
	var clean_season := season.strip_edges().to_lower()
	_build_banner(root)
	_build_noticeboard(root)
	_build_fund_box(root)
	if tier >= 1:
		_build_plants(root)
	if tier >= 2:
		_build_reading_corner(root)
	if tier >= 3:
		_build_renovation(root)
	if clean_season == "ramadhan":
		_build_ramadhan_dressing(root)
	elif clean_season == "lebaran":
		_build_lebaran_dressing(root)
	return root

static func _solid(color: Color, roughness: float = 0.82) -> StandardMaterial3D:
	var mat := StandardMaterial3D.new()
	mat.albedo_color = color
	mat.roughness = roughness
	return mat

static func _box(parent: Node, size: Vector3, pos: Vector3, color: Color, roughness: float = 0.82) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = size
	mi.mesh = mesh
	mi.position = pos
	mi.material_override = _solid(color, roughness)
	parent.add_child(mi)
	return mi

static func _box_rot(parent: Node, size: Vector3, pos: Vector3, color: Color, degrees: Vector3, roughness: float = 0.82) -> MeshInstance3D:
	var mi := _box(parent, size, pos, color, roughness)
	mi.rotation_degrees = degrees
	return mi

static func _cyl(parent: Node, radius: float, height: float, pos: Vector3, color: Color, roughness: float = 0.78) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var mesh := CylinderMesh.new()
	mesh.top_radius = radius
	mesh.bottom_radius = radius
	mesh.height = height
	mesh.radial_segments = 18
	mi.mesh = mesh
	mi.position = pos
	mi.material_override = _solid(color, roughness)
	parent.add_child(mi)
	return mi

static func _ball(parent: Node, radius: float, pos: Vector3, color: Color, flattened: float = 1.0) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var mesh := SphereMesh.new()
	mesh.radius = radius
	mesh.height = radius * 2.0
	mesh.radial_segments = 14
	mesh.rings = 8
	mi.mesh = mesh
	mi.position = pos
	mi.scale = Vector3(1.0, flattened, 1.0)
	mi.material_override = _solid(color, 0.72)
	parent.add_child(mi)
	return mi

static func _label(parent: Node, text: String, pos: Vector3, font_size: int, pixel_size: float, color: Color) -> Label3D:
	var lbl := Label3D.new()
	lbl.text = text
	lbl.position = pos
	lbl.font_size = font_size
	lbl.pixel_size = pixel_size
	lbl.modulate = color
	lbl.outline_modulate = COL_DARK
	lbl.outline_size = 8
	lbl.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	lbl.double_sided = true
	lbl.no_depth_test = true
	parent.add_child(lbl)
	return lbl

static func _build_banner(root: Node3D) -> void:
	_box(root, Vector3(2.15, 0.46, 0.06), Vector3(-0.5, 2.32, -1.97), COL_GREEN, 0.85)
	_box(root, Vector3(2.25, 0.06, 0.08), Vector3(-0.5, 2.58, -1.96), COL_GOLD, 0.55)
	_box(root, Vector3(2.25, 0.06, 0.08), Vector3(-0.5, 2.06, -1.96), COL_GOLD, 0.55)
	_label(root, "BALAI WARGA RT 04", Vector3(-0.5, 2.32, -1.89), 50, 0.0042, COL_CREAM)

static func _build_noticeboard(root: Node3D) -> void:
	var bx: float = BalaiWarga.BOARD_VISUAL_POS.x
	var bz: float = BalaiWarga.BOARD_VISUAL_POS.z
	_box(root, Vector3(0.07, 1.05, 0.07), Vector3(bx - 0.38, 0.53, bz - 0.02), COL_WOOD)
	_box(root, Vector3(0.07, 1.05, 0.07), Vector3(bx + 0.38, 0.53, bz - 0.02), COL_WOOD)
	_box(root, Vector3(0.98, 1.04, 0.05), Vector3(bx, 1.34, bz - 0.01), COL_WOOD_LIGHT, 0.85)
	_box(root, Vector3(0.86, 0.92, 0.03), Vector3(bx, 1.34, bz + 0.025), COL_CREAM, 0.92)
	var paper_specs := [
		[-0.22, 1.58, COL_PAPER, 0.27],
		[0.19, 1.55, COL_PAPER_BLUE, 0.23],
		[-0.18, 1.18, COL_PAPER_YELLOW, 0.26],
		[0.20, 1.12, COL_PAPER, 0.24],
	]
	for raw_paper in paper_specs:
		var pp: Array = raw_paper
		var px: float = bx + float(pp[0])
		var py: float = float(pp[1])
		_box(root, Vector3(float(pp[3]), 0.24, 0.012), Vector3(px, py, bz + 0.05), pp[2], 0.92)
		for li in range(3):
			_box(root, Vector3(float(pp[3]) - 0.06, 0.012, 0.008), Vector3(px, py + 0.06 - float(li) * 0.055, bz + 0.058), COL_DARK, 0.85)
	_box(root, Vector3(0.86, 0.24, 0.04), Vector3(bx, 1.94, bz), COL_GREEN, 0.82)
	_label(root, "PAPAN WARGA", Vector3(bx, 1.94, bz + 0.06), 26, 0.0029, COL_CREAM)

static func _build_fund_box(root: Node3D) -> void:
	var fx: float = BalaiWarga.FUND_VISUAL_POS.x
	var fz: float = BalaiWarga.FUND_VISUAL_POS.z
	_box(root, Vector3(0.52, 0.78, 0.44), Vector3(fx, 0.39, fz), COL_WOOD, 0.86)
	_box(root, Vector3(0.60, 0.06, 0.52), Vector3(fx, 0.81, fz), COL_WOOD_LIGHT, 0.72)
	_box(root, Vector3(0.42, 0.34, 0.32), Vector3(fx, 1.01, fz), COL_GREEN, 0.85)
	_box(root, Vector3(0.47, 0.055, 0.37), Vector3(fx, 1.2, fz), COL_GOLD, 0.5)
	_box(root, Vector3(0.2, 0.016, 0.045), Vector3(fx, 1.235, fz), COL_DARK, 0.8)
	_cyl(root, 0.065, 0.018, Vector3(fx, 1.25, fz + 0.1), COL_GOLD, 0.35)
	_box(root, Vector3(0.76, 0.22, 0.04), Vector3(fx, 1.38, fz - 0.04), COL_WOOD, 0.86)
	_label(root, "KAS WARGA", Vector3(fx, 1.38, fz + 0.04), 25, 0.0028, COL_CREAM)

static func _build_plants(root: Node3D) -> void:
	var pots := [
		[Vector3(-0.15, 0.0, -1.55), 0.22, 0.34],
		[Vector3(1.8, 0.0, 0.85), 0.2, 0.3],
		[Vector3(-1.2, 0.55, -0.2), 0.1, 0.12],
	]
	for raw_pot in pots:
		var pp: Array = raw_pot
		var base_pos: Vector3 = pp[0]
		var pot_r: float = float(pp[1])
		var pot_h: float = float(pp[2])
		_cyl(root, pot_r, pot_h, Vector3(base_pos.x, base_pos.y + pot_h * 0.5, base_pos.z), COL_TERRA, 0.86)
		var leaf_y := base_pos.y + pot_h + 0.14
		for leaf_i in range(3):
			var lx: float = base_pos.x + (float(leaf_i) - 1.0) * pot_r * 0.42
			_ball(root, pot_r * 0.62, Vector3(lx, leaf_y + float(leaf_i % 2) * 0.11, base_pos.z), COL_PLANT if leaf_i != 1 else COL_PLANT_DARK, 0.95)
		_cyl(root, pot_r * 0.18, 0.1, Vector3(base_pos.x, leaf_y + 0.11, base_pos.z), COL_WOOD, 0.8)

static func _build_reading_corner(root: Node3D) -> void:
	_box(root, Vector3(1.05, 0.06, 0.24), Vector3(1.8, 1.78, -2.03), COL_WOOD, 0.82)
	_box(root, Vector3(1.05, 0.05, 0.10), Vector3(1.8, 2.06, -2.08), COL_WOOD_LIGHT, 0.82)
	var book_colors := [Color("#8E3B32"), Color("#2F6B4F"), Color("#C18E3A"), Color("#4A6B8A"), Color("#7A4E3A"), Color("#D5C3A1")]
	for bi in range(6):
		var bh := 0.2 + float(bi % 3) * 0.04
		_box(root, Vector3(0.095, bh, 0.16), Vector3(1.43 + float(bi) * 0.135, 1.82 + bh * 0.5, -2.03), book_colors[bi], 0.88)
	_ball(root, 0.13, Vector3(2.27, 2.02, -2.0), Color("#F0C95D"), 0.9)
	_cyl(root, 0.015, 0.3, Vector3(2.27, 1.87, -2.0), COL_DARK, 0.7)
	_label(root, "POJOK BACA", Vector3(1.8, 2.25, -1.9), 26, 0.0030, COL_GOLD)

static func _build_renovation(root: Node3D) -> void:
	_box(root, Vector3(0.84, 0.24, 0.04), Vector3(-1.2, 1.94, -1.99), COL_GREEN, 0.82)
	_box(root, Vector3(0.92, 0.04, 0.05), Vector3(-1.2, 2.07, -1.98), COL_GOLD, 0.55)
	_box(root, Vector3(0.92, 0.04, 0.05), Vector3(-1.2, 1.81, -1.98), COL_GOLD, 0.55)
	_label(root, "WARGA GUYUB", Vector3(-1.2, 1.94, -1.91), 24, 0.0028, COL_CREAM)
	_box(root, Vector3(1.82, 0.014, 1.02), Vector3(0.1, 0.012, 0.7), COL_MAROON, 0.95)
	_box(root, Vector3(1.5, 0.015, 0.74), Vector3(0.1, 0.014, 0.7), COL_CREAM, 0.95)
	_box(root, Vector3(1.1, 0.016, 0.4), Vector3(0.1, 0.016, 0.7), COL_GOLD, 0.8)
	for i in range(7):
		var bx: float = -1.75 + float(i) * 0.58
		var by := 2.34 - absf(float(i) - 3.0) * 0.025
		_ball(root, 0.065, Vector3(bx, by, 0.55), COL_GOLD, 1.1)
		_box(root, Vector3(0.025, 0.08, 0.025), Vector3(bx, by + 0.08, 0.55), COL_DARK, 0.7)
		if i < 6:
			_box(root, Vector3(0.58, 0.025, 0.025), Vector3(bx + 0.29, by + 0.04, 0.55), COL_DARK, 0.75)
	for lx in [-0.9, 0.9]:
		var light := OmniLight3D.new()
		light.position = Vector3(float(lx), 2.12, 0.55)
		light.light_color = Color(1.0, 0.76, 0.42)
		light.light_energy = 0.18
		light.omni_range = 4.6
		light.omni_attenuation = 1.35
		light.name = "HallStringLight"
		root.add_child(light)

static func _build_ramadhan_dressing(root: Node3D) -> void:
	# The shared room already has a dining table; the seasonal layer adds a
	# communal iftar spread and a wall sign without replacing base furniture.
	_box(root, Vector3(1.24, 0.38, 0.04), Vector3(0.02, 1.74, -2.015), COL_GREEN, 0.82)
	_box(root, Vector3(1.32, 0.055, 0.05), Vector3(0.02, 1.955, -2.01), COL_GOLD, 0.55)
	_box(root, Vector3(1.32, 0.055, 0.05), Vector3(0.02, 1.525, -2.01), COL_GOLD, 0.55)
	_label(root, "MARHABAN RAMADHAN", Vector3(0.02, 1.74, -1.94), 28, 0.0030, COL_CREAM)
	for lantern_i in range(3):
		var lx: float = -0.45 + float(lantern_i) * 0.45
		_box(root, Vector3(0.018, 0.26, 0.018), Vector3(lx, 2.19, -2.0), COL_DARK, 0.7)
		_cyl(root, 0.075, 0.16, Vector3(lx, 2.02, -2.0), COL_GOLD, 0.45)
		_cyl(root, 0.05, 0.045, Vector3(lx, 2.115, -2.0), COL_MAROON, 0.6)
		_cyl(root, 0.05, 0.035, Vector3(lx, 1.925, -2.0), COL_MAROON, 0.6)

	var table_y := 0.568
	var tray := _cyl(root, 0.29, 0.026, Vector3(-1.08, table_y + 0.013, -0.14), COL_GOLD, 0.42)
	tray.name = "IftarTray"
	_cyl(root, 0.235, 0.012, Vector3(-1.08, table_y + 0.034, -0.14), COL_CREAM, 0.78)
	for date_i in range(5):
		var date_x := -1.2 + float(date_i) * 0.055
		var date_z := -0.2 + float(date_i % 2) * 0.085
		_ball(root, 0.028, Vector3(date_x, table_y + 0.075, date_z), Color("#6B4428"), 0.85)
	var teapot := _ball(root, 0.085, Vector3(-1.36, table_y + 0.115, 0.06), COL_GOLD, 0.92)
	teapot.name = "IftarTeapot"
	_cyl(root, 0.033, 0.13, Vector3(-1.27, table_y + 0.15, 0.075), COL_GOLD, 0.42)
	var teapot_lid := _ball(root, 0.046, Vector3(-1.36, table_y + 0.215, 0.06), COL_MAROON, 1.2)
	teapot_lid.name = "IftarTeapotLid"
	for cup_i in range(2):
		var cup_x := -0.89 + float(cup_i) * 0.14
		_cyl(root, 0.036, 0.085, Vector3(cup_x, table_y + 0.065, 0.04 + float(cup_i) * 0.12), Color("#D8E5EC"), 0.62)
	_cyl(root, 0.078, 0.13, Vector3(-1.38, table_y + 0.17, -0.3), COL_MAROON, 0.55)
	_cyl(root, 0.063, 0.16, Vector3(-1.38, table_y + 0.27, -0.3), Color("#E8B75A"), 0.4)
	_cyl(root, 0.058, 0.04, Vector3(-1.38, table_y + 0.37, -0.3), COL_MAROON, 0.55)
	_cyl(root, 0.11, 0.018, Vector3(-1.38, table_y + 0.012, -0.3), COL_GOLD, 0.42)

static func _build_lebaran_dressing(root: Node3D) -> void:
	# Ketupat, parcels and a warm wall sign reuse the same shared dining table.
	_box(root, Vector3(1.24, 0.38, 0.04), Vector3(0.02, 1.74, -2.015), COL_MAROON, 0.82)
	_box(root, Vector3(1.32, 0.055, 0.05), Vector3(0.02, 1.955, -2.01), COL_GOLD, 0.55)
	_box(root, Vector3(1.32, 0.055, 0.05), Vector3(0.02, 1.525, -2.01), COL_GOLD, 0.55)
	_label(root, "SELAMAT LEBARAN", Vector3(0.02, 1.74, -1.94), 28, 0.0031, Color("#FFF1C8"))
	for ketupat_i in range(3):
		var kx: float = -1.3 + float(ketupat_i) * 0.22
		_box(root, Vector3(0.018, 0.18, 0.018), Vector3(kx, 2.04, -2.0), COL_DARK, 0.72)
		var ketupat := _box_rot(root, Vector3(0.14, 0.14, 0.14), Vector3(kx, 1.88, -1.99), Color("#B9D48B"), Vector3(0, 0, 45), 0.86)
		ketupat.name = "LebaranKetupat"

	var table_y := 0.568
	var platter := _cyl(root, 0.31, 0.025, Vector3(-1.08, table_y + 0.012, -0.14), COL_GOLD, 0.42)
	platter.name = "LebaranPlatter"
	_cyl(root, 0.245, 0.012, Vector3(-1.08, table_y + 0.033, -0.14), COL_CREAM, 0.78)
	for plated_i in range(3):
		var px := -1.24 + float(plated_i) * 0.16
		var pz := -0.21 + float(plated_i % 2) * 0.15
		var plated_ketupat := _box_rot(root, Vector3(0.125, 0.125, 0.125), Vector3(px, table_y + 0.123, pz), Color("#C6DC9C"), Vector3(0, float(plated_i) * 25.0, 45), 0.88)
		plated_ketupat.name = "PlatedKetupat"
		_box_rot(root, Vector3(0.128, 0.022, 0.022), Vector3(px, table_y + 0.123, pz + 0.068), COL_PLANT_DARK, Vector3(0, float(plated_i) * 25.0, 45), 0.82)
		_box_rot(root, Vector3(0.128, 0.022, 0.022), Vector3(px, table_y + 0.123, pz - 0.068), COL_PLANT_DARK, Vector3(0, float(plated_i) * 25.0, 45), 0.82)
	for parcel_i in range(2):
		var box := _box(root, Vector3(0.19, 0.15, 0.15), Vector3(-0.69 - float(parcel_i) * 0.02, table_y + 0.078 + float(parcel_i) * 0.16, 0.04 + float(parcel_i) * 0.02), Color("#B13B2E") if parcel_i == 0 else Color("#D9A441"), 0.86)
		box.name = "LebaranParcel"
		_box(root, Vector3(0.035, 0.153, 0.153), Vector3(box.position.x, box.position.y, box.position.z), COL_CREAM, 0.78)
		_box(root, Vector3(0.192, 0.153, 0.035), Vector3(box.position.x, box.position.y, box.position.z), COL_GOLD, 0.6)
