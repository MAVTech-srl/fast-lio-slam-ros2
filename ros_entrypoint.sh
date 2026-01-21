#!/bin/sh

# # setup ros2 environment
# source /opt/ros/"$ROS_DISTRO"/install/setup.bash --
# source /home/$(whoami)/ws/install/local_setup.bash --

# add sourcing to .bashrc
# echo "source '/opt/ros/$ROS_DISTRO/setup.bash'" >> ~/.bashrc
echo "source '/opt/ros/$ROS_DISTRO/install/setup.bash'" >> ~/.bashrc
# echo "source '/home/$(whoami)/ws/install/local_setup.bash'" >> ~/.bashrc
# echo "source '/home/developer/MAVtech/ros_ws/install/local_setup.bash'" >> ~/.bashrc

# ros2 launch livox_ros_driver2 msg_MID360_launch.py 
# ros2 launch fast_lio mapping.launch.py config_file:=mid360.yaml
# ros2 launch slam.launch.py

exec "$@"
