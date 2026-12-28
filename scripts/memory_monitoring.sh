#!/bin/bash

WARNING_THRESHOLD=80
CRITICAL_THRESHOLD=95

LOG_FILE="logs/memory_monitoring.log"

DATE=$(date '+%Y-%m-%d %H:%M:%S')

MEMORY=free
MEMORY_AVAIL=$($MEMORY | awk 'NR==2 {print $7}')
MEMORY_TOTAL=$($MEMORY | awk 'NR==2 {print $2}')

FREE_MEM_PERCENT=$(($MEMORY_AVAIL*100/$MEMORY_TOTAL))
FREE_MEM_PERCENT=$((100-$FREE_MEM_PERCENT))

if [[ $FREE_MEM_PERCENT -ge $CRITICAL_THRESHOLD ]]; then
	STATUS="CRITICAL"
elif [[ $FREE_MEM_PERCENT -ge $WARNING_THRESHOLD ]]; then
	STATUS="WARNING"
else
	STATUS="NORMAL"
fi


echo ==========================
echo        MEMORY USAGE
echo ==========================
echo Date: $DATE
echo Memory Usage: $FREE_MEM_PERCENT%
echo Threshold: $WARNING_THRESHOLD%
echo Status: $STATUS
echo ==========================

echo "[$DATE] Memory Usage: $FREE_MEM_PERCENT% - [$STATUS]" >> $LOG_FILE
