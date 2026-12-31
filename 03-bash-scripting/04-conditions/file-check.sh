#!/bin/bash

FILE="README.md"

if [ -f "$FILE" ]; then
    echo "$FILE exists"
else
    echo "$FILE not found"
fi
