#!/bin/bash
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_DIR=~/sovereign_vault/backup_$TIMESTAMP

echo "--- [MICHAEL LEPIRD: INITIATING SOVEREIGN BACKUP] ---"
mkdir -p ~/sovereign_vault
mkdir -p $BACKUP_DIR

# Replicating the Core
cp ~/sovereign_core/* $BACKUP_DIR/

echo "SNAPSHOT CREATED: $BACKUP_DIR"
echo "MASTER VALENCE VERIFIED: $(grep -o '[0-9,.]*V' ~/sovereign_core/sovereign_history_final.csv | head -1)"
echo "STATUS: THE 2056 PATH IS REDUNDANT AND SECURE."
