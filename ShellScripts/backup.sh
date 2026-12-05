#!/usr/bin/env bash
# backup.sh — Folder Backup Utility
# Author: Abhinav Pal (Roll No. 2601010114)
# Course: CSE103 — Developer Ecosystem Portfolio
# Usage:  ./ShellScripts/backup.sh <source-folder>

set -u

if [ "$#" -ne 1 ]; then
  echo "Usage: ./backup.sh <folder>"
  exit 1
fi

SOURCE="$1"

if [ ! -d "$SOURCE" ]; then
  echo "Error: '$SOURCE' is not a directory or does not exist."
  exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP="$(date '+%Y-%m-%d_%H-%M-%S')"
ARCHIVE_NAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="$BACKUP_DIR/$ARCHIVE_NAME"

SOURCE_PARENT="$(dirname "$SOURCE")"
SOURCE_NAME="$(basename "$SOURCE")"

tar -czf "$ARCHIVE_PATH" -C "$SOURCE_PARENT" "$SOURCE_NAME"

if [ $? -ne 0 ]; then
  echo "Error: backup could not be created."
  exit 1
fi

SIZE="$(du -h "$ARCHIVE_PATH" | awk '{print $1}')"
echo "Backup created successfully."
echo "File : $ARCHIVE_NAME"
echo "Path : $ARCHIVE_PATH"
echo "Size : $SIZE"
echo "$(date '+%Y-%m-%d %H:%M:%S') | $ARCHIVE_NAME | $SIZE | $SOURCE" >> "$BACKUP_DIR/backup.log"
echo "Log  : $BACKUP_DIR/backup.log"
