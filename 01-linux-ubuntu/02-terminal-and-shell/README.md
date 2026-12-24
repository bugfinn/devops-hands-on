# 02 — Terminal and Shell

## Overview

The terminal provides an interface for interacting with the operating system through commands.

The shell interprets those commands and executes them.

Common Linux shells:

- Bash
- Zsh
- Fish
- Dash

### Basic workflow

```text
User → Terminal → Shell → Linux Kernel
```

## 1. Checking the current shell

```bash
# Configured login shell
echo $SHELL

# Name of the current shell/process
echo $0

# Installed shells
cat /etc/shells
```

`$SHELL` and `$0` may differ.

## 2. Basic terminal commands

```bash
# Current working directory
pwd

# Display formatted text
printf "Hello, Linux!\n"

# Clear terminal display
clear

# Current username
whoami

# System hostname
hostname
```

- `pwd` — Print Working Directory.
- `printf` — Prints formatted text.
- `\n` — Inserts a newline.

## 3. Environment variables

Environment variables provide configuration information to programs and processes.

```bash
# Home directory
echo $HOME

# Current username
echo $USER

# Current working directory
echo $PWD

# Configured shell
echo $SHELL

# Executable search directories
echo $PATH
```

### Common variables

| Variable | Purpose |
|---|---|
| `$HOME` | User's home directory |
| `$USER` | Current username |
| `$PWD` | Current working directory |
| `$SHELL` | Configured login shell |
| `$PATH` | Executable search directories |

### Create a shell variable

```bash
PROJECT="devops-hands-on"

# Display its value
echo "$PROJECT"
```

### Export a variable

```bash
export PROJECT="devops-hands-on"

# Verify
env | grep PROJECT
```

- Shell variables are available in the current shell.
- Exported variables are inherited by newly created child processes.

### Remove a variable

```bash
unset PROJECT

# Verify removal
echo "$PROJECT"
```

### Practical DevOps examples

```bash
export APP_ENV="development"
export PORT="3000"

echo "$APP_ENV"
echo "$PORT"

# Cleanup
unset APP_ENV
unset PORT
```

Environment variables are commonly used for application configuration, ports, cloud regions and runtime settings.

## 4. env vs set

```bash
# Display exported environment variables
env

# Display current shell variables, functions and shell state
set
```

| Command | Purpose |
|---|---|
| `env` | Displays environment variables |
| `set` | Displays current shell variables, functions and settings |
| `export` | Exports variables to child processes |
| `unset` | Removes variables or functions |

## 5. PATH

PATH is an environment variable containing directories that the shell searches when resolving external executables.

```bash
echo $PATH
```

Directories are separated by a colon (`:`).

Example:

```text
/usr/local/bin:/usr/bin:/bin
```

When running:

```bash
git status
```

The shell resolves `git` and executes it with `status` as an argument.

```text
git status
    ↓
Shell searches PATH
    ↓
Finds Git executable
    ↓
Executes Git with "status" argument
```

### Find executable locations

```bash
which git
which docker
which ls
```

### Identify command types

```bash
type cd
type ls
type git
type pwd
```

### Display all known resolutions

```bash
type -a ls
type -a git
```

| Command | Purpose |
|---|---|
| `which` | Locates executables in PATH |
| `type` | Explains how the shell resolves a command |
| `type -a` | Displays all known resolutions |

## 6. Shell built-ins, executables and aliases

### Shell built-in

A command implemented directly by the shell.

```bash
type cd
```

Example:

```text
cd is a shell builtin
```

`cd` changes the current shell's working directory.

### External executable

A separate executable file.

```bash
type git
```

### Alias

A shortcut that substitutes another command.

```bash
type ls
```

Example:

```text
ls is aliased to 'ls --color=auto'
```

Aliases depend on the current shell configuration.

## 7. Creating aliases

```bash
# Create temporary aliases
alias gst='git status'
alias ll='ls -lah'
alias dc='docker compose'

# Test
gst
ll

# Display aliases
alias

# Inspect a specific alias
alias gst

# Remove aliases
unalias gst
unalias ll
unalias dc
```

Aliases created directly in the terminal are temporary unless saved in an appropriate shell configuration file.

## 8. Command history

```bash
# Display command history
history

# Display last 10 entries
history | tail -10

# Search previous Docker commands
history | grep docker

# Search previous Git commands
history | grep git
```

### History shortcuts

```bash
# Execute previous command
!!

# Execute most recent command beginning with git
!git
```

**Warning:** History expansion executes the recalled command. Avoid using it blindly with destructive commands.

### Pipe (`|`)

A pipe passes the output of one command to the input of another.

```bash
history | tail -10
```

```text
history → tail -10 → Last 10 entries
```

Pipes are useful for filtering logs, searching output and troubleshooting services.

## 9. Bash configuration files

```bash
# Find Bash-related files
ls -la ~ | grep bash

# Read Bash configuration
cat ~/.bashrc

# Read profile configuration
cat ~/.profile
```

| File | Purpose |
|---|---|
| `~/.bashrc` | Interactive non-login Bash configuration |
| `~/.profile` | User login-session configuration |
| `~/.bash_logout` | Bash login-shell exit commands |
| `~/.bash_history` | Commonly used persistent Bash history file |

Actual loading behavior depends on shell type and configuration.

These files can configure:

- Aliases
- Environment variables
- PATH
- Terminal appearance
- Shell functions
- Custom shortcuts

## 10. source command

`source` executes commands from a file in the current shell.

### Practical example

```bash
# Create a temporary file
printf 'MESSAGE="Hello from Bash"\n' > demo.sh

# Read file
cat demo.sh

# Run in separate Bash process
bash demo.sh

# Execute in current shell
source demo.sh

# Check variable
echo "$MESSAGE"

# Cleanup
unset MESSAGE
rm demo.sh
```

### Difference

| Command | Execution |
|---|---|
| `bash demo.sh` | Separate Bash process |
| `source demo.sh` | Current shell |
| `. demo.sh` | Current shell |

Sourcing a file allows its variable assignments to affect the current shell.

Common configuration reload:

```bash
source ~/.bashrc
```

Only source files whose contents you trust.

## 11. Practical quick reference

| Command | Purpose |
|---|---|
| `pwd` | Current directory |
| `echo` | Display text |
| `printf` | Formatted output |
| `env` | Environment variables |
| `set` | Shell state |
| `export` | Export variable |
| `unset` | Remove variable |
| `which` | Locate executable |
| `type` | Identify command type |
| `alias` | Create/list shortcuts |
| `unalias` | Remove shortcut |
| `history` | Previous commands |
| `source` | Execute in current shell |
| `clear` | Clear terminal display |

## 12. DevOps relevance

Terminal and shell knowledge is used for:

- Server administration
- AWS CLI
- Docker commands
- Kubernetes commands
- Git operations
- Bash scripting
- CI/CD automation
- Environment configuration
- Log inspection
- Troubleshooting

## Key takeaways

- Terminal provides the command-line interface.
- Shell interprets and executes commands.
- Bash is a popular Linux shell.
- PATH helps locate executables.
- Exported variables are inherited by child processes.
- Aliases simplify frequently used commands.
- Pipes connect commands together.
- `source` executes commands in the current shell.
