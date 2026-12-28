
# Bash Automation Scripts

Practical Bash scripts for Linux server administration, monitoring, backup operations, and log analysis.

This repository contains hands-on Linux automation projects developed and tested on Ubuntu Server.

## Project Overview

The goal of this repository is to demonstrate practical Bash scripting skills and basic Linux system administration.

## Scripts

### 1. Server Health Check

File: `server-health-check.sh`

Displays important server information:

- Hostname
- System uptime
- CPU load average
- Memory usage
- Disk usage
- Top 5 processes by memory consumption

Run:

```bash
./server-health-check.sh
```

### 2. Backup Script

File: `backup.sh`

Creates a timestamped compressed archive of a source directory.

Features:

- Checks whether the source directory exists
- Creates the backup directory automatically
- Generates a timestamped `.tar.gz` archive
- Reports success or failure

Default source directory: `~/backup-test`

Default backup directory: `~/backups`

Run:

```bash
./backup.sh
```

### 3. Log Analyzer

File: `log-analyzer.sh`

Analyzes log files and identifies errors and warnings.

Features:

- Counts ERROR messages
- Counts WARNING messages
- Displays matching log entries
- Checks whether the specified log file exists
- Supports a custom log file path

Run with the default log file:

```bash
./log-analyzer.sh
```

Run with a custom log file:

```bash
./log-analyzer.sh /var/log/syslog
```

## Requirements

- Linux operating system
- Bash
- Standard Linux utilities: `grep`, `tar`, `hostname`, `uptime`, `free`, `df`, and `ps`

## Installation

Clone the repository:

```bash
git clone https://github.com/baholdinandrey198-commits/bash-automation-scripts.git
```

Enter the project directory:

```bash
cd bash-automation-scripts
```

Make scripts executable if necessary:

```bash
chmod +x server-health-check.sh backup.sh log-analyzer.sh
```

## Skills Demonstrated

- Linux command-line administration
- Bash scripting
- Variables and command substitution
- Conditional statements
- File and directory operations
- File permissions
- Log analysis with grep
- Backup creation with tar
- Error handling and exit codes
- Git version control

## Testing

Scripts have been executed and tested on Ubuntu Server.

Backup functionality was verified by creating an archive, extracting it, and comparing the restored files with the originals.

Log analysis was tested using sample logs and the system log file.

## Disclaimer

This repository is a personal learning and practice project.

The scripts are intended for educational purposes and should be reviewed and tested before use in production environments.
