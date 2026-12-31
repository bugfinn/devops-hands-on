# 05 - Bash Loops

## What are loops?

Loops allow Bash to execute commands repeatedly without
duplicating the same instructions.

Common loop types:

- `for`: iterates over a sequence or list.
- `while`: repeats while a condition is true.
- `until`: repeats until a condition becomes true.

## 1. For loop

File: `for-loop.sh`

```bash
for ENV in dev staging production; do
    echo "Deploying to $ENV"
done
```

Each iteration assigns the next item to the `ENV` variable.

Run:

```bash
bash for-loop.sh
```

## 2. Number sequences

File: `numbers.sh`

```bash
for NUMBER in {1..5}; do
    echo "Attempt: $NUMBER"
done
```

Brace expansion `{1..5}` generates numbers from 1 to 5.

Run:

```bash
bash numbers.sh
```

## 3. While loop

File: `while-loop.sh`

```bash
COUNT=1

while [ "$COUNT" -le 5 ]; do
    echo "Health check: $COUNT"
    COUNT=$((COUNT + 1))
done
```

The loop continues while the condition is true.

`$((COUNT + 1))` performs arithmetic and increases the
counter to prevent an infinite loop.

Run:

```bash
bash while-loop.sh
```

## 4. Until loop

File: `until-loop.sh`

```bash
COUNT=1

until [ "$COUNT" -gt 3 ]; do
    echo "Waiting for service: attempt $COUNT"
    COUNT=$((COUNT + 1))
done

echo "Finished waiting"
```

The loop repeats while the condition is false and stops
when it becomes true.

Run:

```bash
bash until-loop.sh
```

## 5. HTTP health check with retries

File: `health-check.sh`

```bash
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
```

Start a temporary HTTP server in another terminal:

```bash
python3 -m http.server 3000 --bind 127.0.0.1
```

Run the health check:

```bash
bash health-check.sh
```

Stop the temporary server with `Ctrl+C` to test failure.

Check the script's exit status immediately after running:

```bash
bash health-check.sh
echo $?
```

### Commands used

| Command | Purpose |
| --- | --- |
| `seq` | Generates number sequences |
| `$(...)` | Command substitution |
| `curl` | Sends HTTP requests |
| `sleep` | Waits between attempts |
| `exit 0` | Indicates success |
| `exit 1` | Indicates failure |

## While vs Until

| Loop | Execution continues when |
| --- | --- |
| `while` | Condition is true |
| `until` | Condition is false |

## DevOps use cases

- Retrying failed HTTP requests.
- Checking multiple deployment environments.
- Performing repeated health checks.
- Processing multiple configuration files.
- Waiting for services to become available.
- Automating repetitive infrastructure tasks.

The example deployment and waiting scripts simulate behavior.
The HTTP health check sends real requests to a local
test server and does not modify infrastructure.
