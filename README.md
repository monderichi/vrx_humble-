# VRX ROS 2 Humble Setup

This repository contains setup instructions and configuration files for running the Virtual RobotX (VRX) simulation environment with ROS 2 Humble and Gazebo Garden.

## Overview

- **ROS Distribution**: ROS 2 Humble
- **Gazebo Version**: Gazebo Garden (version 7)
- **Platform**: Ubuntu 22.04
- **Robot**: WAM-V Unmanned Surface Vehicle (USV)

## Quick Start (Easiest Method)

For the fastest setup, use the automated script:

```bash
# Clone this repository
git clone https://github.com/monderichi/vrx_humble-.git
cd vrx_humble-

# Run the quick setup script (installs everything)
./quick_setup.sh
```

That's it! The script will:
- Create the workspace
- Clone VRX and ros_gz repositories
- Apply all necessary fixes
- Install dependencies
- Build everything

Skip to **"Running the Simulation"** section after the script completes.

---

## Manual Installation (Advanced)

If you prefer to set up manually or understand each step:

### Prerequisites

- Ubuntu 22.04
- ROS 2 Humble installed
- Gazebo Garden (gz-sim7) installed

## Installation

### 1. Create Workspace

```bash
mkdir -p ~/vrx_ws/src
cd ~/vrx_ws
```

### 2. Clone VRX Repository

```bash
git clone -b humble https://github.com/osrf/vrx.git src/vrx
```

### 3. Build ros_gz from Source (Important!)

The system's ROS-Gazebo bridge is built for Gazebo Fortress, but VRX requires Garden. Build `ros_gz` from source:

```bash
# Clone ros_gz humble branch
git clone -b humble https://github.com/gazebosim/ros_gz.git src/ros_gz

# Install dependencies (force Garden version)
export GZ_VERSION=garden
rosdep install --from-paths src --ignore-src -r -y

# Build workspace
colcon build --merge-install
```

### 4. Copy Configuration Files

Copy the `wamv_spawn.yaml` file from this repository to your VRX workspace:

```bash
cp config/wamv_spawn.yaml ~/vrx_ws/src/vrx/vrx_gz/config/
```

### 5. Apply Launch File Fix

The launch file needs to explicitly set Gazebo version 7. Edit `src/vrx/vrx_gz/src/vrx_gz/launch.py`:

Find the line (around line 146):
```python
launch_arguments={'gz_args': ' '.join(gz_args)}.items())
```

Change it to:
```python
launch_arguments={'gz_args': ' '.join(gz_args), 'gz_version': '7'}.items())
```

### 6. Rebuild

```bash
cd ~/vrx_ws
colcon build --merge-install
```

## Running the Simulation

### Launch with WAM-V

```bash
source ~/vrx_ws/install/setup.bash
ros2 launch vrx_gz vrx_environment.launch.py config_file:=$(ros2 pkg prefix vrx_gz)/share/vrx_gz/config/wamv_spawn.yaml
```

This will open Gazebo with the Sydney Regatta world and spawn the WAM-V boat.

## Teleoperation

### Direct Thruster Control

In a new terminal:

```bash
source ~/vrx_ws/install/setup.bash

# Move forward (both thrusters)
ros2 topic pub /wamv/thrusters/left/thrust std_msgs/msg/Float64 "data: 100.0"
ros2 topic pub /wamv/thrusters/right/thrust std_msgs/msg/Float64 "data: 100.0"
```

### Joystick Control

If you have a game controller:

```bash
source ~/vrx_ws/install/setup.bash
ros2 launch vrx_gz usv_joy_teleop.py
```

## Visualization

### RViz

View sensor data in RViz:

```bash
source ~/vrx_ws/install/setup.bash
rviz2 -d $(ros2 pkg prefix vrx_gazebo)/share/vrx_gazebo/config/rviz_vrx_final.rviz
```

### Available Sensors

- **Cameras**: 3 cameras (front left, front right, middle right)
  - Topics: `/wamv/sensors/cameras/*/image_raw`
- **Lidar**: 2D laser scan and 3D point cloud
  - Topics: `/wamv/sensors/lidars/lidar_wamv_sensor/scan`
- **GPS**: `/wamv/sensors/gps/gps/fix`
- **IMU**: `/wamv/sensors/imu/imu/data`

## Troubleshooting

### Empty Model / Invisible Boat

**Problem**: The simulation launches but the WAM-V is not visible.

**Cause**: Missing `config_file` argument or `ros_gz` version mismatch.

**Solution**:
1. Always launch with the `config_file` argument (see "Running the Simulation" above)
2. Ensure `ros_gz` was built from source against Gazebo Garden

### Plugin Loading Failures

**Problem**: Segmentation fault or plugins fail to load.

**Cause**: Gazebo version mismatch between build and runtime.

**Solution**: 
1. Verify Gazebo Garden is installed: `gz sim --versions` should show `7.x.x`
2. Ensure the launch file explicitly sets `gz_version='7'` (see Installation step 5)
3. Rebuild `ros_gz` from source with `export GZ_VERSION=garden`

## Resources

- [VRX Wiki](https://github.com/osrf/vrx/wiki)
- [VRX GitHub Repository](https://github.com/osrf/vrx)
- [Gazebo Garden Documentation](https://gazebosim.org/docs/garden)
- [ROS 2 Humble Documentation](https://docs.ros.org/en/humble/)

## Contributing

This setup guide was created to help new users get started with VRX on ROS 2 Humble. Feel free to submit issues or improvements!

## License

This setup guide follows the same Apache 2.0 license as the VRX project.
