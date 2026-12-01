Follow the guides include in the `docs` folder to check how to install and use ROS 2 for controlling and visualising the laser scanner and KUKA robot in the welding cell.

## Running installation with Docker

We can create a build from docker by running:

```bash
docker build --platform linux/arm64 -t ros-jazzy-desktop-arm64 .
```

This will create a new build from docker.

Start the container and publish the noVNC port to your Mac's localhost:

```bash
docker run --rm -it --name kuka-desktop \
  -p 127.0.0.1:6080:6080 ros-jazzy-desktop-arm64
```

Open http://localhost:6080/vnc.html and click Connect. The container starts a
virtual display, Openbox desktop and noVNC automatically. To launch RViz, open a
second terminal on the Mac and run:

```bash
docker exec -it kuka-desktop bash
source /opt/ros/jazzy/setup.bash
ros2 run rviz2 rviz2
```

RViz uses software rendering, which may be slow. The desktop has no password:
keep the port bound to localhost and use it only in a trusted Docker environment,
as other containers that can reach it may connect. Stop the container with
Ctrl+C. Changes made inside it are lost when it is removed unless stored in a
volume.

## Topics published by scancontrol

The scan control driver makes available the following topic:

```bash
/scancontrol_pointcloud
```

Inside this topic, we have the following messages:

```bash
sensor_msgs/msg/PointCloud2
```

These messages are essentially the laser scan data filtered by the partial profile settings.
