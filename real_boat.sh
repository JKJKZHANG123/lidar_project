#!/usr/bin/env bash
# Start real sensors, localization, Nav2, MAVROS and MPC (no Gazebo/VRX).
set -e
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source /opt/ros/jazzy/setup.bash
source "$SCRIPT_DIR/install/setup.bash"
source "$SCRIPT_DIR/USV_MCP/usv_mpc_ws/install/nav2_integration/setup.bash"
source "$SCRIPT_DIR/install/real_boat_integration/setup.bash"
exec ros2 launch my_mapping_launcher real_boat_system.launch.py "$@"
