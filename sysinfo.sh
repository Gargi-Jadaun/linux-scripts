#!/bin/bash
# sysinfo.sh - prints basic system information

outfile="sysinfo_$(date +%Y-%m-%d).txt"

{
echo "Hostname   : $(hostname)"
echo "Date/Time  : $(date '+%d-%m-%Y %H:%M:%S')"
echo "User       : $(whoami)"
echo
echo "Disk usage of /"
df -h /
echo
echo "Memory usage"
free -h
echo
echo "Top 5 processes by memory"
ps -eo pid,user,%mem,comm --sort=-%mem | head -n 6
} | tee "$outfile"
