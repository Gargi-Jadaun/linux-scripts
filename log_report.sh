#!/bin/bash
# log_report.sh - simple report from a web server access log

if [ $# -eq 0 ]; then
    echo "Usage: $0 <logfile>"
    exit 1
fi

logfile=$1

if [ ! -f "$logfile" ]; then
    echo "Error: $logfile not found"
    exit 1
fi

total=$(wc -l < "$logfile")
notfound=$(awk '$9 == 404' "$logfile" | wc -l)

echo "Total requests : $total"
echo "404 errors     : $notfound"
echo
echo "Top 3 IP addresses:"
awk '{print $1}' "$logfile" | sort | uniq -c | sort -rn | head -n 3
