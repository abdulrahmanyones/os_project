#!/bin/bash

REPORT="$HOME/test_project/system_report.txt"
mkdir -p "$HOME/test_project"

{
echo "System Report"
echo "Current user:"
whoami
echo "Date and time:"
date
echo "Hostname:"
hostname
echo "Current directory:"
pwd
echo "Disk usage:"
df -h
echo "Memory usage:"
free -h
echo "Top 5 processes by memory:"
ps aux --sort=-%mem | head -n 6
} > "$REPORT"

cat "$REPORT"
echo "Report saved to $REPORT"

