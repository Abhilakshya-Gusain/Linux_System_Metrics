#!/bin/bash

LIMIT=10

LOG_FILE="logs/process_monitoring.log"

DATE=$(date '+%Y-%m-%d %H:%M:%S')

echo "================================"
echo "         PROCESS REPORT"
echo "================================"
echo "Date: $DATE"

echo ""
echo "Top $LIMIT CPU-consuming processes"
echo "----------------------------------"

ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n $((LIMIT + 1))

echo ""
echo "Top $LIMIT MEM-consuming processes"
echo "----------------------------------"

ps -eo pid,comm,%cpu,%mem --sort=-%mem | head -n $((LIMIT + 1))

{

echo "=================================="
echo "Date: $DATE"
echo "Top $LIMIT CPU-consuming processes"
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n $((LIMIT + 1))

echo ""
echo "Top $LIMIT MEM-consuming processes"
ps -eo pid,comm,%cpu,%mem --sort=-%mem | head -n $((LIMIT + 1))
echo "=================================="
echo ""

} >> $LOG_FILE
