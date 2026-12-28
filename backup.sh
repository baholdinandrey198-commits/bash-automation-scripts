#!/bin/bash

# Backup Script
# Creates a timestamped archive of a source directory

SOURCE_DIR="$HOME/backup-test"
BACKUP_DIR="$HOME/backups"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="$BACKUP_DIR/backup_$TIMESTAMP.tar.gz"

echo "======================================"
echo "       LINUX BACKUP SCRIPT"
echo "======================================"

# Check if source directory exists
if [ ! -d "$SOURCE_DIR" ]; then
    echo "ERROR: Source directory does not exist!"
    exit 1
fi

# Create backup directory
mkdir -p "$BACKUP_DIR"

# Create compressed backup
if tar -czf "$BACKUP_FILE" -C "$SOURCE_DIR" .; then
    echo "SUCCESS: Backup created!"
    echo "Backup file: $BACKUP_FILE"
else
    echo "ERROR: Backup failed!"
    exit 1
fi

echo "======================================"
echo "       BACKUP COMPLETED"
echo "======================================"
