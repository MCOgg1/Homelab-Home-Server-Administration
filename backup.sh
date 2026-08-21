#!/bin/bash

# --- Settings ---

source ~/backup.conf

# --- Backup Process ---

for WORLD in $@; do

   if [ -z "$WORLD" ]; then
      echo "Invalid Parameters"
      exit 1
   fi
   if [ ! -d "/home/a3zal/worlds/$WORLD" ]; then
      echo "World $WORLD Not Found (Possible Typo?)"
      exit 1
   fi

   echo "Pausing World Saving..."
   screen -S "$WORLD" -X stuff "save-off\r"
   screen -S "$WORLD" -X stuff "save-all\r"
   sleep 3

   TIMESTAMP=$(date +%Y%m%d-%H%M)
   DEST="$BACKUP_DIR/$WORLD/$WORLD-$TIMESTAMP"
   mkdir -p "$DEST"

   echo "Starting Backup of $WORLD to $DEST..."

   for ITEM in "${BACKUP_ITEMS[@]}"; do
   if [ -d "/home/a3zal/worlds/$WORLD/$ITEM" ]; then
      echo "Backing up $ITEM..."
      cp -r "/home/a3zal/worlds/$WORLD/$ITEM" "$DEST/"
   else
      echo "Skipping $ITEM (Not Found!)"
   fi
   done

   echo "Backup Finished!"

   echo "Deleting Backups Older than $KEEP_DAYS Days"
   find "/mnt/backups/$WORLD" -maxdepth 1 -name "$1-*" -type d -mtime +$KEEP_DAYS -exec rm -rf {} \;
   echo "Deletion Complete!"

   echo "Resuming World Saving..."
   screen -S "$1" -X stuff "save-on\r"

   echo "$WORLD Saved At $(date '+%Y-%m-%d %H:%M:%S')" >> /home/a3zal/backupHistory

done
