#!/bin/bash
# health.sh - Display system health information

echo "===== System Health Report ====="
echo

# CPU load
echo "[CPU Load]"
top -b -n1 | grep "Cpu"
echo

# Memory usage
echo "[Memory Usage]"
free -h
echo

# Disk usage
echo "[Disk Usage]"
df -h
echo

# Directory usage
echo "[Directory Space Used (du -sh /var/log)]"
du -sh /var/log
echo

# System uptime
echo "[System Uptime]"
uptime
echo
