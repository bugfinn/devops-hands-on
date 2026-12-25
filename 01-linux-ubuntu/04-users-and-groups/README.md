# 04 — Users and Groups

## Overview

Linux is a multi-user operating system. Users and groups help manage identities, resource access and permissions.

- UID: User ID.
- GID: Group ID.
- Primary group: Default group associated with a user.
- Supplementary groups: Additional group memberships.

## Checking user information

```bash
whoami
id
groups
id username
groups username
```

| Command | Purpose |
|---|---|
| `whoami` | Current effective username |
| `id` | UID, GID and groups |
| `groups` | Group memberships |

## User and group configuration

```bash
cat /etc/passwd
cat /etc/group
getent passwd "$USER"
getent group sudo
```

### /etc/passwd format

```text
username:x:UID:GID:info:home-directory:shell
```

Example:

```text
affan:x:1000:1000::/home/affan:/bin/bash
```

### Important files

| File | Purpose |
|---|---|
| `/etc/passwd` | User account information |
| `/etc/group` | Group information |
| `/etc/shadow` | Password hashes and aging information |
| `/etc/gshadow` | Secure group information |

Do not expose `/etc/shadow` contents.

## User management

```bash
# Administrative commands — use only when required
sudo adduser username
sudo passwd username
sudo usermod -aG groupname username
sudo userdel username
```

| Command | Purpose |
|---|---|
| `adduser` | Create user |
| `passwd` | Change password |
| `usermod` | Modify user |
| `userdel` | Delete user |

`userdel` does not remove the home directory by default.

## Group management

```bash
# Administrative examples
sudo groupadd groupname
sudo groupdel groupname
sudo gpasswd -a username groupname
sudo gpasswd -d username groupname
```

- `groupadd` — Create group.
- `groupdel` — Delete group.
- `gpasswd -a` — Add user to group.
- `gpasswd -d` — Remove user from group.

## Important usermod options

```bash
sudo usermod -aG groupname username
```

- `-a` — Append.
- `-G` — Set supplementary groups.

**Warning:** Using `-G` without `-a` can remove existing supplementary group memberships.

## Administrative privileges

```bash
sudo whoami
sudo -l
```

- `sudo` executes permitted commands as another user, normally root.
- `sudo -l` lists privileges available to the current user.

Avoid logging in as root for ordinary operations.

## DevOps relevance

- Managing server users.
- Controlling SSH access.
- Managing Docker group membership.
- Implementing least privilege.
- Running applications under dedicated service accounts.
- Controlling access to deployment files.

**Security:** Docker group membership generally provides root-equivalent control over a rootful Docker daemon. Grant it only to trusted users.
