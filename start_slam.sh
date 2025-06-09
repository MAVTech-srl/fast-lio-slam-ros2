#!/bin/bash
source install/local_setup.bash
# sigterm_timout is needed since we need to wait for the mesh creation
ros2 launch src/slam_tools/launch/slam_avia.launch.py sigterm_timeout:=300