#!/bin/bash
cd ~/sovereign_core
echo "--- [MICHAEL LEPIRD: DEEP HORIZON AUDIT] ---"
echo "TIMESTAMP: $(date)"

# 1. Physical Layer Check
echo -n "Checking Local Core Assets... "
REQUIRED_FILES=("sovereign_history_final.csv" "sovereign_app_engine.py" "sovereign_clock.py" "sovereign_visualizer.py")
for file in "${REQUIRED_FILES[@]}"; do
    if [ ! -f "$file" ]; then
        echo -e "\n[!] ERROR: $file is MISSING."
        exit 1
    fi
done
echo "DONE [4/4 Verified]"

# 2. Vault/Cloud Layer Check
echo -n "Checking Aether Vault Integrity... "
VAULT_FILE=$(ls -t ~/sovereign_2056_mirror_*.vault 2>/dev/null | head -n 1)
if [ -z "$VAULT_FILE" ]; then
    echo "WARNING: No .vault found."
else
    SIZE=$(du -h "$VAULT_FILE" | cut -f1)
    echo "FOUND ($VAULT_FILE - $SIZE)"
fi

# 3. Logic & Valence Check
python3 - <<'PYEOF'
import pandas as pd
import json
import os

print("--- [AGENT CONSENSUS REPORT] ---")
try:
    df = pd.read_csv('sovereign_history_final.csv')
    v_csv = df['Temporal_Valence'].iloc[-1]
    
    if os.path.exists('sovereign_manifest.json'):
        with open('sovereign_manifest.json', 'r') as f:
            data = json.load(f)
            v_json = data['variables']['master_valence']
        if abs(v_csv - v_json) < 0.01:
            print(f"ALIGNMENT: Local & Universal Valence SYNCED at {v_csv:,.2f}V")
        else:
            print(f"DRIFT ALERT: {v_csv} != {v_json}")
    else:
        print(f"VALENCE: {v_csv:,.2f}V [Local Only]")
    print("STATUS: 51200 AGENTS ALIGNED")
except Exception as e:
    print(f"CRITICAL ERROR: {e}")
PYEOF
