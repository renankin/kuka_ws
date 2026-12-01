FROM ros:jazzy-ros-base

RUN apt-get update && apt-get upgrade -y

RUN apt-get install -y ros-jazzy-desktop

# Install noVNC
RUN apt-get install -y tigervnc-standalone-server novnc websockify openbox supervisor xterm
ENV DISPLAY=:1
ENV LIBGL_ALWAYS_SOFTWARE=1
COPY supervisord.conf /etc/supervisor/conf.d/desktop.conf
CMD ["supervisord", "-c", "/etc/supervisor/conf.d/desktop.conf"]

# Install KUKA drivers
WORKDIR /root/ros2_ws/src
RUN git clone --recurse-submodules https://github.com/kroshu/kuka_drivers.git
RUN vcs import --recursive < kuka_drivers/upstream.repos
WORKDIR /root/ros2_ws
RUN rosdep update
RUN rosdep install --from-paths . --ignore-src --rosdistro $ROS_DISTRO -y
RUN . /opt/ros/jazzy/setup.sh && colcon build
