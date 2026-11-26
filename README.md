Follow the guides include in the `docs` folder to check how to install and use ROS 2 for controlling and visualising the laser scanner and KUKA robot in the welding cell.

## Running installation with Docker

We can create a build from docker by running:

```bash
docker build --platform linux/arm64 -t ros-jazzy-desktop-arm64 .
```

This will create a new build from docker.

After that we can run the build by:

```bash
docker run --rm -it ros-jazzy-desktop-arm64
```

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
