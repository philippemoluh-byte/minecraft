#!/bin/sh
set -e

if [ ! -w /minecraft ]; then
  echo "FEHLER: /minecraft ist nicht beschreibbar für $(whoami) (uid=$(id -u))." >&2
  echo "Prüfe die Berechtigungen des gemounteten ./data Ordners auf dem Host." >&2
  exit 1
fi

if [ ! -f /minecraft/eula.txt ]; then
  echo "eula=true" > /minecraft/eula.txt
fi

exec java -Xms1G -Xmx2G -jar /opt/server.jar nogui