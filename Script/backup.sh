#!/bin/bash

# Source folder to back-up
SOURCE="/var/log/messages"

# Destination folder where backups will be stored
DEST="/backup"

# Create timestamp
DATE=$(date +%Y-%m-%d_%H-%M-%S)

# Backup file name
BACKUP_FILE="$DEST/backup_$DATE.tar.gz"

# Create backup
tar -czf "$BACKUP_FILE" "$SOURCE"

# Check if successful
if [ $? -eq 0 ]; then
    echo "Backup successful: $BACKUP_FILE"
else
    echo "Backup failed!"
fi