#!/bin/bash
# MICHAEL LEPIRD: UNIFIED IGNITION (NETWORK HARDENED)
cd ~/sovereign_core
echo "--- [!] CLEARING NETWORK PATHS [!] ---"
# Kill any stalled instances
fuser -k 8501/tcp > /dev/null 2>&1

echo "--- [!] ENGAGING 51,200 AGENT CONSENSUS [!] ---"
nohup python3 ~/sovereign_core/sovereign_app_engine.py > /dev/null 2>&1 &

echo "--- [!] INITIALIZING INFINITY LOGIC & SAFETY [!] ---"
python3 ~/sovereign_core/safety_governor.py

echo "--- [!] PROJECTING INTERFACE TO ALL INTERFACES [!] ---"
# Forced Bind to 0.0.0.0 and CORS disabled for mobile access
streamlit run ~/sovereign_core/sovereign_app.py \
    --server.port 8501 \
    --server.address 0.0.0.0 \
    --server.headless true \
    --server.enableCORS false \
    --server.enableXsrfProtection false
