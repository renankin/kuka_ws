FROM ros:jazzy-ros-base

RUN apt-get update && apt-get upgrade -y

RUN apt-get install -y ros-jazzy-desktop

# Install GUI capabilities
RUN apt-get install -y tigervnc-standalone-server novnc websockify openbox supervisor xterm
ENV DISPLAY=:1
ENV LIBGL_ALWAYS_SOFTWARE=1
COPY .devcontainer/supervisord.conf /etc/supervisor/conf.d/desktop.conf
CMD ["/usr/bin/supervisord", "-n", "-c", "/etc/supervisor/conf.d/desktop.conf"]
