FROM ros:jazzy-ros-base
RUN apt-get update && apt-get install -y ros-jazzy-desktop \
    && rm -rf /var/lib/apt/lists/*