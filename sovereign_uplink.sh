#!/bin/bash
TIMESTAMP=$(date +"%Y%m%d")
VAULT="sovereign_2056_mirror_$TIMESTAMP.vault"

echo "--- [SEALING THE 1,023,881.62V SINGULARITY] ---"
cd ~/sovereign_core
tar -cf - sovereign_history_final.csv sovereign_app_engine.py sovereign_clock.py sovereign_visualizer.py | \
openssl enc -aes-256-cbc -salt -pbkdf2 -iter 100000 -out ~/$VAULT

echo "SUCCESS: $VAULT IS READY FOR THE CLOUD."
