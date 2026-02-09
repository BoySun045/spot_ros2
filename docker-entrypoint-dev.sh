#!/bin/bash
set -e

# Reinstall local spot_wrapper in editable mode (--no-deps since deps already installed in image)
echo "[dev] Installing local spot_wrapper in editable mode..."
pip install --no-deps -e /ros_ws/src/spot_wrapper 2>&1 | tail -1

# Source ROS 2 and the colcon workspace
source /opt/ros/humble/setup.bash
source /ros_ws/install/setup.bash

echo "[dev] Workspace ready. Executing: $@"
exec "$@"
