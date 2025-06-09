ARG BASE_IMAGE=dustynv/ros:humble-desktop-l4t-r36.4.0
FROM $BASE_IMAGE AS slam

# To avoid waiting for input during package installation
ENV DEBIAN_FRONTEND=noninteractive
ENV DISPLAY=:1

RUN apt-get update \
    && apt-get install -y --no-install-recommends \	
    wget

ARG USERNAME=rosdev
ARG USER_UID=1000
ARG USER_GID=$USER_UID

# # Delete user if it exists in container (e.g Ubuntu Noble: ubuntu)
RUN if id -u $USER_UID ; then userdel `id -un $USER_UID` ; fi

# # Create the user
RUN groupadd --gid $USER_GID $USERNAME \
    && useradd --uid $USER_UID --gid $USER_GID -m $USERNAME 

RUN apt-get remove -y libpcl-*

RUN apt-get install -y \
            git \
            python3-pip \
            nano \
            software-properties-common \
            wget \
            python3-colcon-common-extensions \
            pkg-config \
            libnanoflann-dev \
	        mpich openmpi-bin openmpi-common openmpi-doc libopenmpi-dev
# Install Livox SDK
WORKDIR /usr/src
RUN git clone https://github.com/Livox-SDK/Livox-SDK2.git \
    && cd ./Livox-SDK2/ \
    && mkdir build \
    && cd build \
    && cmake .. && make -j8 \
    && make install

# Install PCL
RUN wget https://github.com/PointCloudLibrary/pcl/archive/refs/tags/pcl-1.14.1.tar.gz -O pcl.tar.gz \
    && mkdir pcl_source \
    && tar -xvf pcl.tar.gz -C pcl_source --strip-components=1 \
    && rm pcl.tar.gz \
    && cd pcl_source \
    && mkdir build && cd build \
    && cmake -DCMAKE_BUILD_TYPE=Release -DBUILD_GPU=ON .. \
    && sudo make -j8 install

RUN git clone https://github.com/shenxw0127/Livox-SDK-24.04.git ./Livox-SDK \
    && cd Livox-SDK \
    && git checkout 36207aaa9f1faa6eb9113138732490587fce6367 \
    && cd build && cmake .. \
    && make -j4 \
    && make install


# WORKDIR /home/${USERNAME}/ws
# RUN rm -rf /var/lib/apt/lists/* \
# 	&& apt-get update
# # Install pcl_ros package
# RUN mkdir -p src
# ENV ROS_PACKAGE_PATH=/opt/ros/humble
# RUN rosinstall_generator --upstream-development --format repos --debug --verbose --deps --rosdistro humble perception_pcl \
# 	--exclude \
# 	RPP \
# 	> ros2.pcl.repos

# RUN cat ros2.pcl.repos
# RUN vcs import --debug src < ros2.pcl.repos

# # Install Livox ROS2 driver
# RUN git clone https://github.com/Livox-SDK/livox_ros_driver2.git src/livox_ros_driver2

# COPY ./MID360_config.json /home/${USERNAME}/ws/src/livox_ros_driver2/config/MID360_config.json
# COPY ./msg_MID360_launch.py /home/${USERNAME}/ws/src/livox_ros_driver2/launch_ROS2/msg_MID360_launch.py

# RUN source /opt/ros/humble/install/setup.bash && cd src/livox_ros_driver2 && ./build.sh humble
# # RUN . install/setup.sh && . install/local_setup.sh

# # Install FAST LIO
# ENV SKIP_KEYS="libopencv-dev libopencv-contrib-dev libopencv-imgproc-dev python-opencv python3-opencv opencv opencv-contrib pcl libpcl libpcl-all libpcl-all-dev libg2o \
# 	libopencv-viz-dev cv_bridge cv-bridge realsense2_camera velodyne libpointmatcher \
# 	pcl_ros pcl_conversions rtabmap_ros rtabmap gtsam libnabo gazebo_ros_pkgs grid_map grid_map_ros \
# 	libpcl-apps libpcl-common libpcl-features libpcl-filters libpcl-io libpcl-kdtree libpcl-keypoints libpcl-ml libpcl-octree \
# 	libpcl-outofcore libpcl-people libpcl-recognition libpcl-registration libpcl-sample-consensus libpcl-search libpcl-segmentation \
# 	libpcl-stereo libpcl-surface libpcl-tracking libpcl-visualization"
# RUN apt-get update
# RUN git clone https://github.com/Ericsii/FAST_LIO.git src/fast-lio --recursive \
#     && source /opt/ros/humble/install/setup.bash \
#     && rosdep update && rosdep install --from-paths src --ignore-src -y --skip-keys "${SKIP_KEYS}"\
#     && source install/setup.bash && source install/local_setup.bash \
#     && export PCL_ROOT=/usr/local \
#     && colcon build --symlink-install --packages-skip livox_ros_driver2 --cmake-args -DPCL_ROOT=/usr/local

ENV SHELL="/bin/bash"
# ENV QT_DEBUG_PLUGIN=ON

# [Optional] Set the default user. Omit if you want to keep the default as root.
USER $USERNAME
COPY ./ros_entrypoint.sh /
# COPY ./slam.launch.py /home/${USERNAME}/ws
# RUN chmod +x /ros_entrypoint.sh && . /ros_entrypoint.sh
ENTRYPOINT [ "/bin/bash", "/ros_entrypoint.sh" ]
CMD ["bash"]
