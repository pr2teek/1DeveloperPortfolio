#!/bin/bash

BACKUP_FILE="Backups/project_backup_$(date +%Y%m%d_%H%M%S).tar.gz"

echo "Creating final project backup..."

tar -czf "$BACKUP_FILE" README.md .gitignore Linux ShellScripts API Portfolio docs Screenshots

if [ $? -eq 0 ]; then
    echo "Backup created successfully!"
    echo "Location: $BACKUP_FILE"
else
    echo "Backup failed!"
    exit 1
fi
