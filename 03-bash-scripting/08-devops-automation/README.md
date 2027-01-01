
# 08 - Practical DevOps Automation

## Introduction

Bash scripting can automate repetitive Linux and DevOps tasks.

This topic combines previously learned concepts:

- Variables and arguments.
- Conditions.
- Loops.
- Functions.
- Exit codes.
- Error handling.
- Linux system commands.

## 1. Linux system report

File: `system-report.sh`

```bash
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
```

Run:

```bash
bash system-report.sh
```

This script collects basic system information, disk usage,
memory usage and the availability of common DevOps tools.

### Commands used

| Command | Purpose |
| --- | --- |
| `hostname` | Displays machine hostname |
| `uname -s` | Displays OS name |
| `uname -r` | Displays kernel version |
| `df -h /` | Shows root filesystem disk usage |
| `free -h` | Shows memory and swap usage |
| `command -v` | Checks command availability |

## 2. Deployment preflight validation

File: `deployment-check.sh`

```bash
#!/bin/bash

set -euo pipefail

APP_NAME="${1:-}"
ENVIRONMENT="${2:-}"

log() {
    echo "[INFO] $1"
}

error() {
    echo "[ERROR] $1" >&2
}

check_tool() {
    local TOOL="$1"

    if command -v "$TOOL" >/dev/null 2>&1; then
        log "$TOOL is available"
        return 0
    else
        error "$TOOL is not installed"
        return 1
    fi
}

main() {
    local FAILED=0

    if [ -z "$APP_NAME" ] || [ -z "$ENVIRONMENT" ]; then
        error "Usage: bash deployment-check.sh APP_NAME ENVIRONMENT"
        return 1
    fi

    if [ "$ENVIRONMENT" != "development" ] &&
       [ "$ENVIRONMENT" != "staging" ] &&
       [ "$ENVIRONMENT" != "production" ]; then
        error "Invalid environment"
        return 1
    fi

    log "Application: $APP_NAME"
    log "Environment: $ENVIRONMENT"

    log "Checking required tools..."

    for TOOL in git docker curl; do
        if ! check_tool "$TOOL"; then
            FAILED=1
        fi
    done

    if [ "$FAILED" -ne 0 ]; then
        error "Pre-deployment validation failed"
        return 1
    fi

    if ! docker info >/dev/null 2>&1; then
        error "Docker daemon is not accessible"
        return 1
    fi

    log "Docker daemon is accessible"
    log "All checks passed"
    log "Ready to start deployment"

    return 0
}

main "$@"
```

Run:

```bash
bash deployment-check.sh PixelQ development
```

Other examples:

```bash
bash deployment-check.sh FinOpsGuard production
bash deployment-check.sh PixelQ staging
```

The script validates:

1. Required arguments.
2. Valid deployment environment.
3. Availability of Git, Docker and curl.
4. Accessibility of the Docker daemon.

It does not perform an actual deployment or modify
infrastructure.

## 3. Executable scripts

Give scripts execute permission:

```bash
chmod +x system-report.sh deployment-check.sh
```

Run directly:

```bash
./system-report.sh
./deployment-check.sh PixelQ development
```

`chmod +x` adds execute permission to a file.

`./` executes a script from the current directory.

## Bash concepts used

| Concept | Application |
| --- | --- |
| Variables | Store application and environment |
| Arguments | Accept application configuration |
| Functions | Reuse logging and validation |
| Conditions | Validate inputs and dependencies |
| Loops | Check multiple tools |
| Exit codes | Report success or failure |
| Strict mode | Improve error detection |
| Linux commands | Collect system information |

## DevOps applications

- Linux server health reporting.
- Deployment prerequisite validation.
- Infrastructure automation.
- CI/CD pipeline preparation.
- Dependency validation.
- Repetitive administrative tasks.

## Important

These scripts demonstrate local automation and
pre-deployment validation.

They do not deploy applications, modify AWS
infrastructure, or push Docker images to a registry.
