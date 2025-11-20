#!/bin/bash
# Quick setup script for VRX ROS 2 Humble

set -e

echo "=== VRX Quick Setup Script ==="
echo ""

# Check workspace
if [ ! -d "$HOME/vrx_ws" ]; then
    echo "Creating workspace..."
    mkdir -p ~/vrx_ws/src
fi

cd ~/vrx_ws

# Clone repositories if not present
if [ ! -d "src/vrx" ]; then
    echo "Cloning VRX repository..."
    git clone -b humble https://github.com/osrf/vrx.git src/vrx
fi

if [ ! -d "src/ros_gz" ]; then
    echo "Cloning ros_gz repository..."
    git clone -b humble https://github.com/gazebosim/ros_gz.git src/ros_gz
fi

# Apply configuration files
echo "Copying wamv_spawn.yaml..."
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
cp "$SCRIPT_DIR/config/wamv_spawn.yaml" src/vrx/vrx_gz/config/

# Apply patch
echo "Applying Gazebo version fix..."
if [ -f "$SCRIPT_DIR/patches/launch_gz_version.patch" ]; then
    cd ~/vrx_ws
    patch -p0 < "$SCRIPT_DIR/patches/launch_gz_version.patch" || echo "Patch may already be applied"
fi

# Install dependencies
echo "Installing dependencies..."
export GZ_VERSION=garden
rosdep update
rosdep install --from-paths src --ignore-src -r -y

# Build
echo "Building workspace (this may take 5-10 minutes)..."
cd ~/vrx_ws
colcon build --merge-install

echo ""
echo "=== Setup Complete! ==="
echo ""
echo "To launch VRX:"
echo "  source ~/vrx_ws/install/setup.bash"
echo "  ros2 launch vrx_gz vrx_environment.launch.py config_file:=\$(ros2 pkg prefix vrx_gz)/share/vrx_gz/config/wamv_spawn.yaml"
echo ""
