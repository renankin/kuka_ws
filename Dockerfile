FROM ros:jazzy-ros-base

RUN apt-get update && apt-get upgrade -y

RUN apt install -y ros-jazzy-desktop

WORKDIR /root/ros2_ws/src
RUN git clone --recurse-submodules https://github.com/kroshu/kuka_drivers.git
RUN vcs import --recursive < kuka_drivers/upstream.repos

WORKDIR /root/ros2_ws
RUN rosdep update
RUN rosdep install --from-paths . --ignore-src --rosdistro $ROS_DISTRO -y

RUN . /opt/ros/jazzy/setup.sh && colcon build