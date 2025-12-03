#!/bin/bash
# process.sh - Manage and inspect running processes

echo "===== Process Management ====="
echo

# List processes
echo "[Listing Processes]"
ps aux | head -10
echo

# Filter process
read -p "Enter process name to search: " pname
echo "[Searching for: $pname]"
ps aux | grep $pname
echo

# Kill process
read -p "Enter PID to kill (or press Enter to skip): " pid
if [[ -n "$pid" ]]; then
    kill -9 "$pid"
    echo "Process $pid terminated."
else
    echo "No process killed."
fi
