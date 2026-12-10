#!/bin/bash

BACKUP_DIR="$HOME/backup-project/backups"
LOG="$HOME/backup-project/logs/backup.log"

echo "$(date): Starting backup cleanup" >> "$LOG"

find "$BACKUP_DIR" \
-type f \
-name "backup_*.tar.gz" \
-mtime +7 \
-print \
-delete >> "$LOG" 2>&1

if [ $? -eq 0 ]; then
    echo "$(date): Cleanup completed successfully" >> "$LOG"
    echo "Old backups deleted successfully!"
else
    echo "$(date): Cleanup failed" >> "$LOG"
    echo "Cleanup failed!"
    exit 1
fi
