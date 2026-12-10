#!/bin/bash

# Project directories
BASE="$HOME/automated-linux-backup-system"
SOURCE="$BASE/important-data"
DEST="$BASE/backups"
LOG="$BASE/logs/backup.log"

# Check source directory
if [ ! -d "$SOURCE" ]; then
    echo "Error: Source directory not found!"
    exit 1
fi

# Create required directories
mkdir -p "$DEST" "$BASE/logs" "$BASE/restore"

# Generate timestamp
DATE=$(date +"%Y-%m-%d_%H-%M-%S")

# Backup filename
BACKUP_FILE="backup_$DATE.tar.gz"
BACKUP_PATH="$DEST/$BACKUP_FILE"

# Create compressed backup
if tar -czf "$BACKUP_PATH" -C "$SOURCE" . && gzip -t "$BACKUP_PATH"; then
    echo "$(date): Backup successful - $BACKUP_FILE" >> "$LOG"
    echo "Backup completed successfully!"
    echo "Backup file: $BACKUP_PATH"
else
    echo "$(date): Backup failed" >> "$LOG"
    echo "Backup failed!"
    rm -f "$BACKUP_PATH"
    exit 1
fi
