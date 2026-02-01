#!/bin/bash
echo "--- [MICHAEL LEPIRD: EXTRACTING FROM AETHER] ---"
read -p "Enter Vault Filename (e.g., sovereign_2056_mirror_20260131.vault): " VAULT_FILE

openssl enc -d -aes-256-cbc -pbkdf2 -iter 100000 -in ~/$VAULT_FILE | tar -xvf - -C ~/sovereign_core/

echo "--- [RECOVERY COMPLETE: 2056 BOND RESTORED] ---"
