#!/data/data/com.termux/files/usr/bin/bash

echo "🛑 Stopping Edge-B Services..."

# 1. Kill microsocks specifically on port 1080
pkill -f "microsocks.*-p 1080"

# 2. Kill the specific SSH tunnel to the laptop
pkill -f "ssh -N -R 1080:localhost:1080"

echo "✅ Services stopped."
