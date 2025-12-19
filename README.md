# Dev container for FAST LIO development with Livox lidars
This repo must be used for development purposes only.
### How to use it
Clone this repo and all its submodules:
```bash
git clone git@github.com:MAVTech-srl/fast-lio-slam-ros2.git ./fast-lio
cd fast-lio
git submodule update --init --recursive
```
### Start developing
Open the folder in VS Code using the *Dev Containers* extension. It will build the container using the Dockerfile in the root folder.

List of submodules:
- fast-lio: contains the SLAM algorithm. Forked from [this repo](https://github.com/Ericsii/FAST_LIO_ROS2).
- livox_avia_ros2_driver: contains the ROS2 wrapper for the Livox Avia (which is old generation) and *livox_interfaces*, which is the definition of the custom ROS2 messages used by Livox.
- livox_ros_driver2: ROS2 wrapper for new-generation Livox Lidars (e.g.: MID360). It depends on *livox_interfaces* for custom message definitions.
- mavlink: mavlink ROS2 package
- slam_tools: tools for saving SLAM map in different formats and extensions.
- mavros, perception_pcl, geographic_info, diagnostics: needed dependencies required by the other packages.

You need to ```colcon build``` the ROS2 workspace once you are in the container. You can do that using the provided tasks in the ```.vscode``` folder.
### How to debug/valgrind using tasks
Debugging ROS2 C++ nodes is not as straightforward as a plain C++ code. To start a debugging session, run the *ROS2 pre-debug* task corresponding to the Lidar you are using. It will build the packages in DEBUG mode and start a ```gdbserver``` instance to attach to. Once ```gdbserver``` is listening, start debugging using the "Launch single ROS2 node" configuration. You can change the debugged program directly inside the ```launch.json``` file. Note that the *ROS2 pre-debug* task only builds the *fast-lio* package! To change this behavior, modify ```ROS2_node_pre_debug_mid360.sh``` or ```ROS2_node_pre_debug_avia.sh``` to include the desired packages.

To use Valgrind (e.g.: to perform a mem-check), use the *ROS2 node valgrind* task.
### How to deploy
The Dockerfile responsible for creating the container(s) to be deployed are available in this [repo](https://github.com/MAVTech-srl/slam-ros2). Follow instructions there.