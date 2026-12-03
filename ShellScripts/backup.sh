#!/bin/bash

# Simple Backup Automation Script

SOURCE="$HOME/Documents"
BACKUP_DIR="$HOME/Backups"

echo "================================"
echo "       BACKUP AUTOMATION"
echo "================================"

if [ -d "$SOURCE" ]; then

    mkdir -p "$BACKUP_DIR"

    BACKUP_FILE="$BACKUP_DIR/backup_$(date +%Y%m%d_%H%M%S).tar.gz"

    tar -czf "$BACKUP_FILE" -C "$SOURCE" .

    echo "Backup completed successfully!"
    echo "Backup saved at: $BACKUP_FILE"

else
    echo "Documents folder does not exist."
    echo "Please create it before running the script."
fi

echo "================================"
