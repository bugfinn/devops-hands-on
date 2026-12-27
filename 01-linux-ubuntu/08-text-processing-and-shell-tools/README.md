# Linux Text Processing and Shell Tools

## 1. Overview

Linux provides command-line tools to read, search, filter, count and transform text.

These tools are particularly useful for:

- Application log analysis
- Server troubleshooting
- Configuration inspection
- Processing command output
- Automation scripts
- Docker and CI/CD troubleshooting

Linux tools can also be combined using pipes to perform more complex operations.

## 2. Practice Files

Create a disposable practice directory:

```bash
mkdir -p ~/linux-text-practice
cd ~/linux-text-practice
```

Create an application log:

```bash
cat > app.log <<'EOF'
INFO Server started
INFO Database connected
ERROR Database timeout
INFO Request completed
ERROR Redis connection failed
WARNING Memory usage high
INFO Request completed
ERROR Database timeout
INFO Server healthy
EOF
```

Create a file containing duplicate server names:

```bash
cat > servers.txt <<'EOF'
server-c
server-a
server-b
server-a
server-c
server-a
EOF
```

Create a simple CSV file:

```bash
cat > employees.csv <<'EOF'
name,role,status
ali,developer,active
ahmed,devops,active
sara,developer,inactive
EOF
```

Note: The `>` operator overwrites existing file content.

## 3. Reading Files with cat

The `cat` command displays or combines file content.

```bash
cat app.log
```

Useful for quickly inspecting small files.

Avoid displaying extremely large files unnecessarily.

## 4. Reading the Beginning with head

The `head` command displays the beginning of a file.

```bash
head -n 3 app.log
```

| Option | Meaning |
|---|---|
| `-n 3` | Display the first three lines |

Example use case:

```bash
head -n 5 data.csv
```

Useful for inspecting the structure of a large file.

## 5. Reading the End with tail

The `tail` command displays the end of a file.

```bash
tail -n 3 app.log
```

Display the last 50 lines:

```bash
tail -n 50 app.log
```

Follow newly appended content:

```bash
tail -f app.log
```

| Option | Meaning |
|---|---|
| `-n` | Specify number of lines |
| `-f` | Follow newly appended content |

Press `Ctrl+C` to stop following.

Useful for live application log monitoring.

## 6. Searching Text with grep

The `grep` command searches for matching patterns in text.

Search for errors:

```bash
grep "ERROR" app.log
```

Case-insensitive search:

```bash
grep -i "error" app.log
```

Display matching line numbers:

```bash
grep -n "ERROR" app.log
```

Count matching lines:

```bash
grep -c "ERROR" app.log
```

Exclude matching lines:

```bash
grep -v "INFO" app.log
```

Match multiple patterns using extended regular expressions:

```bash
grep -E "ERROR|WARNING" app.log
```

| Option | Meaning |
|---|---|
| `-i` | Ignore case differences |
| `-n` | Display line numbers |
| `-c` | Count matching lines |
| `-v` | Invert matching |
| `-E` | Use extended regular expressions |

By default, these examples display results without modifying the source file.

## 7. Pipes

A pipe (`|`) sends the standard output of one command to the standard input of another command.

```bash
cat app.log | grep "ERROR"
```

Flow:

```text
cat app.log
    ↓
All file content
    ↓
grep "ERROR"
    ↓
Matching lines
```

For simple file searches, the following command is more direct:

```bash
grep "ERROR" app.log
```

Pipes become especially useful when multiple commands need to process each other's output.

Docker example (reference only):

```bash
docker logs pixelq-api | grep "ERROR"
```

## 8. Counting Text with wc

The `wc` command counts lines, words and bytes.

Count lines:

```bash
wc -l app.log
```

Count words:

```bash
wc -w app.log
```

Count bytes:

```bash
wc -c app.log
```

| Option | Meaning |
|---|---|
| `-l` | Count lines |
| `-w` | Count words |
| `-c` | Count bytes |

Count error lines using a pipe:

```bash
grep "ERROR" app.log | wc -l
```

For this simple case, `grep` also provides a direct option:

```bash
grep -c "ERROR" app.log
```

## 9. Sorting Text with sort

The `sort` command arranges lines of text.

```bash
sort servers.txt
```

Reverse order:

```bash
sort -r servers.txt
```

Numeric sorting:

```bash
sort -n file.txt
```

| Option | Meaning |
|---|---|
| `-r` | Reverse order |
| `-n` | Compare numeric values |

By default, `sort` displays the result without modifying the original file.

## 10. Removing Adjacent Duplicates with uniq

The `uniq` command filters adjacent duplicate lines.

```bash
uniq servers.txt
```

Since duplicates may not be adjacent, sorting first is usually necessary.

```bash
sort servers.txt | uniq
```

Count occurrences:

```bash
sort servers.txt | uniq -c
```

Display the highest counts first:

```bash
sort servers.txt | uniq -c | sort -nr
```

| Command | Purpose |
|---|---|
| `sort` | Group identical lines |
| `uniq -c` | Count adjacent occurrences |
| `sort -nr` | Sort numeric counts in descending order |

## 11. Extracting Fields with cut

The `cut` command extracts sections from lines of text.

CSV example:

```bash
cut -d ',' -f 1 employees.csv
```

Extract roles:

```bash
cut -d ',' -f 2 employees.csv
```

Extract statuses:

```bash
cut -d ',' -f 3 employees.csv
```

| Option | Meaning |
|---|---|
| `-d` | Define field delimiter |
| `-f` | Select field number |

`cut` is suitable for simple delimited text, but is not a full CSV parser.

## 12. Field Processing with awk

The `awk` command processes text using fields, patterns and conditions.

By default, fields are separated by whitespace.

Example:

```text
ERROR Database timeout
$1    $2       $3
```

Print the first field:

```bash
awk '{print $1}' app.log
```

Print the second field:

```bash
awk '{print $2}' app.log
```

Print multiple fields:

```bash
awk '{print $1, $2}' app.log
```

Process matching lines using a condition:

```bash
awk '$1 == "ERROR" {print $2}' app.log
```

Meaning:

- `$1`: First field.
- `==`: Equality comparison.
- `"ERROR"`: Required value.
- `print $2`: Display the second field.

Count error occurrences by component:

```bash
awk '$1 == "ERROR" {print $2}' app.log | sort | uniq -c
```

## 13. Transforming Text with sed

The `sed` command performs stream-based text transformations.

Replace text in displayed output:

```bash
sed 's/ERROR/FAILED/' app.log
```

Substitution syntax:

```text
s/old/new/
```

Replace all occurrences on each line:

```bash
sed 's/ERROR/FAILED/g' app.log
```

| Option | Meaning |
|---|---|
| `s` | Substitute |
| `g` | Replace all matches on each line |
| `-i` | Edit the original file in place |

The previous examples display transformed output without changing the original file.

Reference-only in-place editing example:

```bash
sed -i 's/ERROR/FAILED/g' app.log
```

Warning: In-place editing modifies the original file. Verify the transformation before applying it to important files.

## 14. Navigating Large Files with less

The `less` command provides an interactive terminal file viewer.

```bash
less app.log
```

| Key | Action |
|---|---|
| Up/Down | Move between lines |
| Space | Next screen |
| `b` | Previous screen |
| `/ERROR` | Search for text |
| `n` | Next search result |
| `q` | Quit |

Useful for inspecting large logs without printing the entire file at once.

## 15. Practical Log Analysis

Identify which components generate the most errors:

```bash
grep "ERROR" app.log | awk '{print $2}' | sort | uniq -c | sort -nr
```

Processing steps:

1. `grep` filters error lines.
2. `awk` extracts component names.
3. `sort` groups identical names.
4. `uniq -c` counts occurrences.
5. `sort -nr` orders counts from highest to lowest.

Expected output:

```text
      2 Database
      1 Redis
```

## 16. Command Summary

| Command | Purpose |
|---|---|
| `cat` | Display or combine files |
| `head` | Read beginning of text |
| `tail` | Read ending of text |
| `grep` | Search and filter patterns |
| `wc` | Count lines, words or bytes |
| `sort` | Sort lines |
| `uniq` | Filter adjacent duplicates |
| `cut` | Extract delimited fields |
| `awk` | Process fields and conditions |
| `sed` | Transform text |
| `less` | Navigate text interactively |
| `|` | Connect command output and input |

## 17. DevOps and Cloud Relevance

Text-processing tools are useful for:

- Linux system log analysis
- Application error investigation
- Docker container log filtering
- CI/CD pipeline troubleshooting
- Configuration file inspection
- Server inventory processing
- Automation and shell scripting
- Extracting useful information from command output

## Key Takeaways

- `grep` filters matching text.
- `head` and `tail` inspect specific portions of a file.
- `wc` counts text.
- `sort` and `uniq` help analyze repeated values.
- `cut` and `awk` extract and process fields.
- `sed` transforms text.
- `less` provides interactive navigation.
- Pipes connect independent commands into processing workflows.
- Inspection and output transformation do not necessarily modify source files.
- Always verify transformations before performing in-place edits.
