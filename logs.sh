#!/bin/bash
# logs.sh - Parse and analyze logs using grep, awk, sed, cut, sort, head, tail

LOGFILE="mslat/logs/app.log"

echo "===== Log Analysis ====="
echo

# Show log file
echo "[Showing log file]"
cat $LOGFILE
echo

# grep
echo "[Search for ERROR using grep]"
grep "ERROR" $LOGFILE
echo

# awk
echo "[Extract first word of each line using awk]"
awk '{print $1}' $LOGFILE
echo

# sed
echo "[Replace ERROR → CRITICAL using sed]"
sed 's/ERROR/CRITICAL/g' $LOGFILE
echo

# cut
echo "[Extract characters 1–5 from each line using cut]"
cut -c 1-5 $LOGFILE
echo

# sort
echo "[Sorted log entries]"
sort $LOGFILE
echo

# head
echo "[First 2 lines]"
head -n 2 $LOGFILE
echo

# tail
echo "[Last 2 lines]"
tail -n 2 $LOGFILE
echo
