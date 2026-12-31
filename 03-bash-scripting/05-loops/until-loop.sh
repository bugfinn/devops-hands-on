#!/bin/bash

COUNT=1

until [ "$COUNT" -gt 3 ]; do
    echo "Waiting for service: attempt $COUNT"
    COUNT=$((COUNT + 1))
done

echo "Finished waiting"
