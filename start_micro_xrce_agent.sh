#!/bin/bash

docker pull husarion/micro-xrce-agent

# Use version 2.4.2, otherwise colcon will fail
docker run -it --rm --network=host --privileged -v /dev:/dev husarion/micro-xrce-agent MicroXRCEAgent serial --dev /dev/ttyUSB0 -b 921600
