#!/bin/bash

check_dependency() {
    local TOOL="$1"

    if command -v "$TOOL" >/dev/null 2>&1; then
        echo "$TOOL is installed"
        return 0
    else
        echo "$TOOL is not installed"
        return 1
    fi
}

if check_dependency git; then
    echo "Git validation passed"
else
    echo "Git validation failed"
fi
