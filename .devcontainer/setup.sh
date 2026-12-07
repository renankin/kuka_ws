#!/usr/bin/env bash
cd /workspaces/kuka_ws/src

git clone --recurse-submodules https://github.com/kroshu/kuka_drivers.git
vcs import --recursive < kuka_drivers/upstream.repos

git clone https://github.com/kroshu/examples.git

apt-get update
rosdep update
rosdep install --from-paths . --ignore-src --rosdistro "$ROS_DISTRO" -y