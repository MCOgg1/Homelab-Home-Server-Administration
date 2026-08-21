for WORLDPATH in /home/a3zal/worlds/*/; do
   WORLD=$(basename "$WORLDPATH")
   /home/a3zal/backup.sh "$WORLD"
done
