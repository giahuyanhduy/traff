#!/bin/bash
# Stop and remove all existing TraffMonetizer containers
docker stop $(docker ps -q --filter ancestor=traffmonetizer/cli_v2) 2>/dev/null || true
docker rm $(docker ps -a -q --filter ancestor=traffmonetizer/cli_v2) 2>/dev/null || true

# Pull and run new TraffMonetizer container
docker pull traffmonetizer/cli_v2
docker run -d --restart=unless-stopped traffmonetizer/cli_v2 start accept --token SLJuGVmels0skr0k1Ydd+OtUimqd8Dy8SMdpZSu6vX8= --device-name Ubuntu$(hostname)
