# v1.2
- Bugfix: parse scale for meshes
- Bugfix: Unify position and rotation calculations for imported meshes.

# v1.1
- Feature: Support for arms that are controlled by a P-Controller, its values are automatically applied through the kinematic chain (automatically set Control mode to Velcity if a continous joint is found, otherwise its position controlled).
- Architecture: Removed wheel controller (will move to godot_robot_controller, check out godot_robotics for a more complex robot simulation and visualiation framework)
- Bugfix: calculate transforms correctly (fixes #20)
- Bugfix: Group fixed joints to their dynamic parents

# v1.0
- Initial version, import URDF and control robot
