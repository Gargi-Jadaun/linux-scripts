# Linux Shell Scripts

Two simple bash scripts.

## sysinfo.sh
Prints hostname, date and time, logged-in user, disk usage of /, memory usage
and the top 5 processes by memory. Output is also saved to sysinfo_YYYY-MM-DD.txt

    chmod +x sysinfo.sh
    ./sysinfo.sh

## log_report.sh
Takes a log file and prints total requests, number of 404 errors and the top 3 IPs.

    chmod +x log_report.sh
    ./log_report.sh access.log

Sample output:

    Total requests : 10
    404 errors     : 3

    Top 3 IP addresses:
          4 192.168.1.10
          3 10.0.0.5
          2 192.168.1.15

## Cron (runs sysinfo.sh every hour)

    0 * * * * cd /home/gargi/linux-scripts && ./sysinfo.sh
