# Easynav Plugins Release Docker

This folder contains the Docker configuration files to build and run a container with the Easynav Plugins release installed. The container includes ROS dependencies per distribution.

## Get the required repositories

Then, go to the `docker` folder in `easynav_release_tools`

```shell
cd easynav_ws/easynav_release_tools/docker
```

> Note: All the following commands must be executed in this folder

## Build the image

Build the Docker image running:

```sh
docker compose -f docker-compose-${ROS_DISTRO}.yaml build
```

## Run the simulation environment in the container

Start the container in detached mode:

```sh
docker compose -f docker-compose-${ROS_DISTRO}.yaml up -d
```

Launch a first bash terminal in the container to start the simulation environment:

```sh
docker compose -f docker-compose-${ROS_DISTRO}.yaml exec easynav_plugins_${ROS_DISTRO} /bin/bash
```

Once in the container, source the `first_run` script to run first steps to validate Easynav Plugin Compilation that is mounted automatically when the container starts:

```sh
source first_run.sh
```

## Stop the example

Kill all the terminals as usual (Ctrl + D). Then, stop the container using:

```sh
docker compose -f docker-compose-${ROS_DISTRO}.yaml down
```
