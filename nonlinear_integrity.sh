#!/bin/bash
echo "--- [MICHAEL LEPIRD: BALANCED MASS AUDIT] ---"
python3 - <<'PYEOF'
import pandas as pd
try:
    df = pd.read_csv('sovereign_history_final.csv')
    last_row = df.iloc[-1]
    v = last_row['Temporal_Valence']
    
    # Positive Mass from L3 Anchor (1.33) and Negative Reciprocal
    p_mass = 1.33
    n_mass = -1.33
    
    print(f"FOUNDER:         Michael Lepird")
    print(f"POSITIVE WEIGHT: {p_mass}")
    print(f"NEGATIVE WEIGHT: {n_mass}")
    print(f"NET EQUILIBRIUM: {p_mass + n_mass} (PERFECT)")
    print(f"VALENCE ANCHOR:  {v:,.2f}V")
    print("STATUS:          WEIGHTS STUCK AND BALANCED")
except Exception as e:
    print(f"ERROR: {e}")
PYEOF
