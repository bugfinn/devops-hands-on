# 03 - User Input and Arguments

## User input

The `read` command accepts input from the user and stores it in a variable.

```bash
read -p "Enter project name: " project
echo "Project: $project"
```

### Command explanation

| Component | Purpose |
|---|---|
| `read` | Reads user input |
| `-p` | Displays a prompt |
| `project` | Stores the entered value |

## Practical user input script

File: `input.sh`

```bash
#!/bin/bash

read -p "Enter project name: " project
read -p "Enter environment: " environment

echo "Project: $project"
echo "Environment: $environment"
```

Execute:

```bash
bash input.sh
```

The script waits for user input before continuing.

## Positional arguments

Arguments can be passed to a script when it is executed.

```bash
bash deploy.sh PixelQ development
```

### Special variables

| Variable | Purpose |
|---|---|
| `$0` | Script name or invocation path |
| `$1` | First argument |
| `$2` | Second argument |
| `$3` | Third argument |
| `$#` | Total number of arguments |
| `"$@"` | All arguments as separate values |

## Practical argument script

File: `arguments.sh`

```bash
#!/bin/bash

echo "Script: $0"
echo "Project: $1"
echo "Environment: $2"
echo "Total arguments: $#"
```

Execute:

```bash
bash arguments.sh PixelQ development
```

Expected output:

```text
Script: arguments.sh
Project: PixelQ
Environment: development
Total arguments: 2
```

## Arguments containing spaces

```bash
bash arguments.sh "PixelQ API" development
```

Quotes preserve multiple words as a single argument.

## User input vs arguments

| User input | Positional arguments |
|---|---|
| Requested during execution | Provided when starting the script |
| Interactive | Automation-friendly |
| Suitable for manual scripts | Suitable for CI/CD and automation |

## DevOps use cases

Arguments can be used to select:

- Deployment environment
- Application name
- Docker image tag
- AWS region
- Configuration file

Example deployment command:

```bash
./deploy.sh staging
```

The same script can receive different values without modifying its source code.

## Key takeaways

- `read` accepts interactive user input.
- Positional arguments are passed during script execution.
- `$1`, `$2` and `$3` access individual arguments.
- `$#` returns the total argument count.
- `"$@"` preserves all arguments as separate values.
- Arguments are useful for non-interactive automation.