#!/bin/bash

R="\e[31m"
G="\e[32m"
Y="\e[33m"
B="\e[44m"
N="\e[0m"
USERID=$(id -u)

LOGS_FOLDER="/var/log/shell-script"
SCRIPT_NAME=$( echo $0 | cut -d "." -f1 )
LOG_FILE="$LOGS_FOLDER/$SCRIPT_NAME.log"

if [ $USERID -ne 0 ]; then
    echo -e $R"ERROR:: Please run this script with root privelege $N"
    exit 1 # failure is other than 0 means 1-127 -> FAILURE and 0 -> SUCCESS
fi

mkdir -p $LOGS_FOLDER
echo "Script start executed at: $(date)" | tee -a $LOG_FILE 

SOURCE_DIR=/home/ec2-user/source-dir

if [ ! -d $SOURCE_DIR ]; then # [-d $SOURCE_DIR] Checks whether that directory is present or not
    echo -e "$R Error: $SOURCE_DIR does not exist"
    exit 1
fi

# How to create a file in a specific old date
# touch -d 20250801 user.log
FILES_TO_DELETE=$(find $SOURCE_DIR -name "*.log" -type f -mtime +14) # find <where-to-find> -name "*.log" -mtime +14
# How to check how much storage is using that particular file
# du -sh <complete-file-path>

while IFS= read -r filepath # Internal Field Separator IFS 
do
    echo "Deleting the file: $filepath"
    rm -rf $filepath
    echo "Deleted the file: $filepath"
done <<< $FILES_TO_DELETE   # Reads input from a file
# <   → Read from a file.
# <<< → Pass a string.

# sudo sh 20-delete-old-logs.sh