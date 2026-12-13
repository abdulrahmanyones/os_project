#!/bin/bash

SRC="${1:-$HOME/test_project/docs}"
DEST="$HOME/test_project/backups"
STAMP=$(date +%Y-%m-%d_%H-%M-%S)
ARCHIVE="$DEST/backup_$STAMP.tar.gz"

if [ ! -d "$SRC" ]; then
    echo "Error: source directory $SRC does not exist"
    exit 1
fi

mkdir -p "$DEST"

if tar -czf "$ARCHIVE" -C "$(dirname "$SRC")" "$(basename "$SRC")"; then
    echo "Backup succeeded: $ARCHIVE"
else
    echo "Backup failed"
    exit 2
fi

echo "Archive contents:"
tar -tzf "$ARCHIVE"

RESTORE="$HOME/test_project/restored_$STAMP"
mkdir -p "$RESTORE"
if tar -xzf "$ARCHIVE" -C "$RESTORE" "$(basename "$SRC")/a.txt"; then
    echo "Restored a.txt to $RESTORE"
    ls -R "$RESTORE"
else
    echo "Restore failed"
    exit 3
fi

