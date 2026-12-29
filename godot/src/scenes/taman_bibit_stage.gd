class_name ArtTamanBibitStage
extends RefCounted

const TamanBibit := preload("res://src/core/taman_bibit.gd")
const COL_WOOD := Color("#6A4326")
const COL_WOOD_LIGHT := Color("#B47B45")
const COL_SOIL := Color("#4A3321")
const COL_CREAM := Color("#F4E4C3")
const COL_DARK := Color("#2B2018")
const COL_GREEN := Color("#2F6B4F")
const COL_GOLD := Color("#D9A441")
const COL_LEAF := Color("#4C8B4A")
const COL_LEAF_DARK := Color("#2D6438")
const COL_PAPER := Color("#F1E3BE")
const COL_EARTH := Color("#8B5A2B")

static func build(parent: Node3D, plots: Array = []) -> Node3D:
	_hide_base_clutter(parent)
	var root := Node3D.new()
	root.name = "TamanBibitProps"
	parent.add_child(root)
	_build_sign(root)
	for i in range(TamanBibit.BEDS.size()):
		var bed: Dictionary = TamanBibit.BEDS[i]
		var plot: Dictionary = plots[i] if i < plots.size() and plots[i] is Dictionary else TamanBibit.empty_plot()
		_build_bed(root, bed, plot)
	_build_decor(root)
	return root

static func _hide_base_clutter(parent: Node3D) -> void:
	for raw_child in parent.find_children("*", "MeshInstance3D", true, false):
		var clutter := raw_child as MeshInstance3D
		var clutter_name := String(clutter.name)
		if "SmoothLeaf" in clutter_name or "Leaves" in clutter_name or "colormap" in clutter_name or "Scooter" in clutter_name or "RubberTire" in clutter_name or "AlloyMetal" in clutter_name:
			clutter.visible = false

static func _solid(color: Color, roughness: float = 0.85) -> StandardMaterial3D:
	var mat := StandardMaterial3D.new()
	mat.albedo_color = color
	mat.roughness = roughness
	return mat

static func _box(parent: Node, size: Vector3, pos: Vector3, color: Color, roughness: float = 0.85) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = size
	mi.mesh = mesh
	mi.position = pos
	mi.material_override = _solid(color, roughness)
	parent.add_child(mi)
	return mi

static func _cyl(parent: Node, top_radius: float, bottom_radius: float, height: float, pos: Vector3, color: Color, roughness: float = 0.8) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var mesh := CylinderMesh.new()
	mesh.top_radius = top_radius
	mesh.bottom_radius = bottom_radius
	mesh.height = height
	mesh.radial_segments = 12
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
	mesh.radial_segments = 10
	mesh.rings = 6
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
	_box(root, Vector3(0.09, 2.5, 0.09), Vector3(-1.25, 1.25, -0.85), COL_WOOD)
	_box(root, Vector3(0.09, 2.5, 0.09), Vector3(1.25, 1.25, -0.85), COL_WOOD)
	_box(root, Vector3(2.9, 0.46, 0.07), Vector3(0.0, 2.5, -0.85), COL_GREEN, 0.86)
	_box(root, Vector3(3.0, 0.06, 0.09), Vector3(0.0, 2.74, -0.84), COL_GOLD, 0.55)
	_box(root, Vector3(3.0, 0.06, 0.09), Vector3(0.0, 2.26, -0.84), COL_GOLD, 0.55)
	_label(root, "TAMAN BIBIT RT 04", Vector3(0.0, 2.5, -0.77), 42, 0.0038, COL_CREAM)

static func _build_bed(root: Node3D, bed: Dictionary, plot: Dictionary) -> void:
	var x: float = bed["bed_x"]
	var z: float = TamanBibit.BED_Z
	_box(root, Vector3(1.65, 0.28, 0.86), Vector3(x, 0.14, z), COL_WOOD, 0.88)
	_box(root, Vector3(1.48, 0.07, 0.68), Vector3(x, 0.295, z), COL_SOIL, 0.96)
	for sx in [-0.78, 0.78]:
		for sz in [-0.4, 0.4]:
			_box(root, Vector3(0.09, 0.4, 0.09), Vector3(x + float(sx), 0.2, z + float(sz)), COL_WOOD_LIGHT, 0.82)
	_box(root, Vector3(1.54, 0.05, 0.05), Vector3(x, 0.33, z - 0.34), COL_WOOD_LIGHT, 0.8)
	_label(root, String(bed.get("label_id", "")).to_upper(), Vector3(x, 0.98, z), 26, 0.0030, COL_CREAM)
	var crop_id := String(plot.get("crop_id", ""))
	if crop_id == String(bed["crop_id"]):
		var water := int(plot.get("water", 0))
		var need := int(bed["water_need"])
		var ratio := clampf(float(water) / float(maxi(1, need)), 0.0, 1.0)
		for plant_i in range(4):
			var px: float = x + (-0.36 if plant_i % 2 == 0 else 0.36)
			var pz: float = z + (-0.14 if plant_i < 2 else 0.14)
			_build_plant(root, crop_id, ratio, Vector3(px, 0.32, pz), Color(String(bed["color"])), water, need)

static func _build_plant(root: Node3D, crop_id: String, ratio: float, base: Vector3, crop_color: Color, water: int, need: int) -> void:
	var height := 0.1 + ratio * 0.3
	match crop_id:
		"kangkung":
			_cyl(root, 0.022, 0.03, 0.1 + ratio * 0.18, base + Vector3(0.0, 0.05 + ratio * 0.09, 0.0), COL_LEAF_DARK, 0.78)
			for li in range(3):
				var lx: float = (float(li) - 1.0) * 0.06
				_ball(root, 0.075 + 0.035 * ratio, base + Vector3(lx, 0.13 + ratio * 0.2, 0.0), COL_LEAF if li != 1 else COL_LEAF_DARK, 0.55)
		"cabai":
			_cyl(root, 0.022, 0.03, height, base + Vector3(0.0, height * 0.5, 0.0), COL_LEAF_DARK, 0.78)
			for li in range(2):
				_ball(root, 0.07, base + Vector3((-0.05 if li == 0 else 0.05), height * 0.55 + 0.05, 0.01), COL_LEAF, 0.55)
			if water >= need:
				for ci in range(2):
					_ball(root, 0.042, base + Vector3(-0.055 + float(ci) * 0.11, 0.14 + ratio * 0.16, 0.065), crop_color, 1.35)
		"tomat":
			_cyl(root, 0.024, 0.032, height + 0.04, base + Vector3(0.0, (height + 0.04) * 0.5, 0.0), COL_LEAF_DARK, 0.78)
			for li in range(2):
				_ball(root, 0.075, base + Vector3((-0.06 if li == 0 else 0.06), height * 0.62 + 0.04, 0.0), COL_LEAF, 0.55)
			if water >= need:
				_ball(root, 0.07, base + Vector3(-0.05, 0.13 + ratio * 0.16, 0.07), crop_color, 0.95)
				_ball(root, 0.06, base + Vector3(0.07, 0.1 + ratio * 0.13, -0.04), crop_color, 0.95)
		_:
			for li in range(3):
				var lx: float = (float(li) - 1.0) * 0.055
				_cyl(root, 0.012, 0.02, height + float(li % 2) * 0.05, base + Vector3(lx, (height + float(li % 2) * 0.05) * 0.5, 0.0), COL_LEAF if li == 1 else COL_LEAF_DARK, 0.78)
				_ball(root, 0.055, base + Vector3(lx, height * 0.6, 0.01), COL_LEAF, 0.5)
			if water >= need:
				_ball(root, 0.065, base + Vector3(0.0, 0.06, -0.05), crop_color, 0.9)

static func _build_decor(root: Node3D) -> void:
	# A watering can, seedling tray and harvest basket make the garden feel tended.
	_cyl(root, 0.13, 0.16, 0.26, Vector3(-0.15, 0.13, 1.32), Color("#3F7A6B"), 0.62)
	_box(root, Vector3(0.08, 0.06, 0.26), Vector3(0.1, 0.2, 1.32), Color("#3F7A6B"), 0.62)
	_box(root, Vector3(0.18, 0.08, 0.08), Vector3(-0.3, 0.25, 1.32), COL_WOOD, 0.8)
	_box(root, Vector3(0.5, 0.28, 0.35), Vector3(-4.45, 0.14, 1.2), COL_WOOD, 0.9)
	for si in range(3):
		_cyl(root, 0.075, 0.085, 0.11, Vector3(-4.6 + float(si) * 0.15, 0.36, 1.2), COL_EARTH, 0.94)
		_ball(root, 0.06, Vector3(-4.6 + float(si) * 0.15, 0.45, 1.2), COL_LEAF, 0.6)
	var basket := _cyl(root, 0.22, 0.18, 0.2, Vector3(4.45, 0.13, 1.28), COL_WOOD_LIGHT, 0.86)
	basket.name = "HarvestBasket"
	for bi in range(3):
		_ball(root, 0.075, Vector3(4.39 + float(bi) * 0.06, 0.27, 1.26 + float(bi % 2) * 0.06), Color(String(TamanBibit.BEDS[bi]["color"])), 0.9)
