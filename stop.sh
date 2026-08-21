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

   MAX_ATTEMPTS=10
   ATTEMPTS=0

   screen -S "$WORLD" -X stuff "stop\r"
   while screen -list | grep -q "\.$WORLD\b"; do
      ATTEMPTS=$((ATTEMPTS + 1))
      if [ "$ATTEMPTS" -ge "$MAX_ATTEMPTS" ]; then
         break
      fi
      sleep 2
   done

   if screen -list | grep -q "\.$WORLD\b"; then
      echo "$WORLD Unsuccessfully Stopped (timed out)"
   else
      echo "$WORLD Stopped Successfully"
   fi
done
