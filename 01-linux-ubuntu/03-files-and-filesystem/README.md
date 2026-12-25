# 03 — Files and Filesystem

## Linux filesystem hierarchy

Linux uses a single directory tree beginning at `/`.

| Directory | Purpose |
|---|---|
| `/` | Root filesystem |
| `/etc` | System configuration |
| `/home` | User directories |
| `/root` | Root user's home |
| `/var` | Logs and variable data |
| `/tmp` | Temporary files |
| `/usr` | Applications and utilities |
| `/dev` | Device files |
| `/proc` | Process and kernel information |
| `/mnt` | Mount points |
| `/opt` | Optional software |
| `/boot` | Boot-related files |

```bash
ls /
ls /etc
ls /var/log
```

## Absolute and relative paths

```bash
pwd
ls /home
ls .
ls ..
ls ~
```

- `.` — Current directory.
- `..` — Parent directory.
- `~` — Home directory.
- `/` — Root filesystem.

## Creating files and directories

```bash
mkdir practice
cd practice
mkdir logs config data
touch app.txt notes.txt
mkdir -p project/api/config
ls -lah
```

## Copying and moving

```bash
cp app.txt backup.txt
mv notes.txt renamed.txt
cp -r project project-backup
```

- `cp` — Copy.
- `cp -r` — Recursive copy.
- `mv` — Move or rename.

## Reading and writing

```bash
echo "Hello Linux" > app.txt
cat app.txt
echo "Second line" >> app.txt
head -n 1 app.txt
tail -n 1 app.txt
```

- `>` — Overwrite.
- `>>` — Append.
- `cat` — Display contents.
- `head` — First lines.
- `tail` — Last lines.

## Searching

```bash
find . -name "*.txt"
find . -type d
grep "Linux" app.txt
grep -n "Linux" app.txt
grep -r "Linux" .
```

- `find` — Search files and directories.
- `grep` — Search text content.

## File information

```bash
file app.txt
stat app.txt
du -sh .
```

## Removing files

```bash
rm -i practice/backup.txt
rm -r practice
```

**Warning:** Recursive deletion is potentially destructive. Verify paths before using `rm -r` or `rm -rf`.

## Quick reference

| Command | Purpose |
|---|---|
| `pwd` | Current directory |
| `ls` | List contents |
| `mkdir` | Create directory |
| `touch` | Create file/update timestamps |
| `cp` | Copy |
| `mv` | Move/rename |
| `cat` | Read |
| `find` | Locate files |
| `grep` | Search content |
| `stat` | Metadata |
| `du` | Disk usage |
| `rm` | Remove |

## DevOps relevance

- Managing server configuration files.
- Inspecting application logs.
- Searching deployment files.
- Organizing scripts and repositories.
- Troubleshooting storage and file paths.
- Understanding absolute paths used in Docker and CI/CD.
