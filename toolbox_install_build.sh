#!/bin/bash

CATKIN_WS=$HOME/ws/

# Install ROS1
sudo sh -c 'echo "deb http://packages.ros.org/ros/ubuntu $(lsb_release -sc) main" > /etc/apt/sources.list.d/ros-latest.list'
sudo apt-key adv --keyserver 'hkp://keyserver.ubuntu.com:80' --recv-key C1CF6E31E6BADE8868B172B4F42ED6FBAB17C654
sudo apt-get update
export ROS1_DISTRO=noetic # kinetic=16.04, melodic=18.04, noetic=20.04
sudo apt-get install ros-$ROS1_DISTRO-desktop-full
sudo apt-get install python3-catkin-tools python3-osrf-pycommon # ubuntu 20.04

source /opt/ros/$ROS_DISTRO/setup.bash            # Source ROS version="noetic" to use Catkin
mkdir -p $CATKIN_WS/src             # Make a new workspace and source space
cd $CATKIN_WS                             # Navigate to the workspace root

# Install dependens for kalibr https://github.com/ethz-asl/kalibr/wiki/installation
sudo apt-get install -y \
    git wget autoconf automake nano \
    libeigen3-dev libboost-all-dev libsuitesparse-dev \
    doxygen libopencv-dev \
    libpoco-dev libtbb-dev libblas-dev liblapack-dev libv4l-dev

# Ubuntu 20.04
sudo apt-get install -y python3-dev python3-pip python3-scipy \
python3-matplotlib ipython3 python3-wxgtk4.0 python3-tk python3-igraph python3-pyx

# Create workspace
mkdir -p $CATKIN_WS/src
cd $CATKIN_WS
export ROS1_DISTRO=noetic # kinetic=16.04, melodic=18.04, noetic=20.04
source /opt/ros/$ROS1_DISTRO/setup.bash
catkin init
catkin config --extend /opt/ros/$ROS1_DISTRO
catkin config --merge-devel # Necessary for catkin_tools >= 0.4.
catkin config --cmake-args -DCMAKE_BUILD_TYPE=Release

# Clone and build kalibr repo
git clone https://github.com/ethz-asl/kalibr.git $CATKIN_WS/src/kalibr
catkin build kalibr -j2 --mem-limit 70% -DCMAKE_BUILD_TYPE=Release 

sudo apt-get update && apt-get install -y \
git \
pip \
wget \
freeglut3-dev \
libglew-dev \
libyaml-cpp-dev \
python3-psutil \
python3-rosdep \
ros-$ROS_DISTRO-rviz \
ros-$ROS_DISTRO-image-transport \
ros-$ROS_DISTRO-image-transport-plugins 
sudo pip3 install -U catkin_tools
rosdep init
catkin init         # Initialize it with a hidden marker file


git clone https://github.com/JzHuai0108/kalibr.git ./src/kalibr
catkin build kalibr -j 1 --mem-limit 70%        # load and build kalibr tool




git clone https://github.com/ANYbotics/kindr.git ./src/kindr
git clone --recurse-submodules https://github.com/katafoxi/rovio2.git ./src/rovio
rosdep install --from-paths src --ignore-src -r -y