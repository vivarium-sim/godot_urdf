# v1.4
- keep lumped link frames addressable (for sensors)
- URDFGeometryFactory.create_visuals takes the robot materials
- We now support calculations inside the URDF xml-attributes (like "${pi/2}")
- Add passive joints
- Fix: (Static/Rigid)Bodies were named after their last fixed child link
- Fix: no warnings for missing lower/upper limits of continuous joints
- Fix: importer leaked the generated robot nodes
- Fix: URDFLimit and URDFDynamics as own classes.

# v1.3
- flatten structure for easier deployment and updating as submodule

# v1.2
- Bugfix: parse scale for meshes
- Bugfix: Unify position and rotation calculations for imported meshes.
- Use Color for colors instead of Vector4
- Unify code, move transformation calculations to urdf_transformations.gd and XML datatype handling to xml_helper.gd, material color parsing to urdf_material.gd
- add parse-function for all data classes

# v1.1
- Feature: Support for arms that are controlled by a P-Controller, its values are automatically applied through the kinematic chain (automatically set Control mode to Velcity if a continous joint is found, otherwise its position controlled).
- Architecture: Removed wheel controller (will move to godot_robot_controller, check out godot_robotics for a more complex robot simulation and visualiation framework)
- Bugfix: calculate transforms correctly (fixes #20)
- Bugfix: Group fixed joints to their dynamic parents

# v1.0
- Initial version, import URDF and control robot
