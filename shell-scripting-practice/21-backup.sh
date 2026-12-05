#!/bin/bash

R="\e[31m"
G="\e[32m"
Y="\e[33m"
B="\e[44m"
N="\e[0m"
USERID=$(id -u)
SOURCE_DIR=$1
DEST_DIR=$2
DAYS=${3:-14} # check days if not provided considered as 14 days

LOGS_FOLDER="/var/log/shell-script"
SCRIPT_NAME=$( echo $0 | cut -d "." -f1 )
LOG_FILE="$LOGS_FOLDER/$SCRIPT_NAME.log"

if [ $USERID -ne 0 ]; then
    echo -e $R"ERROR:: Please run this script with root privelege $N"
    exit 1 # failure is other than 0 means 1-127 -> FAILURE and 0 -> SUCCESS
fi

mkdir -p $LOGS_FOLDER
echo "Script start executed at: $(date)" | tee -a $LOG_FILE 

USAGE(){
    echo -e "$R USAGE:: sudo sh 24-backup.sh <SOURCE_DIR> <DEST_DIR> <DAYS>[optional, default 14 days] $N"
    exit 1
}

### Check SOURCE_DIR and DEST_DIR passed or not ####
if [ $# -lt 2 ]; then
    USAGE
fi

if [ ! -d $SOURCE_DIR ]; then # [-d $SOURCE_DIR] Checks whether that directory is present or not
    echo -e "$R Error: $SOURCE_DIR does not exist"
    exit 1
fi

if [ ! -d $DEST_DIR ]; then # [-d $DEST_DIR] Checks whether that directory is present or not
    echo -e "$R Error: $DEST_DIR does not exist"
    exit 1
fi

### Find the files ####
FILES_TO_BACKUP=$(find $SOURCE_DIR -name "*.log" -type f -mtime +$DAYS) # find <where-to-find> -name "*.log" -mtime +14

if [ ! -z "$FILES_TO_BACKUP" ]; then
    echo -e "$Y INFO: Found files to backup from $SOURCE_DIR older than $DAYS days"
fi
