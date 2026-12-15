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
# LOG_FILE="$LOGS_FOLDER/$SCRIPT_NAME.log"
LOG_FILE="$LOGS_FOLDER/backup.log" # modified to run the script as command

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
FILES_TO_BACKUP=$(find $SOURCE_DIR -name "*.log" -type f -mtime +$DAYS) # find command to find the files older than 14 days and store in variable FILES_TO_BACKUP

if [ ! -z "$FILES_TO_BACKUP" ]; then # Checks whether the variable is empty or not
    echo -e "$Y INFO: Found files to backup from $SOURCE_DIR older than $DAYS days"
    TIME_STAMP=$(date +%F-%H-%M)
    ZIP_FILE="$DEST_DIR/backup-$TIME_STAMP.zip"
    echo -e "$Y Zip file name: $ZIP_FILE $N"

    # Need to install zip package if not installed
    # Check zip package installed or not
    dnf list installed zip
    if [ $? -ne 0 ]; then
        echo -e "$Y INFO: zip package is not installed, installing zip package $N"
        dnf install zip -y
        if [ $? -ne 0 ]; then
            echo -e "$R ERROR: zip package installation is failed $N"
            exit 1
        else
            echo -e "$G INFO: zip package installation is successful $N"
        fi
    else
        echo -e "$G INFO: zip package is already installed $N"
    fi

    find $FILES_TO_BACKUP | zip -@ -j "$ZIP_FILE" # zip the files and store in destination directory

    ### Check Archival is successful or not ####
    if [ -f $ZIP_FILE ]; then
        echo -e "$G INFO: Archival is successful $N"

        ### Delete the files after successful archival ####
        while IFS= read -r filepath
        do
            echo -e "Deleting the file : $filepath"
            rm -rf $filepath
            echo -e "$G INFO: Deleted the file : $filepath $N"
        done <<< $FILES_TO_BACKUP
    else
        echo -e "$R ERROR: Archival is failed $N"
    fi
else
    echo -e "INFO: No files found to backup from $SOURCE_DIR older than $DAYS days $Y SKIPPING Archiving $N"
fi

# sudo sh 21-backup.sh /home/ec2-user/source-dir /home/ec2-user/destination-dir 20