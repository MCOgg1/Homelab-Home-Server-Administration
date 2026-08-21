#!/bin/bash

for WORLD in "$@"; do
   if [ -z "$WORLD" ]; then
      echo "Invalid Parameters"
      continue
   fi
   if [ ! -d "/home/a3zal/worlds/$WORLD" ]; then
      echo "World $WORLD Not Found (Possible Typo?)"
      continue
   fi

   if ! screen -list | grep -q "\.$WORLD\b" ; then
      cd "/home/a3zal/worlds/$WORLD"
      echo "Starting World: $WORLD"
      screen -dmS "$WORLD" java -Xmx4G -Xms4G -jar server.jar nogui
      sleep 10

      PORT=$(grep "^server-port=" "/home/a3zal/worlds/$WORLD/server.properties" | cut -d'=' -f2)
      MAX_ATTEMPTS=60
      ATTEMPTS=0
      while ! nc -z 127.0.0.1 "$PORT"; do
         ATTEMPTS=$((ATTEMPTS + 1))
          if [ "$ATTEMPTS" -ge "$MAX_ATTEMPTS" ]; then
            echo "$WORLD started but didn't come up in time"
            break
          fi
      sleep 1
      done
   else
      echo "Server is Allready Running, Therefore Startup of $WORLD Aborted"
   fi
done
