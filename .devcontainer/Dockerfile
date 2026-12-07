FROM ros:jazzy-ros-base

RUN apt-get update && apt-get upgrade -y

RUN apt-get install -y ros-jazzy-desktop

# Install GUI capabilities
RUN apt-get install -y tigervnc-standalone-server novnc websockify openbox supervisor xterm
ENV DISPLAY=:1
ENV LIBGL_ALWAYS_SOFTWARE=1
COPY .devcontainer/supervisord.conf /etc/supervisor/conf.d/desktop.conf
CMD ["/usr/bin/supervisord", "-n", "-c", "/etc/supervisor/conf.d/desktop.conf"]

# Install kuka_drivers, kuka_robot_descriptions and kuka-external-control-sdk packages
WORKDIR /workspaces/kuka_ws/src
RUN git clone --recurse-submodules https://github.com/kroshu/kuka_drivers.git
RUN vcs import --recursive < kuka_drivers/upstream.repos

# Install examples for move_it using kuka_drivers
RUN git clone https://github.com/kroshu/examples.git

# Install dependencies for ROS packages
WORKDIR /workspaces/kuka_ws
RUN rosdep update
RUN rosdep install --from-paths . --ignore-src --rosdistro $ROS_DISTRO -y
