class_name URDFUtils

const URDF_TO_GODOT = Basis(
	Vector3(0, 0, -1), # URDF X is Godot -Z
	Vector3(-1, 0, 0), # URDF Y is Godot -X
	Vector3(0, 1, 0)   # URDF Z is Godot Y
)

# Used for meshes where the importer for Godot already applied a Z-up to Y-up 
# conversion, but the forward axis (+X) still needs to be aligned to Godot (-Z).
# ( same as rotate_y(PI / 2) )
const IMPORTED_TO_GODOT = Basis(
	Vector3(0, 0, -1), # Map X-forward to -Z-forward
	Vector3(0, 1, 0),  # Keep Y-up as is
	Vector3(1, 0, 0)   # Map Z to X
)


const GODOT_TO_URDF = Basis(
	Vector3(0, -1, 0),
	Vector3(0, 0, 1),
	Vector3(-1, 0, 0)
)

static func parse_xyz(xyz: String) -> Vector3:
	var xyz_split = xyz.split(" ", false)
	if xyz.is_empty() or xyz_split.size() < 3:
		push_error("[URDF] not enough values for XYZ!")
		return Vector3.ZERO
	return Vector3(
		float(xyz_split[0]),
		float(xyz_split[1]),
		float(xyz_split[2]))

static func parse_rpy(rpy: String) -> Vector3:
	if rpy.is_empty():
		return Vector3.ZERO
	var rpy_split = rpy.split(" ", false)
	if rpy_split.size() < 3:
		# throw error?
		push_error("not enough values for RPY: " + rpy)
		return Vector3.ZERO
	return Vector3(
		float(rpy_split[0]),
		float(rpy_split[1]),
		float(rpy_split[2]))

static func xyz_rpy_to_transform3d(xyz: Vector3, rpy: Vector3) -> Transform3D:
	var urdf_basis = Basis.from_euler(rpy, EULER_ORDER_ZYX)
	return Transform3D(urdf_basis, xyz)

static func godot_xyz_rpy(xyz: Vector3, rpy: Vector3) -> Transform3D:
	return godot_transform3d(xyz_rpy_to_transform3d(xyz, rpy))

static func godot_transform3d(urdf_transform: Transform3D) -> Transform3D:
	var godot_origin = URDF_TO_GODOT * urdf_transform.origin
	var godot_basis = URDF_TO_GODOT * urdf_transform.basis * GODOT_TO_URDF
	return Transform3D(godot_basis, godot_origin)

static func convert_axis(urdf_axis: Vector3) -> Vector3:
	# Convert axis from URDF to godot coordinate system.
	return URDF_TO_GODOT * urdf_axis


static func signed_angle_about(delta_basis: Basis, axis: Vector3) -> float:
	# Calculate the signed rotation angle of `delta_basis` about `axis`
	# (right hand rule), in (-PI, PI].
	var quat: Quaternion = delta_basis.get_rotation_quaternion()
	if quat.w < 0.0:
		quat = Quaternion(-quat.x, -quat.y, -quat.z, -quat.w)
	var v: Vector3 = Vector3(quat.x, quat.y, quat.z)
	var angle: float= 2.0 * acos(clampf(quat.w, -1.0, 1.0))
	if v.length_squared() < 1e-12:
		return 0.0
	return angle * signf(v.dot(axis))