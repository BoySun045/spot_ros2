#!/bin/bash
SESSION="spot_ros2"
DIR="$(cd "$(dirname "$0")" && pwd)"

# Kill existing session if any
tmux kill-session -t "$SESSION" 2>/dev/null

# Single window with two panes
tmux new-session -d -s "$SESSION" -c "$DIR"

# Top pane: run the driver (named so we can exec into it)
tmux send-keys "docker compose run --rm --name spot-driver spot-ros2-driver-dev" Enter

# Bottom pane: exec into the same container for debugging
tmux split-window -v -t "$SESSION" -c "$DIR"
tmux send-keys "echo 'Waiting for driver container to start...' && sleep 5 && docker exec -it spot-driver bash -c 'source /opt/ros/humble/setup.bash && source /ros_ws/install/setup.bash && export ROS_DOMAIN_ID=\${ROS_DOMAIN_ID:-1} && bash'" Enter

# Attach
tmux attach -t "$SESSION"
