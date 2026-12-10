#!/bin/bash

# Source and destination directories
SOURCE="$HOME/backup-project/important-data"
DEST="$HOME/backup-project/backups"
LOG="$HOME/backup-project/logs/backup.log"

# Generate timestamp
DATE=$(date +"%Y-%m-%d_%H-%M-%S")

# Backup filename
BACKUP_FILE="backup_$DATE.tar.gz"

# Create compressed backup
tar -czf "$DEST/$BACKUP_FILE" -C "$SOURCE" .

# Check backup status
if [ $? -eq 0 ]; then
    echo "$(date): Backup successful - $BACKUP_FILE" >> "$LOG"
    echo "Backup completed successfully!"
else
    echo "$(date): Backup failed" >> "$LOG"
    echo "Backup failed!"
    exit 1
fi
