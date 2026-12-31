#!/bin/bash

check_file() {
    local FILE="$1"

    if [ -f "$FILE" ]; then
        echo "$FILE exists"
    else
        echo "$FILE not found"
    fi
}

check_file "README.md"
check_file "config.yml"
