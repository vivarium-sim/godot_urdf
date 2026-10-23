extends Control

@export_node_path("GodotURDFRobot") var robot_path


func _ready() -> void:
	if robot_path == null:
		push_warning("Joint panel: robot path invalid")
		return
	var robot: GodotURDFRobot = get_node(robot_path)
	if robot == null or robot.urdf_robot == null:
		push_warning("Joint panel: invalid robot assigned")
		return

	var scroll: ScrollContainer = ScrollContainer.new()
	scroll.set_anchors_preset(Control.PRESET_TOP_LEFT)
	scroll.custom_minimum_size = Vector2(260, 400)
	add_child(scroll)

	var vbox: VBoxContainer = VBoxContainer.new()
	vbox.custom_minimum_size = Vector2(240, 0)
	scroll.add_child(vbox)

	for joint in robot.urdf_robot.joints:
		var hinge: URDFHingeJoint3D = _find_hinge(robot, joint.name)
		if hinge and hinge.control_mode == URDFHingeJoint3D.ControlMode.PASSIVE:
			continue
		if joint.type == "revolute" or joint.type == "prismatic":
			_add_position_slider(robot, vbox, joint)
		elif joint.type == "continuous":
			_add_velocity_slider(robot, vbox, joint)


func _add_position_slider(robot: GodotURDFRobot , parent: Node, joint: URDFJoint) -> void:
	var label: Label = Label.new()
	label.text = joint.name
	parent.add_child(label)

	var slider: HSlider = _joint_slider(joint, PI)
	slider.step = 0.01
	parent.add_child(slider)
	# Setting joint.value is all that's needed; the P controller does the work.
	slider.value_changed.connect(func(v: float): joint.value = v)


func _add_velocity_slider(robot: GodotURDFRobot, parent: Node, joint: URDFJoint) -> void:
	var label: Label = Label.new()
	# TODO: if another controller exists hide this one.
	label.text = joint.name + " (speed)"
	parent.add_child(label)

	var slider: HSlider = _joint_slider(joint, 10)
	slider.step = 0.1
	parent.add_child(slider)
	slider.value_changed.connect(func(velocity: float):
		var hinge: URDFHingeJoint3D = _find_hinge(robot, joint.name)
		if hinge:
			hinge.velocity_target = velocity)


func _joint_slider(joint: URDFJoint, default: float) -> HSlider:
	var slider: HSlider = HSlider.new()
	if joint.limit and joint.limit.upper > joint.limit.lower:
		slider.min_value = joint.limit.lower
		slider.max_value = joint.limit.upper
	else:
		slider.min_value = -default
		slider.max_value = default
	slider.value = joint.value
	return slider


func _find_hinge(robot: GodotURDFRobot, joint_name: String) -> URDFHingeJoint3D:
	for child in robot.get_children():
		if child is URDFHingeJoint3D and child.joint and child.joint.name == joint_name:
			return child
	return null
