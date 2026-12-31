#!/bin/bash

deploy() {
    echo "Application: $1"
    echo "Environment: $2"
    echo "Starting deployment..."
}

deploy "PixelQ" "development"

echo "----------------"

deploy "FinOpsGuard" "production"
