#!/bin/bash

PORT=3000

if [ "$PORT" -eq 3000 ]; then
    echo "Default application port"
else
    echo "Custom application port"
fi
