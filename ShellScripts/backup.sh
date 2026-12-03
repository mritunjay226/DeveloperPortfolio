#!/bin/bash
# Author: <Your Name> (<Roll Number>)
# Description: Creates a timestamped compressed backup of a given folder.

if [ -z "$1" ]; then
  echo "Usage: ./backup.sh <folder>"
  exit 1
fi

SOURCE_DIR="$1"

if [ ! -d "$SOURCE_DIR" ]; then
  echo "Error: Folder '$SOURCE_DIR' does not exist."
  exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
ARCHIVE_NAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="${BACKUP_DIR}/${ARCHIVE_NAME}"

tar -czf "$ARCHIVE_PATH" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")"

SIZE=$(du -h "$ARCHIVE_PATH" | awk '{print $1}')
echo "Backup successful: ${ARCHIVE_NAME} (${SIZE})"
echo "[$(date '+%Y-%m-%d %H:%M:%S')] SUCCESS: ${ARCHIVE_NAME} (${SIZE}) from ${SOURCE_DIR}" >> "${BACKUP_DIR}/backup.log"
EOF
