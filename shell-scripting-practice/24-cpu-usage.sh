#!/bin/bash

CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print $2}' | cut -d "." -f1)
CPU_THRESHOLD=2 # In projects we keep it as 75
IP_ADDRESS=$(curl -s http://169.254.169.254/latest/meta-data/local-ipv4)
MESSAGE=""

if [ "$CPU_USAGE" -ge "$CPU_THRESHOLD" ]; then
    MESSAGE+="High CPU usage: $CPU_USAGE % <br>"
fi

echo -e "Message Body: $MESSAGE"

if [ -n "$MESSAGE" ]; then
    sh mail.sh "vijju.vijaykumar.p@gmail.com" "High CPU Usage Alert" "High CPU Usage" "$MESSAGE" "$IP_ADDRESS" "DevOps Team"
fi

# TO_ADDRESS=$1
# SUBJECT=$2
# ALERT_TYPE=$3
# MESSAGE_BODY=$4
# IP_ADDRESS=$5
# TO_TEAM=$6