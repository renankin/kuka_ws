FROM ros:jazzy-ros-base

RUN apt-get update && apt-get upgrade -y

RUN apt install -y ros-jazzy-desktop

RUN mkdir -p ~/ros2_ws/src

RUN cd ~/ros2_ws/src
RUN git clone https://github.com/kroshu/kuka_drivers.git
RUN vcs import < kuka_drivers/upstream.repos

RUN cd ~/ros2_ws
RUN rosdep update
RUN rosdep install --from-paths . --ignore-src --rosdistro $ROS_DISTRO -y

RUN colcon build