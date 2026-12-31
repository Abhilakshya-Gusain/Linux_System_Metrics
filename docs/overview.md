# Project Overview

## Purpose
Automate common Linux system administration tasks using Bash scripts.

## Components

1. System Information: Collects basic system details.
2. Disk Monitoring: Checks filesystem usage.
3. Memory Monitoring: Calculates memory usage.
4. Process Monitoring: Identifies resource-intensive processes.
5. Backup Automation: Creates compressed directory backups.
6. Log Cleanup: Identifies old files and previews cleanup.

## Workflow

Each script runs independently from the project root.

Monitoring scripts collect system information and save reports.
The backup script archives a configured source directory.
The log cleaner identifies files exceeding its configured retention period.

## Future Scope

- Cron-based scheduling.
- AWS S3 backup integration.
- CloudWatch monitoring.
- Automated testing.
