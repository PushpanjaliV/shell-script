#!/bin/bash

DISK_USAGE=$(df -hT | grep -vE 'tmp|File')
DISK_THRESHOLD=1
message=""

while IFS= read line
do
    usage=$(echo $line | awk '{print $6F}' | cut -d % -f1)
    partition=$(echo $line | awk '{print $1F}')
    if [ $usage -ge $DISK_THRESHOLD ]
    then
        message+="High Disk Usage on $partition: $usage <br>"
    fi
done <<< $DISK_USAGE

echo -e "Message: $message"

#echo "$message" | mail -s "High Disk Usage" info@joindevops.com

sh mail.sh "DevOps Team" "High Disk Usage" "$message" "info@joindevops.com" "ALERT High Disk Usage"


#Disk Usage Monitoring Shell Script. It checks disk usage on the Linux server and sends an email alert when a partition reaches the configured threshold.
# grep -vE 'tmp|File'
# grep – Searches for matching text.
# -v – Excludes matching lines instead of displaying them.
# -E – Enables extended regular expressions.
# 'tmp|File' – Matches lines containing either tmp or File.