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
