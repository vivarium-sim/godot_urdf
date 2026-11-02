class_name URDFPhysicsBody3D

static func create_root_link(
		body: PhysicsBody3D,
		link: URDFLink,
		robot_node: GodotURDFRobot,
		owner_node: Node3D,
		options: URDFOptions,
		source_path: String,
		offset: Transform3D = Transform3D.IDENTITY) -> void:
	body.name = link.name
	robot_node.add_child(body)
	body.owner = owner_node
	update_link(
		body, link, robot_node, owner_node, options, source_path, offset)

static func update_link(
		body: PhysicsBody3D,
		link: URDFLink,
		robot_node: GodotURDFRobot,
		owner_node: Node3D,
		options: URDFOptions,
		source_path: String,
		offset: Transform3D = Transform3D.IDENTITY) -> void:
	body.name = link.name
	add_link_shapes(
		body, link, robot_node.urdf_robot.materials, owner_node, options,
		source_path, offset)

# Adds collisions and visuals of `link` to `body`, `offset` is the link frame
# in the body frame. Also used for links lumped into another body.
static func add_link_shapes(
		body: PhysicsBody3D,
		link: URDFLink,
		materials: Dictionary[String, Color],
		owner_node: Node3D,
		options: URDFOptions,
		source_path: String,
		offset: Transform3D = Transform3D.IDENTITY) -> void:
	var has_collider := false
	for i in link.colliders.size():
		var col_data := link.colliders[i]
		var gen := URDFGeometryFactory.get_collision_callable(int(col_data.type))
		if not gen.is_valid():
			push_error("[URDF %s] Unknown collision type %s" % [link.name, col_data.type])
			continue
		has_collider = true
		var first := body.get_child_count()
		gen.call(body, owner_node, col_data, options, source_path, offset)
		URDFGeometryFactory.name_generated(body, first,
			URDFGeometryFactory.geometry_name(link, col_data, i, "collision"))

	if options.create_collider_from_visual and not has_collider:
		for i in link.visuals.size():
			var vis_data := link.visuals[i]
			var gen := URDFGeometryFactory.get_collision_callable(int(vis_data.type))
			if not gen.is_valid():
				push_error("[URDF %s] Unknown visual type %s" % [link.name, vis_data.type])
				continue
			var first := body.get_child_count()
			gen.call(body, owner_node, vis_data, options, source_path, offset)
			# Derived from the visual, so name it after the visual.
			URDFGeometryFactory.name_generated(body, first,
				URDFGeometryFactory.geometry_name(
					link, vis_data, i, "visual") + "_collision")

	URDFGeometryFactory.create_visuals(
		body, materials, owner_node, options, source_path, link, offset)