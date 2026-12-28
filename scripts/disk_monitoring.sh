#!/bin/bash

WARNING_THRESHOLD=80
CRITICAL_THRESHOLD=95

LOG_FILE="logs/disk_monitoring.log"

DATE=$(date '+%Y-%m-%d %H:%M:%S')

DISK_USAGE=$(df -P / | awk 'NR==2 {gsub("%", "", $5); print $5}')

if ! [[ $DISK_USAGE =~ ^[0-9]+$ ]]; then
	echo "Cannot retrieve disk usage"
	exit 1
fi


if [[ $DISK_USAGE -ge $CRITICAL_THRESHOLD ]]; then
	STATUS="CRITICAL"
elif [[ $DISK_USAGE -ge $WARNING_THRESHOLD ]]; then
	STATUS="HIGH"
else
	STATUS="NORMAL"
fi


echo '========================'
echo '       DISK USAGE'
echo '========================'
echo "Date: $DATE"
echo "Disk Usage: $DISK_USAGE"
echo "Threshold: $WARNING_THRESHOLD"
echo "Status: $STATUS"


echo "[$DATE] Disk Usage: ${DISK_USAGE}% - [$STATUS]" >> $LOG_FILE
echo "========================"
