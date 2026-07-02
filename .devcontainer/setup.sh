#!/bin/bash
set -e

echo "=== Configuring ROS 2 Environment ==="

# Safely source ROS 2 Rolling if not already present
if ! grep -q "source /opt/ros/rolling/setup.bash" ~/.bashrc; then
    echo "source /opt/ros/rolling/setup.bash" >> ~/.bashrc
    echo "Added ROS 2 sourcing to .bashrc"
fi

# Safely set FastRTPS as the default RMW implementation
if ! grep -q "export RMW_IMPLEMENTATION=rmw_fastrtps_cpp" ~/.bashrc; then
    echo "export RMW_IMPLEMENTATION=rmw_fastrtps_cpp" >> ~/.bashrc
    echo "Set RMW_IMPLEMENTATION to FastRTPS in .bashrc"
fi

echo "=== Installing Custom Dependencies ==="

# Put any apt or pip packages you want here
sudo apt-get install -y net-tools   
sudo apt-get install -y iputils-ping
sudo apt-get install -y wget
sudo apt-get install -y git


echo "=== Setup Complete! ==="