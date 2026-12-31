# 04 - Bash Conditions

## What are conditions?

Conditions allow Bash scripts to make decisions based on whether a test or command succeeds.

Bash supports:

- `if` — checks a condition.
- `else` — executes commands when the condition fails.
- `elif` — checks another condition.
- `fi` — ends the conditional block.

## 1. Basic numeric condition

File: `conditions.sh`

```bash
#!/bin/bash

PORT=3000

if [ "$PORT" -eq 3000 ]; then
    echo "Default application port"
else
    echo "Custom application port"
fi
```

Run:

```bash
bash conditions.sh
```

`-eq` checks numeric equality.

## 2. Multiple conditions

File: `disk-check.sh`

```bash
#!/bin/bash

USAGE=85

if [ "$USAGE" -ge 90 ]; then
    echo "Critical disk usage"
elif [ "$USAGE" -ge 80 ]; then
    echo "Warning: disk usage is high"
else
    echo "Disk usage is normal"
fi
```

Run:

```bash
bash disk-check.sh
```

This simulates disk usage to demonstrate monitoring logic. It does not read actual disk usage.

## 3. File existence check

File: `file-check.sh`

```bash
#!/bin/bash

FILE="README.md"

if [ -f "$FILE" ]; then
    echo "$FILE exists"
else
    echo "$FILE not found"
fi
```

Run:

```bash
bash file-check.sh
```

`-f` checks whether a regular file exists.

## 4. Command availability check

File: `command-check.sh`

```bash
#!/bin/bash

if command -v git >/dev/null 2>&1; then
    echo "Git is installed"
else
    echo "Git is not installed"
fi
```

Run:

```bash
bash command-check.sh
```

- `command -v git` checks whether Git is available.
- `/dev/null` discards output.
- `2>&1` redirects error output to the same destination.
- `if` checks whether the command succeeds.

## Comparison operators

| Operator | Meaning |
| --- | --- |
| `-eq` | Equal |
| `-ne` | Not equal |
| `-gt` | Greater than |
| `-lt` | Less than |
| `-ge` | Greater than or equal |
| `-le` | Less than or equal |
| `-f` | Regular file exists |
| `-d` | Directory exists |
| `-e` | Path exists |
| `-z` | String is empty |
| `-n` | String is not empty |

Spaces around the test brackets are required.

## DevOps use cases

- Validating configuration files before deployment.
- Checking installed dependencies.
- Monitoring resource thresholds.
- Running commands based on conditions.
- Validating deployment prerequisites.
- Automating decision-making in scripts.
