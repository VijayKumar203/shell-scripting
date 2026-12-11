#!/bin/bash

RAM_USAGE=$(free -m | grep Mem)
RAM_USED=$(echo $RAM_USAGE | awk '{print $3}')
RAM_TOTAL=$(echo $RAM_USAGE | awk '{print $2}')
RAM_PERCENTAGE=$((($RAM_USED/$RAM_TOTAL)*100))

echo "RAM USAGE: $RAM_USAGE MB"
echo "RAM USED: $RAM_USED MB"
echo "RAM TOTAL: $RAM_TOTAL MB"
echo "RAM Percentage: $RAM_PERCENTAGE %"
# RAM_THRESHOLD=2 # In projects we keep it as 75
# IP_ADDRESS=$(curl -s http://169.254.169.254/latest/meta-data/local-ipv4)
# PUBLIC_IP_ADDRESS=$(curl -s http://169.254.169.254/latest/meta-data/public-ipv4)
# MESSAGE=""

# while IFS= read -r line
# do
#     USAGE=$(echo $line | awk '{print $6}' | cut -d "%" -f1)
#     PARTITION=$(echo $line | awk '{print $7}')
#     if [ $USAGE -ge $DISK_THRESHOLD ]; then
#         MESSAGE+="High Disk usage on $PARTITION: $USAGE % <br>" # escaping
#     fi
# done <<< $DISK_USAGE

# echo -e "Message Body: $MESSAGE"

# sh mail.sh "vijju.vijaykumar.p@gmail.com" "High Disk Usage Alert" "High Disk Usage" "$MESSAGE" "$IP_ADDRESS" "DevOps Team"

# # TO_ADDRESS=$1
# # SUBJECT=$2
# # ALERT_TYPE=$3
# # MESSAGE_BODY=$4
# # IP_ADDRESS=$5