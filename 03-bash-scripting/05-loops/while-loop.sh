#!/bin/bash

COUNT=1

while [ "$COUNT" -le 5 ]; do
    echo "Health check: $COUNT"
    COUNT=$((COUNT + 1))
done
