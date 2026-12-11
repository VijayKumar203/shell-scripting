#!/bin/bash

RAM_USAGE=$(free -m | grep Mem)
RAM_USED=$(echo $RAM_USAGE | awk '{print $3}')
RAM_TOTAL=$(echo $RAM_USAGE | awk '{print $2}')
RAM_USAGE_PERCENTAGE=$(($RAM_USED*100/$RAM_TOTAL))

RAM_THRESHOLD=25 # In projects we keep it as 75
IP_ADDRESS=$(curl -s http://169.254.169.254/latest/meta-data/local-ipv4)
MESSAGE=""

if [ $RAM_USAGE_PERCENTAGE -ge $RAM_THRESHOLD ]; then
    MESSAGE+="High RAM usage: $RAM_USAGE_PERCENTAGE % <br>" # escaping
fi

echo -e "Message Body: $MESSAGE"

if [ -n "$MESSAGE" ]; then
    sh mail.sh "vijju.vijaykumar.p@gmail.com" "High RAM Usage Alert" "High RAM Usage" "$MESSAGE" "$IP_ADDRESS" "DevOps Team"
    echo "Some Message is there"
fi

# TO_ADDRESS=$1
# SUBJECT=$2
# ALERT_TYPE=$3
# MESSAGE_BODY=$4
# IP_ADDRESS=$5
# TO_TEAM=$6