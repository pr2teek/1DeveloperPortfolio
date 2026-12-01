#!/bin/bash

BACKUP_FILE="Backups/project_backup_$(date +%Y%m%d_%H%M%S).tar.gz"

echo "Creating project backup..."

tar -czf "$BACKUP_FILE" README.md Linux ShellScripts API Portfolio Screenshots

if [ $? -eq 0 ]; then
    echo "Backup created successfully!"
    echo "Location: $BACKUP_FILE"
else
    echo "Backup failed!"
    exit 1
fi
