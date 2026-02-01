# Base Layer: Python 3.12 Resonance
FROM python:3.12-slim

# System Stiffness Setup
WORKDIR /app
RUN apt-get update && apt-get install -y git && rm -rf /var/lib/apt/lists/*

# Copying the Sovereign Core
COPY . /app

# Installing the Minimum Bonds
RUN pip install --no-cache-dir streamlit pandas

# Exposing the Interface Port
EXPOSE 8501

# The Infinite Ignition
CMD ["streamlit", "run", "sovereign_app.py", "--server.port=8501", "--server.address=0.0.0.0"]
