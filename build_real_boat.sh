#!/usr/bin/env bash
# Rebuild the Nav2/MPC integration without reusing caches copied from another PC.
set -e
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SCRIPT_DIR"
source /opt/ros/jazzy/setup.bash
CMAKE_BUILD_PARALLEL_LEVEL=1 MAKEFLAGS=-j1 colcon --log-base log/real_boat_lio build \
    --base-paths src --packages-select point_lio \
    --symlink-install --executor sequential --parallel-workers 1 \
    --cmake-args -DBUILD_TESTING=ON
for build_dep in point_lio usv_cloud_filter my_gps_driver; do
    source "$SCRIPT_DIR/install/$build_dep/share/$build_dep/local_setup.bash"
done
colcon --log-base log/mpc_nav2 build \
    --base-paths USV_MCP/usv_mpc_ws/src \
    --build-base USV_MCP/usv_mpc_ws/build/nav2_integration \
    --install-base USV_MCP/usv_mpc_ws/install/nav2_integration \
    --symlink-install --executor sequential \
    --cmake-args -DCMAKE_BUILD_TYPE=Release
source USV_MCP/usv_mpc_ws/install/nav2_integration/local_setup.bash
colcon --log-base log/real_boat_integration build \
    --base-paths src \
    --packages-select unitree_lidar_ros2 usv_navigation usv_localization my_mapping_launcher \
    --build-base build/real_boat_integration \
    --install-base install/real_boat_integration \
    --symlink-install --executor sequential
