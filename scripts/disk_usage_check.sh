#!/bin/bash

THRESHOLD=80

echo "Checking disk usage..."

df -h | awk 'NR>1 {print $5 " " $6}' | while read output;
do
  usage=$(echo $output | awk '{print $1}' | cut -d'%' -f1)
  partition=$(echo $output | awk '{print $2}')

  if [ $usage -ge $THRESHOLD ]; then
    echo "Warning: Disk usage on $partition is ${usage}%"
  else
    echo "Disk usage on $partition is OK (${usage}%)"
  fi
done
