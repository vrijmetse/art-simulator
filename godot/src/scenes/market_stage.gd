class_name ArtMarketStage
extends RefCounted

const PasarPagi := preload("res://src/core/pasar_pagi.gd")
const COL_WOOD := Color("#6A4326")
const COL_WOOD_LIGHT := Color("#B47B45")
const COL_CREAM := Color("#F4E4C3")
const COL_DARK := Color("#2B2018")
const COL_STEEL := Color("#4B4A46")
const COL_BASKET := Color("#B28B52")
const COL_GOLD := Color("#F2C14E")

static func build(parent: Node3D) -> Node3D:
	var root := Node3D.new()
	root.name = "PasarPagiStalls"
	parent.add_child(root)
	for vi in range(PasarPagi.VENDORS.size()):
		var vendor: Dictionary = PasarPagi.VENDORS[vi]
		_build_stall(root, vendor)
	_build_market_banner(root)
	_build_market_lights(root)
	return root

static func _solid(color: Color, roughness: float = 0.82, emission: float = 0.0) -> StandardMaterial3D:
	var mat := StandardMaterial3D.new()
	mat.albedo_color = color
	mat.roughness = roughness
	if emission > 0.0:
		mat.emission_enabled = true
		mat.emission = color
		mat.emission_energy_multiplier = emission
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

static func _cyl(parent: Node, top_radius: float, height: float, pos: Vector3, color: Color, roughness: float = 0.78) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var mesh := CylinderMesh.new()
	mesh.top_radius = top_radius
	mesh.bottom_radius = top_radius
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
	lbl.no_depth_test = false
	parent.add_child(lbl)
	return lbl

static func _build_stall(root: Node3D, vendor: Dictionary) -> void:
	var vpos: Vector3 = vendor["pos"]
	var x: float = vpos.x
	var accent := Color(String(vendor["color"]))
	var wood_dark := accent.darkened(0.32)

	for dx in [-0.88, 0.88]:
		for z in [0.02, 0.56]:
			_box(root, Vector3(0.075, 2.18, 0.075), Vector3(x + float(dx), 1.09, float(z)), COL_WOOD)
	_box(root, Vector3(1.82, 0.86, 0.68), Vector3(x, 0.43, 0.25), wood_dark, 0.86)
	_box(root, Vector3(1.96, 0.07, 0.78), Vector3(x, 0.9, 0.25), COL_WOOD_LIGHT, 0.7)
	_box(root, Vector3(1.55, 0.34, 0.035), Vector3(x, 0.52, 0.6), COL_CREAM, 0.92)
	_box(root, Vector3(0.9, 0.18, 0.045), Vector3(x, 0.52, 0.625), accent, 0.85)

	for s in range(4):
		var strip_col := accent if s % 2 == 0 else COL_CREAM
		_box(root, Vector3(0.49, 0.065, 1.18), Vector3(x - 0.735 + float(s) * 0.49, 2.2, 0.27), strip_col, 0.78)

	_box(root, Vector3(1.34, 0.33, 0.06), Vector3(x, 2.42, 0.37), COL_DARK, 0.85)
	_label(root, String(vendor.get("sign", "PASAR PAGI")), Vector3(x, 2.42, 0.44), 28, 0.0034, COL_CREAM)

	for side in [-0.82, 0.82]:
		_ball(root, 0.075, Vector3(x + float(side), 1.95, 0.82), COL_GOLD, 1.15)
		_cyl(root, 0.035, 0.05, Vector3(x + float(side), 2.02, 0.82), COL_DARK, 0.6)
		_box(root, Vector3(0.02, 0.24, 0.02), Vector3(x + float(side), 2.12, 0.82), COL_DARK, 0.7)

	_build_goods(root, vendor, x)
	# A crate and a tied sack at the side of each stall make the row feel lived in.
	_box(root, Vector3(0.44, 0.38, 0.42), Vector3(x - 1.07, 0.19, 0.38), COL_WOOD_LIGHT, 0.9)
	_box(root, Vector3(0.46, 0.03, 0.44), Vector3(x - 1.07, 0.39, 0.38), accent.darkened(0.15), 0.88)
	_ball(root, 0.21, Vector3(x + 1.07, 0.19, 0.38), COL_BASKET, 0.92)

static func _build_goods(root: Node3D, vendor: Dictionary, x: float) -> void:
	var kind := String(vendor.get("kind", "snacks"))
	var top := 0.935
	match kind:
		"drinks":
			var jar_cols := [Color("#B86B2E"), Color("#E7D8B0"), Color("#5A3822")]
			for i in range(3):
				var px: float = x - 0.55 + float(i) * 0.42
				_cyl(root, 0.13, 0.32, Vector3(px, top + 0.16, 0.22), jar_cols[i], 0.32)
				_cyl(root, 0.145, 0.04, Vector3(px, top + 0.34, 0.22), COL_DARK, 0.5)
				_box(root, Vector3(0.11, 0.09, 0.01), Vector3(px, top + 0.16, 0.355), COL_CREAM, 0.9)
			for i in range(3):
				_cyl(root, 0.08, 0.055, Vector3(x + 0.64, top + 0.03 + float(i) * 0.055, 0.26), COL_CREAM, 0.55)
		"snacks":
			var snack_cols := [Color("#D99B4A"), Color("#E8C45C"), Color("#8C5A32")]
			for i in range(3):
				var px: float = x - 0.55 + float(i) * 0.55
				_cyl(root, 0.235, 0.1, Vector3(px, top + 0.05, 0.22), COL_BASKET, 0.92)
				for j in range(3):
					_ball(root, 0.075, Vector3(px + (float(j) - 1.0) * 0.1, top + 0.15, 0.19 + float(j % 2) * 0.07), snack_cols[j], 0.82)
		"produce":
			for c in [-0.42, 0.42]:
				var px: float = x + float(c)
				_box(root, Vector3(0.68, 0.2, 0.5), Vector3(px, top + 0.1, 0.24), COL_WOOD, 0.9)
				for j in range(6):
					var gx: float = px - 0.21 + float(j % 3) * 0.21
					var gz: float = 0.14 + float(j / 3) * 0.19
					var fruit_cols := [Color("#D9853B"), Color("#7FAA4A"), Color("#C84B3C"), Color("#E3B23C"), Color("#8FB85A"), Color("#D46A3A")]
					_ball(root, 0.095, Vector3(gx, top + 0.24, gz), fruit_cols[j], 0.9)
		_:
			_cyl(root, 0.27, 0.3, Vector3(x - 0.38, top + 0.15, 0.24), COL_STEEL, 0.34)
			_cyl(root, 0.29, 0.04, Vector3(x - 0.38, top + 0.32, 0.24), COL_DARK, 0.42)
			_ball(root, 0.05, Vector3(x - 0.38, top + 0.37, 0.24), COL_WOOD_LIGHT)
			for i in range(3):
				_cyl(root, 0.16, 0.035, Vector3(x + 0.44, top + 0.02 + float(i) * 0.04, 0.26), COL_CREAM, 0.62)
			_box(root, Vector3(0.28, 0.05, 0.34), Vector3(x + 0.05, top + 0.03, 0.22), COL_DARK, 0.75)
			for j in range(3):
				_box(root, Vector3(0.035, 0.035, 0.34), Vector3(x - 0.23 + float(j) * 0.1, top + 0.08, 0.22), Color("#D8B37E"), 0.72)

static func _build_market_banner(root: Node3D) -> void:
	_box(root, Vector3(2.55, 0.42, 0.07), Vector3(0.0, 3.02, 0.08), COL_DARK, 0.86)
	_label(root, "PASAR PAGI", Vector3(0.0, 3.02, 0.15), 52, 0.0038, COL_GOLD)
	for i in range(10):
		var px: float = -4.4 + float(i) * 0.98
		var pennant := _box(root, Vector3(0.26, 0.26, 0.03), Vector3(px, 2.92, 0.68), [Color("#C94432"), COL_CREAM, Color("#3F7A4C"), COL_GOLD][i % 4], 0.86)
		pennant.rotation.z = PI * 0.25

static func _build_market_lights(root: Node3D) -> void:
	for x in [-2.4, 0.0, 2.4]:
		var light := OmniLight3D.new()
		light.position = Vector3(float(x), 2.35, 0.52)
		light.light_color = Color(1.0, 0.74, 0.42)
		light.light_energy = 0.22
		light.omni_range = 4.4
		light.omni_attenuation = 1.35
		light.name = "MarketWarmLight"
		root.add_child(light)
