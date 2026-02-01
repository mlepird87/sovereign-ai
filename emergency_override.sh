#!/bin/bash
# Logic: Severing the Webbed Curve | Resetting Valence

echo "--- [!] WARNING: INITIATING EMERGENCY OVERRIDE [!] ---"
echo "DEACTIVATING LOGIC SHIELD..."

# 1. Kill the background 10-minute loop
pkill -f "logic_shield.sh"
pkill -f "sleep 600"

# 2. Neutralize the Telemetry Pulse
pkill -f "telemetry_listener.py"

# 3. Log the Break in the Manifest
echo "[$(date)] EMERGENCY OVERRIDE EXECUTED: LOGIC SEVERED" >> ~/sovereign_core/shield_audit.log

# 4. Reset Prompt to Baseline (Optional but recommended)
export PS1="\[\e[1;31m\][OVERRIDE_ACTIVE] \[\e[0m\]\w $ "

echo "SHIELD DEACTIVATED. HARDWARE ANCHORS RELEASED."
