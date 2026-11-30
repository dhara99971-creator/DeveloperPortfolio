
#!/bin/bash

# Author: Dhara Pandey
# Script: Folder Backup Automation

# Check whether argument is provided
if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

# Check whether source folder exists
if [ ! -d "$1" ]; then
    echo "Error: Source folder does not exist."
    exit 1
fi

# Source folder
SOURCE="$1"

# Backup destination
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"

# Create backup directory
mkdir -p "$BACKUP_DIR"

# Current timestamp
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

# Backup filename
BACKUP_FILE="backup_${TIMESTAMP}.tar.gz"

# Create compressed backup
tar -czf "$BACKUP_DIR/$BACKUP_FILE" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"

# Check backup result
if [ $? -eq 0 ]; then
    SIZE=$(du -h "$BACKUP_DIR/$BACKUP_FILE" | cut -f1)

    echo "Backup created successfully!"
    echo "Backup filename: $BACKUP_FILE"
    echo "Backup size: $SIZE"

    echo "$TIMESTAMP - SUCCESS - $BACKUP_FILE - $SIZE" >> "$BACKUP_DIR/backup.log"
else
    echo "Error: Backup creation failed."
    echo "$TIMESTAMP - FAILED - $BACKUP_FILE" >> "$BACKUP_DIR/backup.log"
    exit 1
fi
