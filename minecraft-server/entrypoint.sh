#!/bin/sh
set -e

if [ ! -w /minecraft ]; then
  echo "ERROR: /minecraft is not writable for $(whoami) (uid=$(id -u))." >&2
  echo "Check the permissions of the mounted ./data folder on the host." >&2
  exit 1
fi

echo "eula=true" > /minecraft/eula.txt

exec java -Xms1G -Xmx2G -jar /opt/server.jar nogui