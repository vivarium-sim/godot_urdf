# URDF Geometry, either a collider or a visual
class_name URDFGeometry
extends Resource

@export var name: String = ""
# All XYZ will be kept as is originally in URDF file
# Y and Z should be flipped when generating Nodes

# transform
@export var origin_xyz: Vector3
@export var origin_rpy: Vector3

@export var type: Type
# BOX
@export var size: Vector3
# SPHERE, CYLINDER
@export var radius: float
@export var length: float
# MESH
@export var mesh_path: String
@export var mesh_scale: Vector3 = Vector3.ONE

enum Type {BOX, MESH, CYLINDER, SPHERE}

func parse_collision(parser):
	self.name = parser.get_named_attribute_value_safe("name")

	if parser.is_empty():
		return
	while parser.read() == OK:
		var node_type = parser.get_node_type()
		if node_type == XMLParser.NODE_TEXT:
			continue
		var node_name = parser.get_node_name()
		if node_type == XMLParser.NODE_ELEMENT:
			match node_name:
				"origin":
					self.origin_xyz = XMLHelper.attr_to_vector3(parser, "xyz")
					self.origin_rpy = XMLHelper.attr_to_vector3(parser, "rpy")
				"geometry":
					parse_geometry(parser, self, false)
				_:
					push_error(
						"[URDF] Unsupported collider for Link: %s" % node_name)
					parser.skip_section()
		elif node_type == XMLParser.NODE_ELEMENT_END:
			if node_name == "collision":
				return
	return


static func parse_geometry(
		parser: XMLParser,
		target_object: Object,
		is_visual: bool) -> void:
	if parser.is_empty():
		return

	while parser.read() == OK:
		var node_type = parser.get_node_type()
		if node_type == XMLParser.NODE_TEXT: continue
		
		if node_type == XMLParser.NODE_ELEMENT:
			var node_name = parser.get_node_name()
			match node_name:
				"box":
					if is_visual: target_object.type = URDFVisual.Type.BOX
					else: target_object.type = URDFGeometry.Type.BOX
					
					var size = parser.get_named_attribute_value_safe("size")
					target_object.size = XMLHelper.attr_to_vector3(
						parser, "size", Vector3.ONE)
				"cylinder":
					if is_visual: target_object.type = URDFVisual.Type.CYLINDER
					else: target_object.type = URDFGeometry.Type.CYLINDER
					
					target_object.length = XMLHelper.attr_to_float(parser, "length")
					target_object.radius = XMLHelper.attr_to_float(parser, "radius")
				"sphere":
					if is_visual: target_object.type = URDFVisual.Type.SPHERE
					else: target_object.type = URDFGeometry.Type.SPHERE
					
					target_object.radius = XMLHelper.attr_to_float(parser,"radius")
				"mesh":
					if is_visual: target_object.type = URDFVisual.Type.MESH
					else: target_object.type = URDFGeometry.Type.MESH
					
					var filename = parser.get_named_attribute_value_safe("filename")
					target_object.mesh_path = filename
				_:
					push_error(
						"[URDF] Unsupported geometry for visual" +
						" in link properties: " + node_name)
					parser.skip_section()
		elif node_type == XMLParser.NODE_ELEMENT_END:
			if parser.get_node_name() == "geometry":
				return
