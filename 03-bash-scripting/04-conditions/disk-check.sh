#!/bin/bash

USAGE=95

if [ "$USAGE" -ge 90 ]; then
    echo "Critical disk usage"
elif [ "$USAGE" -ge 80 ]; then
    echo "Warning: disk usage is high"
else
    echo "Disk usage is normal"
fi
