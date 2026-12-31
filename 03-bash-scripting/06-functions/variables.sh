#!/bin/bash

ENV="production"

show_config() {
    local PORT=3000

    echo "Environment: $ENV"
    echo "Port inside function: $PORT"
}

show_config

echo "Environment outside: $ENV"
echo "Port outside: $PORT"
