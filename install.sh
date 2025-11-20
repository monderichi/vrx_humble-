#!/bin/bash
# VRX Installation Script for ROS 2 Humble and Gazebo Garden

set -e

echo "=== VRX Installation Script ==="
echo "This script will install VRX with ROS 2 Humble and Gazebo Garden"
echo ""

# Check if running Ubuntu 22.04
if [ "$(lsb_release -sc)" != "jammy" ]; then
    echo "Warning: This script is designed for Ubuntu 22.04 (Jammy)"
    read -p "Continue anyway? (y/n) " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        exit 1
    fi
fi

# Create workspace
echo "Step 1: Creating workspace..."
mkdir -p ~/vrx_ws/src
cd ~/vrx_ws

# Clone VRX repository
echo "Step 2: Cloning VRX repository..."
if [ ! -d "src/vrx" ]; then
    git clone -b humble https://github.com/osrf/vrx.git src/vrx
else
    echo "VRX already cloned, skipping..."
fi

# Clone ros_gz repository
echo "Step 3: Cloning ros_gz repository..."
if [ ! -d "src/ros_gz" ]; then
    git clone -b humble https://github.com/gazebosim/ros_gz.git src/ros_gz
else
    echo "ros_gz already cloned, skipping..."
fi

# Install dependencies
echo "Step 4: Installing dependencies..."
export GZ_VERSION=garden
rosdep update
rosdep install --from-paths src --ignore-src -r -y

# Build workspace
echo "Step 5: Building workspace (this may take several minutes)..."
colcon build --merge-install

echo ""
echo "=== Installation Complete! ==="
echo ""
echo "Next steps:"
echo "1. Copy wamv_spawn.yaml: cp config/wamv_spawn.yaml ~/vrx_ws/src/vrx/vrx_gz/config/"
echo "2. Apply launch file fix (see README.md)"
echo "3. Rebuild: cd ~/vrx_ws && colcon build --merge-install"
echo "4. Launch: source ~/vrx_ws/install/setup.bash && ros2 launch vrx_gz vrx_environment.launch.py config_file:=\$(ros2 pkg prefix vrx_gz)/share/vrx_gz/config/wamv_spawn.yaml"
echo ""
