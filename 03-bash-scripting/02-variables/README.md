# 02 - Variables and Environment Variables

## What is a variable?

A variable stores a value that can be accessed later.

### Creating variables

```bash
PROJECT_NAME="PixelQ"
PORT=3000
```

Important: Bash variable assignment does not allow spaces around `=`.

### Accessing variables

```bash
echo "$PROJECT_NAME"
echo "${PORT}"
```

The `$` symbol expands the variable to its stored value.

Braces are useful when combining variables with additional text.

```bash
echo "${PROJECT_NAME}_api"
```

## Single quotes vs double quotes

```bash
echo "$PROJECT_NAME"
echo '$PROJECT_NAME'
```

- Double quotes allow variable expansion.
- Single quotes preserve literal content.

## Environment variables

Environment variables are passed to child processes.

### Creating an environment variable

```bash
export APP_PORT=3000
```

The `export` command marks a variable for inheritance by child processes.

### Normal variable vs exported variable

| Normal variable | Exported variable |
|---|---|
| Available in current shell | Available in current shell and inherited by child processes |
| `PORT=3000` | `export PORT=3000` |

### Practical test

```bash
MY_PORT=3000
bash -c 'echo "$MY_PORT"'
```

An unexported variable is normally unavailable to the child Bash process.

```bash
export MY_PORT=3000
bash -c 'echo "$MY_PORT"'
```

Expected output:

```text
3000
```

Cleanup:

```bash
unset MY_PORT
```

## Common environment variables

| Variable | Purpose |
|---|---|
| `HOME` | Home directory |
| `USER` | Current user name |
| `SHELL` | Configured login shell |
| `PATH` | Executable search directories |

### Useful commands

```bash
printenv HOME
printenv USER
echo "$PATH"
type git
```

## Default variable values

```bash
echo "${APP_PORT:-3000}"
```

If `APP_PORT` is unset or empty, Bash uses `3000` as the default value.

This expansion does not permanently assign the variable.

## Practical script

File: `variables.sh`

```bash
#!/bin/bash

PROJECT_NAME="PixelQ"
DEFAULT_PORT="${APP_PORT:-3000}"

echo "Project: $PROJECT_NAME"
echo "Port: $DEFAULT_PORT"
echo "User: $USER"
echo "Home: $HOME"
```

Execute:

```bash
bash variables.sh
```

Override configuration for a single command:

```bash
APP_PORT=8080 bash variables.sh
```

## DevOps use cases

Environment variables are commonly used to configure:

- Application ports
- Database connections
- Deployment environments
- AWS CLI configuration
- CI/CD pipelines
- Docker containers

Sensitive values should not be committed directly to public repositories.

## Key takeaways

- Variables store reusable values.
- `$` accesses a variable's value.
- `export` allows child processes to inherit variables.
- Single quotes prevent variable expansion.
- Environment variables separate configuration from application code.
- Default values can be provided using `${VARIABLE:-default}`.