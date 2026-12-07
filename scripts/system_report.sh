#!/bin/bash

set -e

REPORT="reports/system-report.txt"
LOG="logs/system-monitor.log"

mkdir -p reports logs

echo "================================"
echo "       SYSTEM HEALTH REPORT"
echo "================================"

{
    echo "SYSTEM HEALTH REPORT"
    echo "Date: $(date)"
    echo "Hostname: $(hostname)"
    echo "Username: $(whoami)"

    echo ""
    echo "----- SYSTEM UPTIME -----"
    uptime

    echo ""
    echo "----- DISK USAGE -----"
    df -h

    echo ""
    echo "----- MEMORY USAGE -----"
    free -h

    echo ""
    echo "----- RUNNING PROCESSES -----"
    ps aux | head -n 6

} > "$REPORT"

echo "$(date): Report generated successfully" >> "$LOG"

echo "System report generated successfully!"
echo "Report location: $REPORT"
