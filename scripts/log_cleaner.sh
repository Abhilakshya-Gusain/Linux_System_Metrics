#!/bin/bash

LOG_DIR="test-logs"

LOG_FILE="logs/log_cleaner.log"

RETENTION_MINUTES=2

DRY_RUN=true

DATE=$(date '+%Y-%m-%d %H:%M:%S')

if [ ! -d "$LOG_DIR" ]; then
    echo "Error: Log directory does not exist."
    exit 1
fi

OLD_FILES=$(find "$LOG_DIR" -type f -mmin +"$RETENTION_MINUTES" -print)

echo "======================================"
echo "         LOG CLEANER REPORT"
echo "======================================"
echo "Date: $DATE"
echo "Directory: $LOG_DIR"
echo "Retention: $RETENTION_MINUTES minutes"

if [ -z "$OLD_FILES" ]; then
    echo "No old log files found."
else
    echo "Old files found:"
    echo "$OLD_FILES"

    if [ "$DRY_RUN" = true ]; then
        echo "DRY RUN: No files were deleted."
        STATUS="PREVIEW"

    else
        while IFS= read -r FILE; do
            if rm -- "$FILE"; then
                echo "Deleted: $FILE"
            else
                echo "Failed to delete: $FILE"
            fi
        done <<< "$OLD_FILES"

        STATUS="CLEANUP COMPLETED"
    fi
fi

echo "[$DATE] $STATUS - Directory: $LOG_DIR" >> "$LOG_FILE"
