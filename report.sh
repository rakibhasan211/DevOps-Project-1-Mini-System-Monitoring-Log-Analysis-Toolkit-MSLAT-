#!/bin/bash
# report.sh - Combines outputs from all other scripts into one report file

REPORT="mslat/output/final_report.txt"

echo "===== Generating Final Report ====="
echo

# Clear old report
rm -f $REPORT
touch $REPORT

echo "System Health Report" >> $REPORT
echo "----------------------" >> $REPORT
bash health.sh >> $REPORT

echo >> $REPORT
echo "Process List" >> $REPORT
echo "------------" >> $REPORT
ps aux | head -10 >> $REPORT

echo >> $REPORT
echo "Log Summary" >> $REPORT
echo "-----------" >> $REPORT
grep "ERROR" mslat/logs/app.log >> $REPORT

echo
echo "[Report generated at: $REPORT]"
