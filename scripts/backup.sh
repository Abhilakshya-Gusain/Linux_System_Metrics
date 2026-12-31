#!/bin/bash

SOURCE_DIR="test-data"

BACKUP_DIR="backups"

LOG_FILE="logs/backups.log"

DATE=$(date '+%Y-%m-%d %H:%M:%S')

BACKUP_FILE="$BACKUP_DIR/backup_$DATE.tar.gz"

if [ ! -d "$SOURCE_DIR" ]; then
	echo "Error: Source directory not found"
	exit 1
fi

mkdir -p "$BACKUP_DIR"

if tar -czf "$BACKUP_FILE" "$SOURCE_DIR"; then
    echo "================================="
    echo "       BACKUP COMPLETED"
    echo "================================="

    echo "Source: $SOURCE_DIR"
    echo "Backup: $BACKUP_FILE"
    echo "Date: $DATE"

    STATUS="SUCCESS"
else

    echo "Error: Backup creation failed."
    STATUS="FAILED"
fi

echo "[$DATE] Backup: $BACKUP_FILE - $STATUS" >> "$LOG_FILE"

if [ "$STATUS" = "FAILED" ]; then
    exit 1
fi
