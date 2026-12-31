#!/bin/bash

check_tool() {
    local TOOL="$1"

    if command -v "$TOOL" >/dev/null 2>&1; then
        echo "[OK] $TOOL"
        return 0
    else
        echo "[MISSING] $TOOL"
        return 1
    fi
}

main() {
    local FAILED=0

    echo "Checking deployment requirements..."

    for TOOL in git docker curl; do
        if ! check_tool "$TOOL"; then
            FAILED=1
        fi
    done

    if [ "$FAILED" -ne 0 ]; then
        echo "Validation failed. Deployment stopped."
        return 1
    fi

    echo "All requirements satisfied."
    echo "Ready for deployment."
}

main
