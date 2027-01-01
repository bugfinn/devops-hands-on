#!/bin/bash

echo "Starting script"

if [ -f "README.md" ]; then
    echo "README found"
    exit 0
else
    echo "README missing"
    exit 1
fi

echo "This line will not execute"
