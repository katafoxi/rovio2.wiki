install [ROS](https://wiki.ros.org/Documentation) and [catkin](https://catkin-tools.readthedocs.io/en/latest/quick_start.html)

* create and initializing a [new catkin workspace](https://catkin-tools.readthedocs.io/en/latest/quick_start.html#initializing-a-new-workspace)
```
source /opt/ros/noetic/setup.bash            # Source ROS version="noetic" to use Catkin
mkdir -p /opt/ros/overlay_ws/src             # Make a new workspace and source space
cd ~/overlay_ws/                             # Navigate to the workspace root
catkin init                                  # Initialize it with a hidden marker file
```
* install [kindr](https://github.com/ethz-asl/kindr) to /src directory of your workspace
```
git clone https://github.com/ANYbotics/kindr.git ./src/kindr
```
* install rovio2 + lightweight_filtering (as submodule)  package to /src directroy of your workspace
```
git clone --recurse-submodules https://github.com/katafoxi/rovio2.git ./src/rovio
```