FROM osrf/ros:humble-desktop-full as humble_base
FROM osrf/ros:jazzy-desktop-full as jazzy_base
FROM osrf/ros:kilted-desktop-full as kilted_base

# Labels
LABEL maintainer="Juan S. Cely"
LABEL contact="juanscelyg@gmail.com"
LABEL description="Easynav Docker"

# ==
# Select shell
# ==
SHELL ["/bin/bash", "-c"]

# ==
FROM humble_base as humble

ARG ROS_DISTRO="humble"

ENV DEBIAN_FRONTEND=noninteractive

RUN mkdir -p /root/release_ws/src

RUN apt update \
    && apt install -y wget nano curl gnupg lsb-release git build-essential libgeographic-dev libgraphicsmagick++-dev \
    libopencv-dev libpng-dev libpcap-dev libflann-dev libboost-dev libboost-all-dev \
    && apt install -y ros-humble-ament-cmake* ros-humble-rclcpp ros-humble-octomap-msgs \
    ros-humble-geographic-msgs ros-humble-vision-opencv ros-humble-sensor-msgs ros-humble-image-transport \
    ros-humble-cv-bridge ros-humble-image-geometry python3-colcon-common-extensions ros-humble-robot-localization

RUN echo "source /opt/ros/humble/setup.bash" >> ~/.bashrc 

RUN apt update

RUN cd /root/release_ws/src && git clone -b humble https://github.com/fmrico/yaets.git 

# RUN cd /root/release_ws/src && git clone -b humble https://github.com/EasyNavigation/NavMap.git

RUN bash -c "source /opt/ros/humble/setup.bash && cd /root/release_ws && rosdep install --from-paths src --ignore-src -y -r"

RUN bash -c "source /opt/ros/humble/setup.bash && cd /root/release_ws && colcon build --symlink-install"

RUN rm -rf /var/lib/apt/lists/*

RUN echo "source /root/release_ws/install/setup.bash " >> ~/.bashrc

COPY docker/first_run.sh first_run.sh

RUN bash -c "source /opt/ros/${ROS_DISTRO}/setup.bash && ./first_run.sh"

FROM jazzy_base as jazzy

ARG ROS_DISTRO="jazzy"
ARG DEBIAN_FRONTEND=noninteractive

RUN mkdir -p /root/release_ws/src

RUN apt update \
    && apt-get install -y \
    apt-utils \
    debconf \
    catkin-tools 

RUN echo "source /opt/ros/${ROS_DISTRO}/setup.bash" >> ~/.bashrc \
    && echo "source /root/release_ws/install/setup.bash" >> ~/.bashrc

COPY docker/first_run.sh first_run.sh

RUN bash -c "source /opt/ros/${ROS_DISTRO}/setup.bash && ./first_run.sh"

FROM kilted_base as kilted

ARG ROS_DISTRO="kilted"
ARG DEBIAN_FRONTEND=noninteractive

RUN mkdir -p /root/release_ws/src

RUN apt update \
    && apt-get install -y \
    apt-utils \
    debconf \
    catkin-tools 

RUN echo "source /opt/ros/${ROS_DISTRO}/setup.bash" >> ~/.bashrc \
    && echo "source /root/release_ws/install/setup.bash" >> ~/.bashrc

COPY docker/first_run.sh first_run.sh

RUN bash -c "source /opt/ros/${ROS_DISTRO}/setup.bash && ./first_run.sh"