
# 07 - Exit Codes and Error Handling

## What are exit codes?

Every command returns an exit status after execution.

- `0` means success.
- Non-zero means failure.

The special variable `$?` contains the exit status of the last executed command.

Example:

```bash
ls
echo $?
```

## 1. Exit codes

File: `exit-demo.sh`

```bash
#!/bin/bash

echo "Starting script"

if [ -f "README.md" ]; then
    echo "README found"
    exit 0
else
    echo "README missing"
    exit 1
fi

echo "This line will not execute"
```

Run:

```bash
bash exit-demo.sh
echo $?
```

`exit` terminates the entire script.

## 2. Stop on failure with set -e

File: `stop-on-error.sh`

```bash
#!/bin/bash

set -e

echo "Step 1: Starting"
ls /nonexistent-folder
echo "Step 2: This should not run"
```

`set -e` stops the script when a command fails in many ordinary execution contexts.

## 3. Undefined variables with set -u

File: `undefined-variable.sh`

```bash
#!/bin/bash

set -u

echo "Application: $APP_NAME"
echo "Deployment finished"
```

`set -u` reports an error when an unset variable is expanded.

## 4. Pipeline failure with pipefail

```bash
set -o pipefail

ls /nonexistent-folder | grep "test"
echo $?
```

Normally, a pipeline's status comes from its last command.

`pipefail` allows the pipeline to report a failure when an earlier command fails.

## 5. Strict mode

```bash
set -euo pipefail
```

- `-e`: stop on many command failures.
- `-u`: catch unset variables.
- `-o pipefail`: detect pipeline failures.

Strict mode is a useful baseline, not a replacement for explicit error handling.

## 6. Safe deployment validation

File: `safe-deploy.sh`

```bash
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
```

Run:

```bash
bash safe-deploy.sh
bash safe-deploy.sh FinOpsGuard production
```

This script validates Docker availability. It does not perform a deployment.

## DevOps use cases

- Stopping deployment after failed commands.
- Catching missing configuration variables.
- Detecting failed pipelines.
- Returning meaningful script statuses.
- Preventing later steps from running after critical failures.
