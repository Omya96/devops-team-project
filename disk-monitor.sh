#!/bin/bash

THRESHOLD=80

DISK=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')

echo "Current disk usage: ${DISK}%"

if [ "$DISK" -gt "$THRESHOLD" ]; then
    echo "WARNING: Disk usage is above threshold"
else
    echo "Disk usage is normal"
fi
