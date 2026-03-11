#!/bin/bash

SERVICE="nginx"

echo "Checking service status for $SERVICE..."

if systemctl is-active --quiet $SERVICE
then
    echo "$SERVICE is running"
else
    echo "$SERVICE is NOT running"
fi
