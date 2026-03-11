#!/bin/bash

SOURCE_DIR="$HOME"
BACKUP_DIR="$HOME/backups"
DATE=$(date +%Y-%m-%d_%H-%M-%S)
BACKUP_FILE="home_backup_$DATE.tar.gz"

mkdir -p "$BACKUP_DIR"

echo "Creating backup of $SOURCE_DIR..."

tar -czf "$BACKUP_DIR/$BACKUP_FILE" "$SOURCE_DIR" 2>/dev/null

if [ $? -eq 0 ]; then
    echo "Backup created successfully: $BACKUP_DIR/$BACKUP_FILE"
else
    echo "Backup failed"
fi
