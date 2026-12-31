# Linux System Automation Toolkit

A beginner-friendly Linux system administration and automation project built using Bash scripting on Ubuntu.

## Project Overview

The Linux System Automation Toolkit is a collection of Bash scripts designed to automate common Linux system administration tasks.

The project demonstrates practical Linux command-line skills, shell scripting, process monitoring, disk and memory monitoring, backup creation, and log management.

## Objectives

- Automate routine Linux administration tasks.
- Monitor disk and memory usage.
- Inspect CPU-intensive and memory-intensive processes.
- Create compressed directory backups.
- Identify old log files and preview cleanup operations.
- Practice Bash scripting and Git version control.

## Technologies Used

- **Operating System:** Ubuntu Linux (WSL on Windows)
- **Scripting Language:** Bash
- **Version Control:** Git
- **Repository Hosting:** GitHub
- **Linux Utilities:** `df`, `free`, `ps`, `awk`, `find`, `tar`

## Project Structure

```text
linux-system-automation/
	README.md
	.gitignore
	scripts/
		system_info.sh
		disk_monitor.sh
		memory_monitor.sh
		process_monitor.sh
		backup.sh
		log_cleaner.sh
	logs/
		.gitkeep
	backups/
		.gitkeep
	docs/
		project-overview.md
```

## Scripts and Features

| Script | Description |
|---|---|
| `system_info.sh` | Displays operating system, kernel, uptime, memory, and disk information. |
| `disk_monitor.sh` | Checks disk usage and reports when it reaches a configured threshold. |
| `memory_monitor.sh` | Calculates memory usage and checks it against a threshold. |
| `process_monitor.sh` | Displays the top CPU-consuming and memory-consuming processes. |
| `backup.sh` | Creates timestamped compressed backups of a selected directory. |
| `log_cleaner.sh` | Finds old files and supports a dry-run cleanup mode. |

## Prerequisites

- Ubuntu Linux or another compatible Linux distribution.
- Bash shell.
- Git.
- Common Linux utilities such as `awk`, `find`, `tar`, `ps`, `df`, and `free`.

## Installation

Clone the repository:

```bash
git clone https://github.com/YOUR_USERNAME/linux-system-automation.git
```

Navigate into the project:

```bash
cd linux-system-automation
```

Make the scripts executable:

```bash
chmod +x scripts/*.sh
```

## Usage

Run the scripts from the project root directory:

```bash
./scripts/system_info.sh
./scripts/disk_monitor.sh
./scripts/memory_monitor.sh
./scripts/process_monitor.sh
./scripts/backup.sh
./scripts/log_cleaner.sh
```

### Backup configuration

The backup script uses `test-data/` as its example source directory. Create that directory and add files, or change `SOURCE_DIR` in `scripts/backup.sh` to the directory you want to back up.

### Log cleaner configuration

The log cleaner uses `test-logs/` as its example target and has dry-run mode enabled by default. Review the files it identifies before disabling dry-run mode. Do not point it at important system or production directories without appropriate safeguards.

## Logs and Backups

- Monitoring and cleanup logs are written to the `logs/` directory.
- Generated backup archives are stored in `backups/`.
- Generated logs and backup archives are excluded from Git using `.gitignore`.

## Learning Outcomes

Through this project, I practised:

- Linux directory and file management.
- Bash variables, conditions, loops, and command substitution.
- Extracting command output using `awk`.
- Monitoring system resources.
- Creating and inspecting compressed archives.
- Searching for files based on modification age.
- Logging script execution results.
- Using Git to track and publish project changes.

## Future Improvements

- Schedule scripts using Cron.
- Add email notifications for resource warnings.
- Support configurable command-line arguments.
- Add automated tests.
- Upload backups to AWS S3.
- Integrate monitoring with AWS CloudWatch.

## Disclaimer

This is an educational project developed for Linux and DevOps learning. Test scripts in a safe environment before using them on production systems. Review backup and cleanup targets carefully.

## Author

**Abhilakshya**

GitHub: https://github.com/Abhilakshya-Gusain
