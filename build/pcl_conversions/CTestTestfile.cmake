# CMake generated Testfile for 
# Source directory: /workspaces/fast_lio_ros2/src/pcl_perception/pcl_conversions
# Build directory: /workspaces/fast_lio_ros2/build/pcl_conversions
# 
# This file includes the relevant testing commands required for 
# testing this directory and lists subdirectories to be tested as well.
add_test(pcl_conversions-test "/usr/local/bin/python3" "-u" "/opt/ros/humble/install/share/ament_cmake_test/cmake/run_test.py" "/workspaces/fast_lio_ros2/build/pcl_conversions/test_results/pcl_conversions/pcl_conversions-test.gtest.xml" "--package-name" "pcl_conversions" "--output-file" "/workspaces/fast_lio_ros2/build/pcl_conversions/ament_cmake_gtest/pcl_conversions-test.txt" "--command" "/workspaces/fast_lio_ros2/build/pcl_conversions/pcl_conversions-test" "--gtest_output=xml:/workspaces/fast_lio_ros2/build/pcl_conversions/test_results/pcl_conversions/pcl_conversions-test.gtest.xml")
set_tests_properties(pcl_conversions-test PROPERTIES  LABELS "gtest" REQUIRED_FILES "/workspaces/fast_lio_ros2/build/pcl_conversions/pcl_conversions-test" TIMEOUT "60" WORKING_DIRECTORY "/workspaces/fast_lio_ros2/build/pcl_conversions" _BACKTRACE_TRIPLES "/opt/ros/humble/install/share/ament_cmake_test/cmake/ament_add_test.cmake;125;add_test;/opt/ros/humble/install/share/ament_cmake_gtest/cmake/ament_add_gtest_test.cmake;86;ament_add_test;/opt/ros/humble/install/share/ament_cmake_gtest/cmake/ament_add_gtest.cmake;93;ament_add_gtest_test;/workspaces/fast_lio_ros2/src/pcl_perception/pcl_conversions/CMakeLists.txt;44;ament_add_gtest;/workspaces/fast_lio_ros2/src/pcl_perception/pcl_conversions/CMakeLists.txt;0;")
subdirs("gtest")
