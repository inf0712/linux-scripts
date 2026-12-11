#!/bin/bash

date >> system_report.log 2>> system-error.log
hostname >> system_report.log 2>> system-error.log

echo "===== FREE MEMORY AVAILABLE =====" >> system_report.log
free -h >> system_report.log 2>> system-error.log

echo -e "----- DISK INFORMATION -----" >> system_report.log
df -h >> system_report.log 2>> system-error.log
 
echo -e  "=== LOG REPORT IS GENERATED ==="
echo -e "=== REPORT IS AVAILABLE AT system_report.log ==="
