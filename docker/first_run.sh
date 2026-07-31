#!/bin/bash

echo "rosdep init"
rosdep init
rosdep update 

echo "Updating"
apt update > /dev/null

echo "rosdep install --from-paths src --ignore-src -y -r"
rosdep install --from-paths src --ignore-src -y -r > /dev/null 

echo "colcon build ..."
colcon build --symlink-install> /dev/null

echo "source install/setup.bash ..."
source install/setup.bash > /dev/null

echo "Setup ready!"