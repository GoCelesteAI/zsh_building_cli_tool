#!/bin/zsh
# CLI Foundations — getopts, usage, exit codes

# Define a usage/help function
usage() {
  echo "Usage: ${ZSH_ARGZERO:t} [-v] [-n name] [-h] file"
  echo "  -v        Verbose mode"
  echo "  -n name   Set the name"
  echo "  -h        Show this help"
  echo "  file      File to process"
}

# Parse flags with getopts
verbose=false
name="World"

while getopts "vn:h" opt; do
  case $opt in
    v) verbose=true ;;
    n) name="$OPTARG" ;;
    h) usage; exit 0 ;;
    ?) usage; exit 1 ;;
  esac
done
shift $((OPTIND - 1))

# Check required positional argument
if [[ $# -lt 1 ]]; then
  echo "Error: file argument required" >&2
  usage
  exit 1
fi

# Use the parsed arguments
echo "Hello, $name!"
echo "Processing file: $1"
$verbose && echo "Verbose: all checks passed"
exit 0

