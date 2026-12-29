class_name ArtPosyanduStage
extends RefCounted

const COL_WOOD := Color("#6A4326")
const COL_WOOD_LIGHT := Color("#B47B45")
const COL_CREAM := Color("#F7EBCF")
const COL_PAPER := Color("#F3E7C6")
const COL_DARK := Color("#26312B")
const COL_GREEN := Color("#2F6F5B")
const COL_GREEN_LIGHT := Color("#6AA787")
const COL_MINT := Color("#D7ECDE")
const COL_GOLD := Color("#E3B04B")
const COL_TEAL := Color("#3F7C7B")
const COL_CORAL := Color("#C96F55")
const COL_BLUE := Color("#5B87A6")

static func build(parent: Node3D) -> Node3D:
	_hide_room_furniture(parent)
	var root := Node3D.new()
	root.name = "PosyanduProps"
	parent.add_child(root)
	_build_sign(root)
	_build_growth_board(root)
	_build_poster(root)
	_build_scale(root)
	_build_desk(root)
	_build_desk_items(root)
	_build_bench(root)
	_build_handwash(root)
	_build_toy_corner(root)
	return root

static func _hide_room_furniture(parent: Node3D) -> void:
	var hide_names := [
		"LivingTikar", "Sofa", "DiningTable", "DiningChair1", "DiningChair2",
		"WallArtCanvas", "FanBase", "FanPole", "FanMotorCowl", "FanGuardRingFront",
		"FanGuardRingBack", "FanHubBadge", "GalonDispenserTower", "KitchenSink",
		"KitchenStove", "LPGMelonGreen", "TrashCan",
		"GalonAquaBottle", "GalonTapHot", "GalonTapCold", "GalonWaterFill",
		"Batch_GalonLabelMat_3", "MagicComBody", "MagicComLid", "MagicComVent",
		"MagicComLED", "Batch_BananaLeaf_0", "Batch_KampungPlantLeaf_4",
		"KampungPlantLeaf", "KampungPlantSoil", "Batch_KampungPot_5", "KampungPot",
		"KampungPlantBlade_0",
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

static func _cyl(parent: Node, radius: float, height: float, pos: Vector3, color: Color, roughness: float = 0.78) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var mesh := CylinderMesh.new()
	mesh.top_radius = radius
	mesh.bottom_radius = radius
	mesh.height = height
	mesh.radial_segments = 14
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
	mesh.radial_segments = 12
	mesh.rings = 7
	mi.mesh = mesh
	mi.position = pos
	mi.scale = Vector3(1.0, flattened, 1.0)
	mi.material_override = _solid(color, 0.82)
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
	_box(root, Vector3(2.6, 0.44, 0.06), Vector3(-0.2, 2.36, -2.015), COL_GREEN, 0.82)
	_box(root, Vector3(2.68, 0.055, 0.07), Vector3(-0.2, 2.58, -2.01), COL_GOLD, 0.55)
	_box(root, Vector3(2.68, 0.055, 0.07), Vector3(-0.2, 2.14, -2.01), COL_GOLD, 0.55)
	_label(root, "POSYANDU MELATI", Vector3(-0.2, 2.37, -1.94), 44, 0.0039, Color("#FFF6DC"))
	_box(root, Vector3(1.7, 0.2, 0.04), Vector3(-0.2, 2.0, -2.0), COL_MINT, 0.82)
	_label(root, "TUMBUH · TIMBANG · CATAT", Vector3(-0.2, 2.0, -1.93), 20, 0.0025, COL_DARK)

static func _build_growth_board(root: Node3D) -> void:
	_box(root, Vector3(1.55, 1.06, 0.06), Vector3(-1.85, 1.38, -1.985), COL_WOOD, 0.88)
	_box(root, Vector3(1.43, 0.94, 0.07), Vector3(-1.85, 1.38, -1.955), Color("#F0E3C6"), 0.94)
	_label(root, "KARTU TUMBUH", Vector3(-1.85, 1.93, -1.88), 27, 0.0028, COL_DARK)
	var card_colors := [COL_MINT, Color("#F2DFA8"), Color("#D8E5EC"), Color("#F0D2C2"), Color("#D7E8CF"), Color("#E9D7BE")]
	for ci in range(6):
		var cx := -2.33 + float(ci % 3) * 0.43
		var cy := 1.6 - float(ci / 3) * 0.4
		_box(root, Vector3(0.33, 0.3, 0.02), Vector3(cx, cy, -1.905), card_colors[ci], 0.9)
		_box(root, Vector3(0.23, 0.022, 0.025), Vector3(cx, cy + 0.03, -1.88), COL_GREEN, 0.8)
		_box(root, Vector3(0.16, 0.022, 0.025), Vector3(cx - 0.03, cy - 0.05, -1.88), COL_DARK, 0.86)
		_cyl(root, 0.045, 0.018, Vector3(cx + 0.09, cy + 0.09, -1.882), COL_GOLD, 0.62)

static func _build_poster(root: Node3D) -> void:
	_box(root, Vector3(0.62, 0.84, 0.05), Vector3(1.62, 1.62, -1.985), COL_GREEN, 0.86)
	_box(root, Vector3(0.52, 0.72, 0.055), Vector3(1.62, 1.62, -1.95), COL_CREAM, 0.92)
	_box(root, Vector3(0.42, 0.1, 0.02), Vector3(1.62, 1.88, -1.915), COL_CORAL, 0.82)
	_label(root, "TUMBUH", Vector3(1.62, 1.79, -1.905), 20, 0.0023, COL_DARK)
	_label(root, "SEHAT", Vector3(1.62, 1.64, -1.905), 22, 0.0023, COL_GREEN)
	for pi in range(3):
		_box(root, Vector3(0.34, 0.032, 0.02), Vector3(1.62, 1.44 - float(pi) * 0.09, -1.905), COL_TEAL if pi % 2 == 0 else COL_GREEN_LIGHT, 0.8)
	_cyl(root, 0.07, 0.02, Vector3(1.62, 1.19, -1.903), COL_GOLD, 0.6)

static func _build_scale(root: Node3D) -> void:
	# Standing child scale with a round dial, kept as simple original primitives.
	_box(root, Vector3(0.58, 0.08, 0.44), Vector3(2.25, 0.05, -1.02), COL_DARK, 0.88)
	_box(root, Vector3(0.5, 0.05, 0.36), Vector3(2.25, 0.115, -1.02), COL_CREAM, 0.72)
	_box(root, Vector3(0.09, 1.12, 0.09), Vector3(2.25, 0.65, -1.26), COL_GREEN, 0.82)
	var dial := _cyl(root, 0.18, 0.05, Vector3(2.25, 1.28, -1.2), COL_CREAM, 0.55)
	dial.rotation_degrees = Vector3(90.0, 0.0, 0.0)
	var dial_inner := _cyl(root, 0.135, 0.055, Vector3(2.25, 1.28, -1.17), COL_MINT, 0.6)
	dial_inner.rotation_degrees = Vector3(90.0, 0.0, 0.0)
	var needle := _box(root, Vector3(0.022, 0.12, 0.02), Vector3(2.25, 1.3, -1.14), COL_CORAL, 0.62)
	needle.rotation_degrees = Vector3(0.0, 0.0, 18.0)
	_cyl(root, 0.026, 0.03, Vector3(2.25, 1.28, -1.135), COL_DARK, 0.62).rotation_degrees = Vector3(90.0, 0.0, 0.0)
	_label(root, "TIMBANG", Vector3(2.25, 1.55, -1.2), 18, 0.0022, COL_GREEN)

static func _build_desk(root: Node3D) -> void:
	_box(root, Vector3(1.9, 0.74, 0.58), Vector3(0.65, 0.39, -0.42), Color("#7A5A3C"), 0.88)
	_box(root, Vector3(2.0, 0.075, 0.68), Vector3(0.65, 0.79, -0.4), COL_WOOD_LIGHT, 0.72)
	_box(root, Vector3(1.9, 0.07, 0.6), Vector3(0.65, 0.59, -0.42), COL_MINT, 0.82)
	_box(root, Vector3(1.94, 0.1, 0.6), Vector3(0.65, 0.08, -0.42), COL_DARK, 0.9)
	_box(root, Vector3(0.02, 0.3, 0.02), Vector3(-0.16, 0.92, -0.73), COL_GOLD, 0.55)
	_box(root, Vector3(0.62, 0.16, 0.02), Vector3(-0.16, 0.95, -0.73), COL_GREEN, 0.82)
	_label(root, "CATATAN TUMBUH", Vector3(-0.16, 0.95, -0.705), 19, 0.0021, COL_CREAM)
	for di in range(3):
		_box(root, Vector3(0.52, 0.004, 0.025), Vector3(0.65, 0.31 - float(di) * 0.18, -0.13), COL_GOLD, 0.58)
		_box(root, Vector3(0.08, 0.025, 0.03), Vector3(0.65, 0.31 - float(di) * 0.18, -0.11), COL_CREAM, 0.7)

static func _build_desk_items(root: Node3D) -> void:
	var top := 0.83
	_box(root, Vector3(0.36, 0.05, 0.28), Vector3(0.05, top + 0.04, -0.35), COL_GREEN, 0.86)
	_box(root, Vector3(0.31, 0.03, 0.24), Vector3(0.05, top + 0.075, -0.35), COL_CREAM, 0.92)
	_box(root, Vector3(0.27, 0.035, 0.22), Vector3(0.02, top + 0.11, -0.33), COL_CORAL, 0.88)
	_box(root, Vector3(0.25, 0.02, 0.2), Vector3(0.02, top + 0.135, -0.33), COL_PAPER, 0.92)
	_box(root, Vector3(0.32, 0.06, 0.22), Vector3(1.0, top + 0.045, -0.42), COL_BLUE, 0.74)
	for bi in range(3):
		_cyl(root, 0.04, 0.13, Vector3(1.36 + float(bi) * 0.1, top + 0.08, -0.52 + float(bi % 2) * 0.07), COL_CREAM if bi % 2 == 0 else COL_MINT, 0.6)
	_cyl(root, 0.06, 0.16, Vector3(-0.18, top + 0.08, -0.22), COL_GOLD, 0.55)
	_cyl(root, 0.012, 0.24, Vector3(-0.2, top + 0.22, -0.22), COL_DARK, 0.76)
	_cyl(root, 0.012, 0.24, Vector3(-0.16, top + 0.23, -0.2), COL_CORAL, 0.76)

static func _build_bench(root: Node3D) -> void:
	# A low wooden waiting bench keeps the weighing scale visible behind it.
	_box(root, Vector3(1.15, 0.08, 0.46), Vector3(2.5, 0.36, 0.16), COL_WOOD_LIGHT, 0.86)
	_box(root, Vector3(1.15, 0.28, 0.07), Vector3(2.5, 0.54, 0.39), COL_WOOD, 0.86)
	_box(root, Vector3(1.08, 0.05, 0.09), Vector3(2.5, 0.69, 0.36), COL_GOLD, 0.66)
	_box(root, Vector3(0.56, 0.06, 0.38), Vector3(2.5, 0.41, 0.16), COL_MINT, 0.9)
	for cx in [1.98, 2.5, 3.02]:
		for cz in [-0.02, 0.34]:
			_cyl(root, 0.035, 0.36, Vector3(float(cx), 0.18, float(cz)), COL_WOOD, 0.86)

static func _build_handwash(root: Node3D) -> void:
	_box(root, Vector3(0.56, 0.58, 0.42), Vector3(-2.55, 0.29, -1.25), COL_WOOD_LIGHT, 0.86)
	_cyl(root, 0.24, 0.08, Vector3(-2.55, 0.62, -1.25), COL_CREAM, 0.5)
	_cyl(root, 0.18, 0.06, Vector3(-2.55, 0.655, -1.25), COL_MINT, 0.45)
	_cyl(root, 0.095, 0.34, Vector3(-2.2, 0.80, -1.39), COL_BLUE, 0.6)
	_cyl(root, 0.06, 0.12, Vector3(-2.2, 1.02, -1.39), COL_CREAM, 0.55)
	_box(root, Vector3(0.12, 0.05, 0.08), Vector3(-2.35, 0.7, -1.02), COL_CORAL, 0.7)
	_label(root, "CUCI TANGAN", Vector3(-2.4, 1.22, -1.38), 16, 0.0021, COL_GREEN)

static func _build_toy_corner(root: Node3D) -> void:
	_box(root, Vector3(0.86, 0.012, 0.64), Vector3(-1.0, 0.012, 0.55), COL_MINT, 0.96)
	_box(root, Vector3(0.56, 0.34, 0.4), Vector3(-1.17, 0.17, 0.48), COL_WOOD_LIGHT, 0.86)
	_box(root, Vector3(0.5, 0.05, 0.34), Vector3(-1.17, 0.33, 0.48), COL_CREAM, 0.82)
	var ball_cols := [COL_CORAL, COL_GOLD, COL_BLUE]
	for ti in range(3):
		_ball(root, 0.09, Vector3(-1.36 + float(ti) * 0.18, 0.26 + float(ti % 2) * 0.07, 0.25), ball_cols[ti])
	_ball(root, 0.11, Vector3(-0.75, 0.12, 0.6), COL_GREEN_LIGHT)
	_ball(root, 0.08, Vector3(-0.58, 0.09, 0.42), COL_GOLD)
