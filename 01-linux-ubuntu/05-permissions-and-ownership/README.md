# 05 — Permissions and Ownership

## Overview

Linux controls access to files and directories using three permission classes:

- User (`u`) — File owner.
- Group (`g`) — File's owning group.
- Others (`o`) — Everyone else.

## Reading permissions

```bash
touch permission-demo.txt
ls -l permission-demo.txt
```

Example:

```text
-rw-r--r-- 1 affan affan 0 Dec 25 23:00 permission-demo.txt
```

```text
- | rw- | r-- | r--
  |     |     | Others
  |     | Group
  | Owner
  File type
```

## Permission values

| Permission | Numeric value |
|---|---:|
| Read (`r`) | 4 |
| Write (`w`) | 2 |
| Execute (`x`) | 1 |
| None (`-`) | 0 |

## chmod — Change permissions

### Numeric method

```bash
chmod 755 permission-demo.txt
ls -l permission-demo.txt

chmod 644 permission-demo.txt
ls -l permission-demo.txt
```

| Value | Meaning |
|---|---|
| 7 | Read + write + execute |
| 6 | Read + write |
| 5 | Read + execute |
| 4 | Read only |
| 0 | No permissions |

Common permissions:

| Mode | Typical use |
|---|---|
| `644` | Regular files |
| `755` | Directories/executable scripts |
| `600` | Private files |
| `700` | Private directories |
| `777` | Everyone gets full access; generally avoid |

### Symbolic method

```bash
chmod u+x permission-demo.txt
chmod u-x permission-demo.txt
chmod g+w permission-demo.txt
chmod o-r permission-demo.txt
```

| Symbol | Meaning |
|---|---|
| `u` | User/owner |
| `g` | Group |
| `o` | Others |
| `a` | All |
| `+` | Add permission |
| `-` | Remove permission |
| `=` | Set exactly |

## Ownership

```bash
stat permission-demo.txt
whoami
id
```

### Administrative reference

```bash
sudo chown username filename
sudo chown username:groupname filename
sudo chgrp groupname filename
```

- `chown` — Change owner and optionally group.
- `chgrp` — Change group.
- `chmod` — Change permission bits.

## Directory permissions

- `r` — List directory entries.
- `w` — Modify entries, subject to other access requirements.
- `x` — Traverse/access directory entries.

Directory permissions differ from regular file permissions.

## Security best practices

- Follow least privilege.
- Avoid unnecessary `777`.
- Protect SSH private keys.
- Avoid running applications as root unnecessarily.
- Verify ownership before deployment.
- Avoid recursive permission changes without checking the target.

Example for an SSH private key:

```bash
chmod 600 ~/.ssh/id_ed25519
```

Only applicable when that private key exists.

## DevOps relevance

- Securing SSH keys.
- Executing deployment scripts.
- Managing Docker bind-mount permissions.
- Running applications as non-root users.
- Controlling configuration and log access.
- Troubleshooting permission-denied errors.
