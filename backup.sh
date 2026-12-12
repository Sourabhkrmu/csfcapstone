#!/bin/bash
# Author: Sourabh | Roll No: 2601010190

if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

if [ ! -d "$1" ]; then
    echo "Error: Folder does not exist: $1"
    exit 1
fi

backup_dir="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$backup_dir"

timestamp=$(date +"%Y-%m-%d_%H-%M-%S")
backup_file="$backup_dir/backup_${timestamp}.tar.gz"

if tar -czf "$backup_file" -C "$(dirname "$1")" "$(basename "$1")"; then
    size=$(du -h "$backup_file" | awk '{print $1}')
    echo "Backup successful: $backup_file"
    echo "Backup size: $size"
    echo "$timestamp SUCCESS $backup_file ($size)" >> "$backup_dir/backup.log"
else
    echo "Error: Backup failed."
    echo "$timestamp FAILED $1" >> "$backup_dir/backup.log"
    exit 1
fi
