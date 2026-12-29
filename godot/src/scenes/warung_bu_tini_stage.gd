class_name ArtWarungBuTiniStage
extends RefCounted

const COL_WOOD := Color("#5B3A24")
const COL_WOOD_LIGHT := Color("#B47B45")
const COL_SHELF := Color("#7A5130")
const COL_CREAM := Color("#F4E4C3")
const COL_PAPER := Color("#F1E3BE")
const COL_DARK := Color("#2B2018")
const COL_GREEN := Color("#2F6B4F")
const COL_GREEN_LIGHT := Color("#5A8A52")
const COL_GOLD := Color("#D9A441")
const COL_RED := Color("#B13B2E")
const COL_MAROON := Color("#7A2E2E")
const COL_BLUE := Color("#4C6B8A")
const COL_TERRA := Color("#B5643A")
const COL_EARTH := Color("#8B5A2B")

static func build(parent: Node3D) -> Node3D:
	_hide_home_furniture(parent)
	var root := Node3D.new()
	root.name = "WarungBuTiniProps"
	parent.add_child(root)
	_build_sign(root)
	_build_shelves(root)
	_build_goods(root)
	_build_counter(root)
	_build_counter_items(root)
	_build_rice_sacks(root)
	_build_lamps(root)
	return root

static func _hide_home_furniture(parent: Node3D) -> void:
	# The shared kampung shell doubles as Bu Tini's shop. Keep the kitchen,
	# dispenser, walls and floor; remove the family living-room set.
	var hide_names := [
		"LivingTikar", "Sofa", "DiningTable", "DiningChair1", "DiningChair2",
		"WallArtCanvas", "FanBase", "FanPole", "FanMotorCowl", "FanGuardRingFront",
		"FanGuardRingBack", "FanHubBadge",
	]
	for raw in parent.find_children("*", "Node3D", true, false):
		var node := raw as Node3D
		if node == null:
			continue
		var node_name := String(node.name)
		if node_name in hide_names or node_name.begins_with("FanSpoke_") or node_name.begins_with("FanBlade_") or node_name.begins_with("FanBtn_"):
			node.visible = false

static func _solid(color: Color, roughness: float = 0.84) -> StandardMaterial3D:
	var mat := StandardMaterial3D.new()
	mat.albedo_color = color
	mat.roughness = roughness
	return mat

static func _box(parent: Node, size: Vector3, pos: Vector3, color: Color, roughness: float = 0.84) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = size
	mi.mesh = mesh
	mi.position = pos
	mi.material_override = _solid(color, roughness)
	parent.add_child(mi)
	return mi

static func _cyl(parent: Node, radius: float, height: float, pos: Vector3, color: Color, roughness: float = 0.8) -> MeshInstance3D:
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

static func _build_sign(root: Node3D) -> void:
	_box(root, Vector3(2.5, 0.42, 0.06), Vector3(-1.05, 2.34, -2.015), COL_MAROON, 0.82)
	_box(root, Vector3(2.58, 0.055, 0.07), Vector3(-1.05, 2.56, -2.01), COL_GOLD, 0.55)
	_box(root, Vector3(2.58, 0.055, 0.07), Vector3(-1.05, 2.12, -2.01), COL_GOLD, 0.55)
	_label(root, "WARUNG BU TINI", Vector3(-1.05, 2.34, -1.94), 48, 0.0041, Color("#FFF1C8"))
	_box(root, Vector3(1.1, 0.2, 0.04), Vector3(-1.05, 1.97, -2.0), COL_GREEN, 0.82)
	_label(root, "SEMBAKO · JAJAN · KOPI", Vector3(-1.05, 1.97, -1.93), 23, 0.0027, COL_CREAM)

static func _build_shelves(root: Node3D) -> void:
	_box(root, Vector3(1.96, 1.68, 0.07), Vector3(-1.25, 1.02, -1.99), COL_SHELF, 0.9)
	for sx in [-2.16, -0.34]:
		_box(root, Vector3(0.075, 1.78, 0.34), Vector3(float(sx), 1.05, -1.84), COL_WOOD, 0.86)
	for sy in [0.18, 0.64, 1.1, 1.56, 1.9]:
		_box(root, Vector3(1.86, 0.065, 0.4), Vector3(-1.25, float(sy), -1.83), COL_WOOD_LIGHT, 0.8)
	_box(root, Vector3(1.92, 0.085, 0.44), Vector3(-1.25, 0.13, -1.83), COL_WOOD, 0.86)

static func _build_goods(root: Node3D) -> void:
	# Jars and biscuit tins on the top shelf.
	var jar_cols := [Color("#D8AE63"), Color("#C98452"), Color("#E8C37B"), Color("#A96B45"), Color("#D9A441")]
	for ji in range(6):
		var jx := -1.95 + float(ji) * 0.27
		_cyl(root, 0.09, 0.22, Vector3(jx, 1.74, -1.77), jar_cols[ji % jar_cols.size()], 0.55)
		_cyl(root, 0.1, 0.035, Vector3(jx, 1.87, -1.77), COL_CREAM, 0.7)
		_box(root, Vector3(0.17, 0.1, 0.025), Vector3(jx, 1.75, -1.66), COL_PAPER, 0.88)
	# Boxed goods on the next shelf down.
	var box_cols := [Color("#C46A3A"), Color("#D9A441"), Color("#5C7E9C"), Color("#8A3F32"), Color("#6B8E4E"), Color("#C98452")]
	for bi in range(7):
		var bx := -2.0 + float(bi) * 0.235
		var bh := 0.25 + float(bi % 2) * 0.045
		_box(root, Vector3(0.17, bh, 0.16), Vector3(bx, 1.23 + bh * 0.5, -1.78), box_cols[bi % box_cols.size()], 0.86)
		_box(root, Vector3(0.175, 0.045, 0.165), Vector3(bx, 1.23 + bh * 0.65, -1.78), COL_CREAM, 0.82)
	# Bottles on the third shelf.
	var bottle_cols := [Color("#5B7C54"), Color("#8A3F32"), Color("#D9A441"), Color("#4C6B8A"), Color("#C46A3A")]
	for li in range(6):
		var lx := -1.96 + float(li) * 0.27
		_cyl(root, 0.065, 0.27, Vector3(lx, 0.81, -1.78), bottle_cols[li % bottle_cols.size()], 0.5)
		_cyl(root, 0.028, 0.1, Vector3(lx, 0.99, -1.78), COL_CREAM, 0.64)
		_cyl(root, 0.031, 0.025, Vector3(lx, 1.05, -1.78), COL_DARK, 0.7)
	# Sachets and small parcels on the bottom shelf.
	for si in range(7):
		var sx := -2.0 + float(si) * 0.235
		_box(root, Vector3(0.16, 0.25, 0.1), Vector3(sx, 0.5, -1.76), COL_CREAM if si % 2 == 0 else COL_PAPER, 0.88)
		_box(root, Vector3(0.17, 0.045, 0.105), Vector3(sx, 0.58, -1.76), COL_RED if si % 2 == 0 else COL_GREEN, 0.8)
	# Hanging snack strips at the shelf end.
	for hi in range(4):
		var hx := -0.52 - float(hi) * 0.13
		var hy := 1.52 - float(hi % 2) * 0.12
		_box(root, Vector3(0.025, 0.17, 0.02), Vector3(hx, hy, -1.6), COL_DARK, 0.72)
		_box(root, Vector3(0.1, 0.13, 0.045), Vector3(hx, hy - 0.13, -1.6), COL_GOLD if hi % 2 == 0 else COL_GREEN_LIGHT, 0.86)

static func _build_counter(root: Node3D) -> void:
	_box(root, Vector3(1.76, 0.78, 0.52), Vector3(-1.0, 0.45, -0.12), COL_WOOD, 0.88)
	_box(root, Vector3(1.84, 0.075, 0.62), Vector3(-1.0, 0.875, -0.1), COL_WOOD_LIGHT, 0.74)
	_box(root, Vector3(1.78, 0.07, 0.56), Vector3(-1.0, 0.66, -0.12), COL_GREEN, 0.82)
	_box(root, Vector3(1.82, 0.09, 0.56), Vector3(-1.0, 0.1, -0.12), COL_DARK, 0.9)
	_box(root, Vector3(1.58, 0.14, 0.02), Vector3(-1.0, 0.4, 0.145), COL_CREAM, 0.88)
	for pi in range(4):
		_box(root, Vector3(0.22, 0.08, 0.022), Vector3(-1.5 + float(pi) * 0.34, 0.4, 0.155), COL_PAPER, 0.88)

static func _build_counter_items(root: Node3D) -> void:
	var top := 0.915
	# Snack jars and a small scale on the left of the counter.
	for ji in range(2):
		_cyl(root, 0.095, 0.23, Vector3(-1.53 + float(ji) * 0.24, top + 0.115, -0.18), Color("#D8AE63") if ji == 0 else Color("#C98452"), 0.55)
		_cyl(root, 0.102, 0.035, Vector3(-1.53 + float(ji) * 0.24, top + 0.24, -0.18), COL_RED, 0.62)
	_cyl(root, 0.11, 0.02, Vector3(-0.92, top + 0.01, -0.14), COL_DARK, 0.72)
	_cyl(root, 0.06, 0.16, Vector3(-0.92, top + 0.09, -0.14), COL_GOLD, 0.48)
	_cyl(root, 0.11, 0.018, Vector3(-0.92, top + 0.18, -0.14), COL_DARK, 0.72)
	# Cash tin and the thick debt ledger.
	_box(root, Vector3(0.26, 0.15, 0.2), Vector3(-0.32, top + 0.085, -0.05), COL_GREEN, 0.78)
	_box(root, Vector3(0.28, 0.025, 0.22), Vector3(-0.32, top + 0.17, -0.05), COL_GOLD, 0.55)
	_box(root, Vector3(0.31, 0.045, 0.23), Vector3(-0.69, top + 0.03, 0.02), COL_MAROON, 0.88)
	_box(root, Vector3(0.27, 0.028, 0.19), Vector3(-0.69, top + 0.065, 0.02), COL_CREAM, 0.9)
	# A small radio for the shop ambience.
	_box(root, Vector3(0.2, 0.15, 0.11), Vector3(-1.80, top + 0.085, -0.04), COL_MAROON, 0.82)
	_cyl(root, 0.045, 0.015, Vector3(-1.86, top + 0.1, 0.018), COL_DARK, 0.7)
	_cyl(root, 0.028, 0.018, Vector3(-1.74, top + 0.12, 0.018), COL_GOLD, 0.5)
	# Warm cups waiting for the next customer.
	_cyl(root, 0.045, 0.08, Vector3(0.0, top + 0.05, -0.15), COL_CREAM, 0.68)
	_cyl(root, 0.037, 0.07, Vector3(0.12, top + 0.045, -0.08), Color("#D8AE63"), 0.64)

static func _build_rice_sacks(root: Node3D) -> void:
	for si in range(3):
		var sx := -2.05 + float(si) * 0.26
		var sy := 0.22 + float(si % 2) * 0.04
		_cyl(root, 0.16, 0.46, Vector3(sx, sy, -1.24), COL_PAPER if si != 1 else Color("#EFE1BB"), 0.95)
		_cyl(root, 0.162, 0.09, Vector3(sx, sy + 0.1, -1.24), COL_RED if si != 1 else COL_GREEN, 0.86)
		_cyl(root, 0.17, 0.05, Vector3(sx, sy + 0.24, -1.24), COL_CREAM, 0.9)

static func _build_lamps(root: Node3D) -> void:
	for li in range(2):
		var lx := -1.4 + float(li) * 1.7
		_box(root, Vector3(0.02, 0.42, 0.02), Vector3(lx, 2.52, 0.15), COL_DARK, 0.72)
		_cyl(root, 0.11, 0.08, Vector3(lx, 2.28, 0.15), COL_GOLD, 0.48)
		_ball(root, 0.08, Vector3(lx, 2.19, 0.15), Color("#FFE2A1"), 1.0)
		var light := OmniLight3D.new()
		light.position = Vector3(lx, 2.16, 0.15)
		light.light_color = Color(1.0, 0.76, 0.42)
		light.light_energy = 0.32
		light.omni_range = 5.2
		light.omni_attenuation = 1.35
		light.name = "WarungLamp%d" % li
		root.add_child(light)
