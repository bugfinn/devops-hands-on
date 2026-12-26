# 06 — Processes and Services

## Overview

A process is a running instance of a program.

A service provides functionality and often runs in the background. Services may consist of multiple processes and can be managed by a service manager such as systemd.

- PID — Process ID.
- PPID — Parent Process ID.
- Daemon — Background-oriented process.
- systemd — System and service manager.
- systemctl — Manage systemd units.
- journalctl — Inspect systemd journal logs.

## 1. Inspecting processes

```bash
# Selected processes associated with the terminal
ps

# Detailed process snapshot
ps aux

# Search process output
ps aux | grep bash

# Find matching processes directly
pgrep -a bash

# Inspect process ID 1
ps -p 1 -o comm=
```

### ps aux

| Option | Purpose |
|---|---|
| `a` | Include processes associated with other users' terminals |
| `u` | User-oriented output |
| `x` | Include processes without controlling terminals |

### Important columns

| Column | Meaning |
|---|---|
| USER | Process owner |
| PID | Process ID |
| PPID | Parent Process ID, when displayed |
| %CPU | CPU usage |
| %MEM | Memory usage percentage |
| STAT | Process state |
| COMMAND | Command associated with the process |

## 2. Process states

| State | Meaning |
|---|---|
| `R` | Running/runnable |
| `S` | Interruptible sleep |
| `D` | Uninterruptible sleep |
| `T` | Stopped |
| `Z` | Zombie |

A zombie is a terminated process whose exit status has not yet been collected by its parent.

## 3. Live monitoring

```bash
top
```

Displays continuously updated process and resource information.

Press `q` to exit.

### top vs ps

| Command | Behavior |
|---|---|
| `ps aux` | Snapshot |
| `top` | Continuously updating view |

Load average represents average system load over 1, 5 and 15 minutes. It is not directly equivalent to CPU percentage.

## 4. Foreground and background jobs

```bash
# Start a temporary background process
sleep 120 &

# List shell jobs
jobs

# Detailed job information
jobs -l

# Bring job 1 to foreground
fg %1
```

Use the actual job number returned by `jobs`.

| Command | Purpose |
|---|---|
| `&` | Run in background |
| `jobs` | List current shell jobs |
| `fg` | Bring job to foreground |
| `bg` | Resume suspended job in background |
| Ctrl+C | Interrupt foreground process |
| Ctrl+Z | Suspend foreground process |

Background jobs and processes are related but not identical concepts. `jobs` only tracks jobs belonging to the current shell.

## 5. Process signals

```bash
# List available signals
kill -l

# Start temporary process
sleep 120 &

# Find its PID
pgrep -a sleep

# Request termination of the correct PID
kill PID
```

Replace `PID` with the actual process ID.

### Common signals

| Signal | Number on Linux | Purpose |
|---|---:|---|
| SIGTERM | 15 | Request termination |
| SIGKILL | 9 | Force termination |
| SIGINT | 2 | Interrupt |
| SIGSTOP | 19 | Stop/suspend |

### Reference only

```bash
kill -9 PID
```

`SIGKILL` cannot be caught or ignored. Use normal termination first.

Avoid killing unknown system processes.

## 6. systemd and services

systemd manages system initialization and service units on many Linux distributions.

A unit can represent a service, timer, socket, mount or another managed resource.

```text
systemd
    ├── Service units
    ├── Timer units
    ├── Mount units
    └── Socket units
```

## 7. Checking systemd

```bash
# Check PID 1
ps -p 1 -o comm=

# List running service units
systemctl list-units --type=service --state=running
```

WSL may expose fewer services than a conventional Linux server. systemd must be active for systemctl to manage services.

## 8. Inspecting service status

```bash
systemctl status ssh
systemctl is-active ssh
systemctl is-enabled ssh
```

| State | Meaning |
|---|---|
| active | Currently active |
| inactive | Not active |
| failed | Entered failure state |
| enabled | Configured for automatic activation |
| disabled | Not enabled for automatic activation |

Active and enabled are different properties.

## 9. Service management — Reference only

```bash
# Start service
sudo systemctl start ssh

# Stop service
sudo systemctl stop ssh

# Restart service
sudo systemctl restart ssh

# Enable automatic startup
sudo systemctl enable ssh

# Disable automatic startup
sudo systemctl disable ssh

# Enable and start immediately
sudo systemctl enable --now ssh
```

Replace `ssh` with the intended service name.

These commands change real service state. Verify the target before execution.

## 10. Service logs

```bash
# Last 20 SSH service journal entries
journalctl -u ssh -n 20 --no-pager

# Last 20 available journal entries
journalctl -n 20 --no-pager
```

### Options

| Option | Purpose |
|---|---|
| `-u` | Filter by unit |
| `-n` | Number of recent entries |
| `-f` | Follow new entries |
| `--no-pager` | Print without interactive pager |

### Reference only

```bash
sudo journalctl -u ssh -f
```

Some journal entries require elevated privileges.

## 11. Process vs service

| Process | Service |
|---|---|
| Running instance of a program | Provides functionality |
| Has a PID | May consist of multiple processes |
| Can be temporary | Often long-running |
| Not necessarily managed by systemd | Can be managed by systemd |

Examples:

- `git status` — Short-lived process.
- `sleep 120` — Temporary process.
- SSH server — Network service.
- Web server — Application service.

## 12. DevOps relevance

- Investigating high CPU and memory usage.
- Identifying application process IDs.
- Handling foreground and background jobs.
- Starting and stopping services.
- Configuring automatic service startup.
- Investigating service failures.
- Reading system logs.
- Managing production Linux servers.

## Security and operational precautions

- Never kill unknown processes.
- Prefer SIGTERM over SIGKILL.
- Verify service names before restarting.
- Check service status and logs before modifying configuration.
- Avoid unnecessary root privileges.
