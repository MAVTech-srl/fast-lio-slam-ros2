#!/bin/bash
source /opt/ros/humble/install/setup.bash
colcon build --packages-select slam_tools --event-handlers console_direct+ --cmake-args -DCMAKE_BUILD_TYPE=Debug -DCMAKE_EXPORT_COMPILE_COMMANDS=ON
source install/local_setup.bash

ros2 run --prefix 'gdbserver localhost:3000' slam_tools pointcloud2las