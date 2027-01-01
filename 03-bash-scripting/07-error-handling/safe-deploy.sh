#!/bin/bash

set -euo pipefail

APP_NAME="${1:-PixelQ}"
ENVIRONMENT="${2:-development}"

echo "Starting deployment validation"
echo "Application: $APP_NAME"
echo "Environment: $ENVIRONMENT"

if ! command -v docker >/dev/null 2>&1; then
    echo "ERROR: Docker CLI is not installed"
    exit 1
fi

echo "Docker CLI found"

if ! docker info >/dev/null 2>&1; then
    echo "ERROR: Docker daemon is not available"
    exit 1
fi

echo "Docker daemon is available"

echo "Pre-deployment checks passed"
exit 0
