#!/bin/bash

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
LOG_FILE="$BACKUP_DIR/backup.log"

if [ "$#" -eq 0 ]; then
    echo "ERROR: No folder specified."
    echo "Usage: ./ShellScripts/backup.sh <folder>"
    exit 1
fi

if [ ! -d "$1" ]; then
    echo "ERROR: Invalid folder: $1"
    exit 1
fi

SOURCE_PATH="$(cd "$1" && pwd)"
SOURCE_PARENT="$(dirname "$SOURCE_PATH")"
SOURCE_NAME="$(basename "$SOURCE_PATH")"

mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_FILE="$BACKUP_DIR/${SOURCE_NAME}_backup_${TIMESTAMP}.tar.gz"

echo "Creating backup of: $SOURCE_PATH"

if tar -czf "$BACKUP_FILE" -C "$SOURCE_PARENT" "$SOURCE_NAME"; then
    SIZE=$(du -h "$BACKUP_FILE" | awk '{print $1}')

    echo "Backup created successfully!"
    echo "Filename: $(basename "$BACKUP_FILE")"
    echo "Size: $SIZE"

    echo "$(date): $(basename "$BACKUP_FILE") | Size: $SIZE" >> "$LOG_FILE"
else
    echo "ERROR: Backup failed."
    exit 1
fi
