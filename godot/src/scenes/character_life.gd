class_name ArtCharacterLife
extends Node3D

# Additive, post-animation character life for the shared MakeHuman-style rigs.
# The built-in LookAtModifier3D nodes are children of the Skeleton3D so they
# evaluate after every Idle/Talk/Walk clip; no original animation is replaced.
const NECK_BONE := "neck_01"
const HEAD_BONE := "head"
const NECK_YAW_DEG := 12.0
const NECK_PITCH_DEG := 6.0
const HEAD_YAW_DEG := 34.0
const HEAD_PITCH_DEG := 20.0
const LOOK_DURATION := 0.26
const EYE_FALLBACK_OFFSET := Vector3(0.0, 0.08, 0.10)

var _skeleton: Skeleton3D
var _eye_target: Marker3D
var _target_eye: Node3D
var _neck_look: LookAtModifier3D
var _head_look: LookAtModifier3D

static func attach_to(model_root: Node3D) -> ArtCharacterLife:
	if model_root == null:
		return null
	var skeleton := _find_skeleton(model_root)
	if skeleton == null:
		return null
	var life := ArtCharacterLife.new()
	life.name = "ARTCharacterLife"
	life._skeleton = skeleton
	model_root.add_child(life)
	return life

static func _find_skeleton(node: Node) -> Skeleton3D:
	if node is Skeleton3D:
		return node as Skeleton3D
	for child in node.get_children():
		var found := _find_skeleton(child)
		if found != null:
			return found
	return null

func _ready() -> void:
	_build()

func _build() -> void:
	if _neck_look != null:
		return
	if _skeleton == null or not is_instance_valid(_skeleton):
		_skeleton = _find_skeleton(get_parent())
	if _skeleton == null:
		return
	var head_idx := _skeleton.find_bone(HEAD_BONE)
	if head_idx < 0:
		return
	var neck_idx := _skeleton.find_bone(NECK_BONE)
	_eye_target = Marker3D.new()
	_eye_target.name = "ARTEyeTarget"
	_eye_target.position = _find_eye_position_in_skeleton(head_idx)
	_skeleton.add_child(_eye_target)
	if neck_idx >= 0:
		_neck_look = _make_look_modifier(NECK_BONE, NECK_YAW_DEG, NECK_PITCH_DEG)
		_skeleton.add_child(_neck_look)
	_head_look = _make_look_modifier(HEAD_BONE, HEAD_YAW_DEG, HEAD_PITCH_DEG)
	_skeleton.add_child(_head_look)
	_apply_target()

func _make_look_modifier(bone_name: String, yaw_limit_deg: float, pitch_limit_deg: float) -> LookAtModifier3D:
	var look := LookAtModifier3D.new()
	look.name = "ARTLookAt_" + bone_name
	look.bone_name = bone_name
	look.forward_axis = SkeletonModifier3D.BONE_AXIS_PLUS_Z
	look.primary_rotation_axis = Vector3.AXIS_Y
	look.use_secondary_rotation = true
	look.relative = true
	look.duration = LOOK_DURATION
	look.transition_type = Tween.TRANS_SINE
	look.ease_type = Tween.EASE_IN_OUT
	look.use_angle_limitation = true
	look.symmetry_limitation = true
	look.primary_limit_angle = deg_to_rad(yaw_limit_deg)
	look.secondary_limit_angle = deg_to_rad(pitch_limit_deg)
	look.origin_safe_margin = 0.18
	return look

func _find_eye_position_in_skeleton(head_idx: int) -> Vector3:
	# The character meshes expose the two irises as an "iris" surface. Their
	# average position is the midpoint between the eyes at rest, which is a
	# stable eye-line target even while the head bone is moving.
	var total := Vector3.ZERO
	var count := 0
	var root := _skeleton.get_parent()
	if root != null:
		var meshes: Array = []
		_collect_meshes(root, meshes)
		for raw_mesh in meshes:
			var mesh_instance := raw_mesh as MeshInstance3D
			if mesh_instance == null or mesh_instance.mesh == null or mesh_instance.mesh.get_surface_count() == 0:
				continue
			for surface in range(mesh_instance.mesh.get_surface_count()):
				var material := mesh_instance.get_active_material(surface)
				if material == null or not ("iris" in material.resource_name.to_lower()):
					continue
				var arrays := mesh_instance.mesh.surface_get_arrays(surface)
				if arrays.is_empty():
					continue
				var vertices: Variant = arrays[Mesh.ARRAY_VERTEX]
				if not (vertices is PackedVector3Array):
					continue
				for vertex in (vertices as PackedVector3Array):
					total += mesh_instance.global_transform * vertex
					count += 1
	if count > 0:
		return _skeleton.global_transform.affine_inverse() * (total / float(count))
	return _skeleton.get_bone_global_rest(head_idx).origin + EYE_FALLBACK_OFFSET

func _collect_meshes(node: Node, out: Array) -> void:
	if node is MeshInstance3D:
		out.append(node)
	for child in node.get_children():
		_collect_meshes(child, out)

func get_eye_target() -> Node3D:
	if _eye_target == null:
		_build()
	return _eye_target

func look_at_eye(eye: Node3D) -> void:
	if eye != null and (not is_instance_valid(eye) or not eye.is_inside_tree()):
		eye = null
	if eye == _target_eye:
		return
	_target_eye = eye
	_apply_target()

func clear_look_target() -> void:
	look_at_eye(null)

func has_look_target() -> bool:
	return _target_eye != null and is_instance_valid(_target_eye)

func has_look_rig() -> bool:
	return _head_look != null and _neck_look != null and _eye_target != null

func _apply_target() -> void:
	if _neck_look == null or _head_look == null:
		return
	var path := NodePath("")
	if _target_eye != null and is_instance_valid(_target_eye) and _target_eye.is_inside_tree():
		path = _head_look.get_path_to(_target_eye)
	_neck_look.target_node = path
	_head_look.target_node = path
