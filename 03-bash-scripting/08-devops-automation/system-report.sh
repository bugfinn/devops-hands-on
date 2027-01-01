#!/bin/bash

set -euo pipefail

show_heading() {
    echo
    echo "===== $1 ====="
}

show_heading "SYSTEM INFORMATION"

echo "Hostname: $(hostname)"
echo "Operating System: $(uname -s)"
echo "Kernel: $(uname -r)"

show_heading "DISK USAGE"

df -h /

show_heading "MEMORY USAGE"

free -h

show_heading "AVAILABLE DEVOPS TOOLS"

for TOOL in git docker curl terraform; do
    if command -v "$TOOL" >/dev/null 2>&1; then
        echo "[AVAILABLE] $TOOL"
    else
        echo "[NOT FOUND] $TOOL"
    fi
done

show_heading "REPORT COMPLETED"
