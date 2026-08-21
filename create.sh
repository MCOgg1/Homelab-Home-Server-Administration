#!/bin/bash

if [ -z "$1" ]; then
   echo "Invalid Parameters"
   exit 1
fi
if [ -d "/home/a3zal/worlds/$1" ]; then
   echo "World Name Already in Use"
   exit 1
fi

USED_PORTS=$(for ports in /home/a3zal/worlds/*;do grep "^server-port=" "$ports/server.properties" | cut -d"=" -f2; done)
for CANDIDATE in $(seq 25565 25574); do
   if ! echo "$USED_PORTS" | grep -q "^$CANDIDATE$"; then
      PORT=$CANDIDATE
      break
   fi
done
if [ -z "$PORT" ]; then
    echo "All Ports in Use (Max 10 Worlds)"
    exit 1
fi

mkdir "/home/a3zal/worlds/$1"

if [ -z "$2" ]; then
    VERSION=$(curl -s -H "User-Agent: https://github.com/MCOgg1" https://fill.papermc.io/v3/projects/paper | jq -r '.versions | to_entries[0] | .value[0]')
else
    VERSION="$2"
fi

BUILDS_RESPONSE=$(curl -s -H "User-Agent: https://github.com/MCOgg1" "https://fill.papermc.io/v3/projects/paper/versions/$VERSION/builds")
PAPERMC_URL=$(echo "$BUILDS_RESPONSE" | jq -r 'first(.[] | select(.channel == "STABLE") | .downloads."server:default".url) // "null"')

if [ "$PAPERMC_URL" != "null" ]; then
    curl -o "/home/a3zal/worlds/$1/server.jar" "$PAPERMC_URL"
else
    echo "No stable build found for version $VERSION"
    exit 1
fi

cd "/home/a3zal/worlds/$1"
java -jar server.jar nogui
sed -i "s/server-port=25565/server-port=$PORT/" "/home/a3zal/worlds/$1/server.properties"
sed -i "s/motd=A Minecraft Server/motd=$1/" "/home/a3zal/worlds/$1/server.properties"
echo "eula=true" > "/home/a3zal/worlds/$1/eula.txt"

echo "All Done! $1 Created on Port $PORT!"









