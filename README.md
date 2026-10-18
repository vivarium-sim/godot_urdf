# Godot URDF Addon

![](docs/icon.png)

URDF parser for Godot 4+ using the native XML-parser.

Based on Godot URDF by [@askarkg12](https://github.com/askarkg12), [BSD-3 license](https://github.com/askarkg12/godot_urdf/blob/main/LICENSE): https://github.com/askarkg12/godot_urdf/

Part of [Godot Robotics](https://codeberg.org/brean/godot_robotics)

## Features / Usage

Simply Drag-and-Drop URDF-files in your Godot scene, visuals and collisions will be generated automatically. Alternatively you can attach the urdf_loader.gd-script to a Node3D and the robots nodes will be created at its children, so you can easily modify/extend your robot.

This repository provides a controller for wheeled robots, you only need to configure the movement type (e.g. Differential drive) and the generated 6DOF-Joints of the wheels and can control the robot using the W A S D keys.

## Demos

You can see the addon in action in [this demo repository](https://github.com/brean/godot_urdf_demo) with turtlebot and Boston Dynamics Spot robot.

The plugin has also been tested with a modified version of the Unitree G1 Humanoid and additional Robots by the [DFKI Robotics Innovation Center](https://dfki.de/robotics). Additional Demos will be provided soon.

## Technical details

The collisions are represented as CollisionShape3D which are children of generated RigidBody3D, next to Hinges or 6DOFJoints. This flattens the XML structure, so we also provide a custom dock that shows the original structure as tree. Fixed frames will be grouped together so they can be moved together as one unit. There are different controller for controlling arms and mobile robots, take a look at the example projects.

## Screenshots / Examples

### Driving around

![Screenshot of Godot with the selected wheeled controller](docs/screenshot_turtlebot_control.png)
Fig. 1: [Turtlebot 3 Demo](https://codeberg.org/brean/godot_demo_turtlebot_3): Control the turtlebot 3 using the keyboard. Note that the original URDF for the Turtlebot 3 defines the caster wheel in the back as box, a sphere would be more realistic and (works better with Godots Jolt Physics).

### Importing a quadruped

![Screenshot of the Boston Dynamics Spot Robot loaded as urdf-scene in Godot](docs/screenshot_spot.png)
Fig 2: [Spot Demo](https://codeberg.org/brean/godot_demo_spot) The imported Spot Robot from Boston Dynamics (with custom configured collision meshes). Note that it is missing a controller so the robot will just collapse in on itself when you put it on any surface.

### Importing a humanoid

![The imported Unitree G1 Robot.](docs/screenshot_g1.png)
Fig 3: [G1 Demo](https://codeberg.org/brean/godot_demo_g1) The imported Unitree G1 Robot.

## Recommendation

Use this URDF-parser in combination with godot-stl-io by @onze, [MIT license](https://github.com/onze/godot-stl-io/blob/development/addons/stl-io/license.txt): https://github.com/onze/godot-stl-io/ to load URDFs that reference STL-files.
