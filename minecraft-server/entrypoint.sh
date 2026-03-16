#!/bin/bash

# Copy eula.txt if not present in mounted volume
if [ ! -f /minecraft/eula.txt ]; then
  echo "eula=true" > /minecraft/eula.txt
fi

exec java -Xms1G -Xmx2G -jar /opt/server.jar nogui