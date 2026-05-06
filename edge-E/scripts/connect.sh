#!/data/data/com.termux/files/usr/bin/bash

# 1. Cleanup old stuck processes
pkill -f microsocks
pkill -f ssh

# 2. Start SOCKS5 (Verbose mode for packet listening)
# Redirects output to a log file so you can watch it later
~/microsocks/microsocks -v -p 1080 > ~/edge-b/logs/proxy.log 2>&1 &

sleep 2

# 3. Open Reverse Tunnel to Laptop (Oracle VM)
# Replace 'mahesh' and the IP with your actual laptop details
ssh -N -R 1080:localhost:1080 mahesh@192.168.29.89
