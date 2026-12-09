#!/bin/bash

DISK_USAGE=$(df -hT | grep -v Filesystem)

while IFS= read -r line
do
    echo -e "Line: $line"
done <<< $DISK_USAGE
