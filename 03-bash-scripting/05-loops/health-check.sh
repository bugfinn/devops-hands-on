#!/bin/bash

URL="http://127.0.0.1:3000"
MAX_ATTEMPTS=3

for ATTEMPT in $(seq 1 "$MAX_ATTEMPTS"); do
    echo "Checking service: attempt $ATTEMPT"

    if curl -fsS "$URL" >/dev/null; then
        echo "Service is healthy"
        exit 0
    fi

    echo "Service unavailable, retrying..."
    sleep 2
done

echo "Service health check failed"
exit 1
