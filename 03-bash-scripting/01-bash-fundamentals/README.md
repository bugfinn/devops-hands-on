# 01 - Bash Fundamentals

## What is Bash?

Bash stands for Bourne Again Shell.

It is a command-line interpreter that reads and executes commands.

A shell provides an interface between the user and the operating system.

## Terminal vs Shell vs Bash

| Component | Purpose |
|---|---|
| Terminal | Interface for entering commands |
| Shell | Interprets commands |
| Bash | A specific shell implementation |
| Bash script | A file containing Bash instructions |

## What is Bash scripting?

Bash scripting is the process of storing commands and instructions inside a file to automate or simplify tasks.

Bash scripts commonly use the `.sh` file extension.

## Why Bash in DevOps?

Bash is commonly used for:

- Server administration
- Deployment automation
- Health checks
- Log processing
- Backup automation
- Docker management
- CI/CD pipelines
- AWS CLI automation

## First Bash script

Create a script named `hello.sh`.

```bash
#!/bin/bash

echo "Hello from Bash!"
echo "Current user:"
whoami

echo "Current directory:"
pwd

echo "Current date:"
date
```

### Script explanation

| Command | Purpose |
|---|---|
| `#!/bin/bash` | Specifies the Bash interpreter for direct execution |
| `echo` | Prints text |
| `whoami` | Displays the current username |
| `pwd` | Displays the current working directory |
| `date` | Displays the current date and time |

## Shebang

The first line of a script can specify its interpreter.

```bash
#!/bin/bash
```

This is called a shebang.

It tells the operating system which interpreter should execute the script when running the file directly.

## Executing a Bash script

### Method 1 - Using the Bash interpreter

```bash
bash hello.sh
```

This explicitly executes the script using Bash.

### Method 2 - Direct execution

Check file permissions:

```bash
ls -l hello.sh
```

Add execution permission:

```bash
chmod +x hello.sh
```

Execute the script:

```bash
./hello.sh
```

### Command explanation

| Command | Purpose |
|---|---|
| `bash hello.sh` | Executes the script using Bash |
| `ls -l` | Displays detailed file information and permissions |
| `chmod +x` | Adds execution permission |
| `./hello.sh` | Executes the script from the current directory |

## Execution flow

```text
User executes script
         |
Bash interpreter reads file
         |
Commands execute sequentially
         |
Output appears in terminal
```

By default, Bash may continue executing subsequent commands even if a previous command fails.

## Key takeaways

- Bash is a shell and command interpreter.
- Bash scripting combines commands inside reusable files.
- The shebang specifies the interpreter for direct execution.
- Scripts can be executed using `bash` or directly with execute permission.
- Bash is widely used for DevOps automation.
- Commands normally execute sequentially.
