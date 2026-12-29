class_name ArtCareerOfficeStage
extends RefCounted

const COL_WOOD := Color("#6A4326")
const COL_WOOD_LIGHT := Color("#B47B45")
const COL_DESK := Color("#7A5130")
const COL_CREAM := Color("#F4E4C3")
const COL_PAPER := Color("#F1E3BE")
const COL_DARK := Color("#2B2018")
const COL_GREEN := Color("#2F6B4F")
const COL_GREEN_LIGHT := Color("#5A8A52")
const COL_GOLD := Color("#D9A441")
const COL_TEAL := Color("#3E6B6A")
const COL_TERRA := Color("#B5643A")
const COL_BLUE := Color("#4C6B8A")
const COL_RED := Color("#B13B2E")

static func build(parent: Node3D) -> Node3D:
	_hide_room_furniture(parent)
	var root := Node3D.new()
	root.name = "CareerOfficeProps"
	parent.add_child(root)
	_build_sign(root)
	_build_board(root)
	_build_certificates(root)
	_build_desk(root)
	_build_desk_items(root)
	_build_cabinet(root)
	_build_plant(root)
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
	_box(root, Vector3(2.5, 0.44, 0.06), Vector3(-0.25, 2.36, -2.015), COL_TEAL, 0.82)
	_box(root, Vector3(2.58, 0.055, 0.07), Vector3(-0.25, 2.58, -2.01), COL_GOLD, 0.55)
	_box(root, Vector3(2.58, 0.055, 0.07), Vector3(-0.25, 2.14, -2.01), COL_GOLD, 0.55)
	_label(root, "KANTOR AGENSI ART", Vector3(-0.25, 2.36, -1.94), 44, 0.0039, Color("#FFF1C8"))
	_box(root, Vector3(1.5, 0.2, 0.04), Vector3(-0.25, 1.99, -2.0), COL_GREEN, 0.82)
	_label(root, "KARIER · PELATIHAN · KEPERCAYAAN", Vector3(-0.25, 1.99, -1.93), 20, 0.0025, COL_CREAM)

static func _build_board(root: Node3D) -> void:
	_box(root, Vector3(1.5, 1.04, 0.06), Vector3(-1.85, 1.36, -1.985), COL_WOOD, 0.88)
	_box(root, Vector3(1.38, 0.92, 0.07), Vector3(-1.85, 1.36, -1.955), Color("#C89B62"), 0.94)
	_label(root, "PAPAN KARIER", Vector3(-1.85, 1.9, -1.88), 28, 0.0028, COL_CREAM)
	var card_colors := [COL_CREAM, Color("#F2D785"), Color("#D8E5EC"), Color("#E9D7BE"), Color("#D7E8CF"), Color("#F0D2C2")]
	for ci in range(6):
		var cx := -2.33 + float(ci % 3) * 0.42
		var cy := 1.56 - float(ci / 3) * 0.42
		_box(root, Vector3(0.32, 0.3, 0.02), Vector3(cx, cy, -1.905), card_colors[ci], 0.9)
		_box(root, Vector3(0.08, 0.08, 0.025), Vector3(cx, cy + 0.11, -1.88), COL_GOLD if ci % 2 == 0 else COL_GREEN_LIGHT, 0.7)
		_box(root, Vector3(0.2, 0.018, 0.022), Vector3(cx, cy + 0.01, -1.885), COL_DARK, 0.86)
		_box(root, Vector3(0.15, 0.018, 0.022), Vector3(cx - 0.025, cy - 0.06, -1.885), COL_DARK, 0.86)

static func _build_certificates(root: Node3D) -> void:
	for fi in range(2):
		var fx := 1.45 + float(fi) * 0.5
		var fy := 1.75 - float(fi) * 0.06
		_box(root, Vector3(0.38, 0.48, 0.045), Vector3(fx, fy, -1.985), COL_WOOD, 0.68)
		_box(root, Vector3(0.3, 0.4, 0.05), Vector3(fx, fy, -1.955), COL_CREAM if fi == 0 else Color("#F6E9C9"), 0.9)
		_cyl(root, 0.07, 0.02, Vector3(fx, fy + 0.07, -1.925), COL_GOLD, 0.5)
		_box(root, Vector3(0.17, 0.015, 0.022), Vector3(fx, fy - 0.05, -1.92), COL_DARK, 0.86)
		_box(root, Vector3(0.11, 0.015, 0.022), Vector3(fx, fy - 0.1, -1.92), COL_DARK, 0.86)

static func _build_desk(root: Node3D) -> void:
	_box(root, Vector3(2.05, 0.76, 0.58), Vector3(0.72, 0.4, -0.42), COL_DESK, 0.88)
	_box(root, Vector3(2.16, 0.075, 0.68), Vector3(0.72, 0.82, -0.4), COL_WOOD_LIGHT, 0.72)
	_box(root, Vector3(2.06, 0.07, 0.6), Vector3(0.72, 0.61, -0.42), COL_GREEN, 0.82)
	_box(root, Vector3(2.08, 0.1, 0.6), Vector3(0.72, 0.09, -0.42), COL_DARK, 0.9)
	_box(root, Vector3(0.02, 0.35, 0.02), Vector3(-0.19, 0.96, -0.75), COL_GOLD, 0.55)
	_box(root, Vector3(0.55, 0.15, 0.02), Vector3(-0.19, 0.98, -0.75), COL_GREEN, 0.82)
	_label(root, "MEJA KARIER", Vector3(-0.19, 0.98, -0.725), 20, 0.0022, COL_CREAM)
	for di in range(3):
		_box(root, Vector3(0.55, 0.004, 0.025), Vector3(0.72, 0.32 - float(di) * 0.19, -0.13), COL_GOLD, 0.58)
		_box(root, Vector3(0.08, 0.025, 0.03), Vector3(0.72, 0.32 - float(di) * 0.19, -0.11), COL_CREAM, 0.7)

static func _build_desk_items(root: Node3D) -> void:
	var top := 0.865
	# Ledger and folders, left side of the desktop.
	_box(root, Vector3(0.34, 0.05, 0.27), Vector3(0.16, top + 0.035, -0.35), COL_GREEN, 0.86)
	_box(root, Vector3(0.3, 0.03, 0.23), Vector3(0.16, top + 0.07, -0.35), COL_CREAM, 0.92)
	_box(root, Vector3(0.27, 0.035, 0.22), Vector3(0.13, top + 0.11, -0.33), COL_TERRA, 0.88)
	_box(root, Vector3(0.25, 0.02, 0.2), Vector3(0.13, top + 0.135, -0.33), COL_PAPER, 0.92)
	# Nameplate and appointment cards.
	_box(root, Vector3(0.4, 0.16, 0.04), Vector3(0.93, top + 0.085, -0.55), COL_WOOD, 0.78)
	_box(root, Vector3(0.34, 0.1, 0.045), Vector3(0.93, top + 0.085, -0.54), COL_CREAM, 0.92)
	_label(root, "AGENSI ART", Vector3(0.93, top + 0.085, -0.51), 22, 0.0023, COL_DARK)
	# Telephone and pen cup.
	_box(root, Vector3(0.25, 0.1, 0.2), Vector3(1.42, top + 0.055, -0.34), COL_DARK, 0.74)
	_box(root, Vector3(0.17, 0.05, 0.12), Vector3(1.42, top + 0.125, -0.36), COL_BLUE, 0.8)
	_cyl(root, 0.055, 0.15, Vector3(-0.12, top + 0.08, -0.22), COL_GOLD, 0.65)
	_cyl(root, 0.01, 0.22, Vector3(-0.14, top + 0.2, -0.22), COL_DARK, 0.78)
	_cyl(root, 0.01, 0.22, Vector3(-0.1, top + 0.21, -0.2), COL_RED, 0.78)
	# A waiting chair in front of the desk.
	_box(root, Vector3(0.52, 0.08, 0.48), Vector3(2.55, 0.36, 0.16), COL_TEAL, 0.86)
	_box(root, Vector3(0.52, 0.62, 0.07), Vector3(2.55, 0.66, 0.39), COL_TEAL, 0.86)
	_box(root, Vector3(0.48, 0.1, 0.1), Vector3(2.55, 0.96, 0.36), COL_GOLD, 0.68)
	for cx in [2.36, 2.74]:
		for cz in [-0.02, 0.34]:
			_cyl(root, 0.035, 0.36, Vector3(float(cx), 0.18, float(cz)), COL_WOOD, 0.86)

static func _build_cabinet(root: Node3D) -> void:
	_box(root, Vector3(0.66, 1.36, 0.52), Vector3(2.15, 0.7, -1.42), COL_WOOD, 0.88)
	_box(root, Vector3(0.72, 0.07, 0.57), Vector3(2.15, 1.4, -1.42), COL_WOOD_LIGHT, 0.78)
	for ci in range(4):
		_box(root, Vector3(0.54, 0.27, 0.035), Vector3(2.15, 1.16 - float(ci) * 0.31, -1.14), COL_CREAM, 0.9)
		_box(root, Vector3(0.16, 0.035, 0.03), Vector3(2.15, 1.16 - float(ci) * 0.31, -1.12), COL_GOLD, 0.58)
	# Ring binders on top.
	var binder_cols := [COL_GREEN, COL_TERRA, COL_BLUE, COL_GOLD]
	for bi in range(4):
		_box(root, Vector3(0.09, 0.3, 0.26), Vector3(1.92 + float(bi) * 0.12, 1.58, -1.4), binder_cols[bi], 0.86)
		_box(root, Vector3(0.07, 0.1, 0.02), Vector3(1.92 + float(bi) * 0.12, 1.62, -1.26), COL_CREAM, 0.88)

static func _build_plant(root: Node3D) -> void:
	_cyl(root, 0.24, 0.34, Vector3(-2.5, 0.17, -1.25), COL_TERRA, 0.92)
	_cyl(root, 0.26, 0.06, Vector3(-2.5, 0.36, -1.25), COL_CREAM, 0.84)
	for li in range(6):
		var ang := TAU * float(li) / 6.0
		var lx := -2.5 + cos(ang) * 0.2
		var lz := -1.25 + sin(ang) * 0.18
		var leaf := _ball(root, 0.17, Vector3(lx, 0.78 + float(li % 2) * 0.18, lz), COL_GREEN_LIGHT if li % 2 == 0 else COL_GREEN, 0.55)
		leaf.rotation_degrees = Vector3(-24.0, float(li) * 60.0, 0.0)
