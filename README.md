# Zsh Shell Tutorial Lesson 26: Building a CLI Tool

Learn how to build professional command-line tools in Zsh — from argument parsing to a complete todo app.

## Scripts

| Script | Description |
|--------|-------------|
| `setup_demo.sh` | Creates demo environment (todo file, config) |
| `cli_foundations.sh` | getopts flag parsing, usage function, exit codes |
| `cli_polish.sh` | ANSI colors, spinner animation, progress bar |
| `cli_complete.sh` | Complete todo CLI with add/list/done/remove |

## Usage

```bash
# Set up demo environment
./setup_demo.sh

# CLI Foundations — try different flags
./cli_foundations.sh -h
./cli_foundations.sh -v -n "Zsh" data.txt
./cli_foundations.sh    # missing arg → exit code 1

# CLI Polish — colors, spinner, progress bar
./cli_polish.sh

# Todo CLI — full app
./cli_complete.sh list
./cli_complete.sh add "Learn Zsh scripting"
./cli_complete.sh done 1
./cli_complete.sh list
./cli_complete.sh remove 2
```

## Topics Covered

- **getopts**: parse `-v`, `-n value`, `-h` flags in a while loop
- **OPTARG**: access the value passed to a flag
- **OPTIND + shift**: access positional arguments after flags
- **usage()**: document your tool with a help message
- **Exit codes**: 0 success, 1 error, 2 usage error
- **ANSI escape codes**: `\e[32m` green, `\e[31m` red, `\e[33m` yellow, `\e[0m` reset
- **Color helpers**: `success()`, `error()`, `warn()`, `info()` functions
- **Spinner**: `\r` overwrite with `|/-\` characters
- **Progress bar**: `[####....]` with printf formatting
- **Subcommand routing**: `case "$1" in add|list|done|remove`
- **File-backed storage**: plain text with `sed` for in-place edits
