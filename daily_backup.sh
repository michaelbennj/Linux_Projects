#!/bin/bash

# --- 1. Configuration ---
BACKUP_DIR="$HOME/backups"
SOURCE_DIR="$HOME/source_data"
DAYS_TO_KEEP=7

# --- 2. Creating archives directory ---
mkdir -p "$BACKUP_DIR"

# --- 3. Generating Filename ---
DATE=$(date +%Y-%m-%d_%H%M)
FILENAME="backup-$DATE.tar.gz"

# --- 4. Core backup command ---
echo "Starting backup of $SOURCE_DIR..."
# The tar command uses the compressed file name and the source directory
tar -czf "$BACKUP_DIR/$FILENAME" "$SOURCE_DIR"

# --- 5. Cleanup logic ---
echo "Starting cleanup: deleting backups older than $DAYS_TO_KEEP days..."
# find looks for files older than N days and deletes them
find "$BACKUP_DIR" -type f -name 'backup-*.tar.gz' -mtime +$DAYS_TO_KEEP -delete

echo "Backup process complete"