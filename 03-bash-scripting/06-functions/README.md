# 06 - Bash Functions

## What are functions?

Functions are reusable blocks of commands that can be
defined once and executed multiple times.

They reduce code duplication and improve readability,
maintainability and organization.

## Basic syntax

```bash
function_name() {
    command
}

function_name
```

Defining a function does not execute it. The function
must be called by its name.

## 1. Basic function

File: `basic.sh`

```bash
#!/bin/bash

greet() {
    echo "Hello from Bash"
}

greet
greet
greet
```

Run:

```bash
bash basic.sh
```

## 2. Function arguments

File: `arguments.sh`

```bash
#!/bin/bash

deploy() {
    echo "Application: $1"
    echo "Environment: $2"
    echo "Starting deployment..."
}

deploy "PixelQ" "development"
deploy "FinOpsGuard" "production"
```

Inside a function:

- `$1` represents the first argument.
- `$2` represents the second argument.
- `$#` represents the number of arguments.
- `$@` represents all arguments.

Function arguments are separate from the script's
positional arguments while the function is executing.

Run:

```bash
bash arguments.sh
```

## 3. Local and global variables

File: `variables.sh`

```bash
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
```

- Global variables are accessible throughout the script.
- Local variables are limited to the function scope.
- `local` prevents accidental modification of global
  variables with the same name.

Run:

```bash
bash variables.sh
```

## 4. Reusable file validation

File: `validate.sh`

```bash
#!/bin/bash

check_file() {
    local FILE="$1"

    if [ -f "$FILE" ]; then
        echo "$FILE exists"
    else
        echo "$FILE not found"
    fi
}

check_file "README.md"
check_file "config.yml"
```

The same validation logic can be reused for multiple
files without duplicating the condition.

Run:

```bash
bash validate.sh
```

## 5. Function return status

File: `dependency-check.sh`

```bash
#!/bin/bash

check_dependency() {
    local TOOL="$1"

    if command -v "$TOOL" >/dev/null 2>&1; then
        echo "$TOOL is installed"
        return 0
    else
        echo "$TOOL is not installed"
        return 1
    fi
}

if check_dependency git; then
    echo "Git validation passed"
else
    echo "Git validation failed"
fi
```

- `return 0` indicates successful execution.
- `return 1` indicates failure.
- `return` ends the current function.
- `exit` terminates the script.

Run:

```bash
bash dependency-check.sh
```

## 6. Practical deployment preflight

File: `preflight.sh`

```bash
#!/bin/bash

check_tool() {
    local TOOL="$1"

    if command -v "$TOOL" >/dev/null 2>&1; then
        echo "[OK] $TOOL"
        return 0
    else
        echo "[MISSING] $TOOL"
        return 1
    fi
}

main() {
    local FAILED=0

    echo "Checking deployment requirements..."

    for TOOL in git docker curl; do
        if ! check_tool "$TOOL"; then
            FAILED=1
        fi
    done

    if [ "$FAILED" -ne 0 ]; then
        echo "Validation failed. Deployment stopped."
        return 1
    fi

    echo "All requirements satisfied."
    echo "Ready for deployment."
}

main
```

Run:

```bash
bash preflight.sh
echo $?
```

The script validates command availability before a
simulated deployment.

The `!` operator reverses the command's success status.

This checks the Docker CLI, not the Docker daemon.

## Functions vs repeated code

| Without functions | With functions |
| --- | --- |
| Repeated commands | Reusable logic |
| Harder maintenance | Centralized changes |
| More duplication | Cleaner scripts |
| Harder testing | Individual function testing |

## DevOps use cases

- Validating deployment dependencies.
- Checking configuration files.
- Reusing logging logic.
- Performing service health checks.
- Organizing deployment scripts.
- Creating reusable infrastructure automation.
