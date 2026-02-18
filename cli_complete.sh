#!/bin/zsh
# Todo CLI — a complete command-line tool

# Config and color codes
TODO_FILE="/tmp/todo_demo.txt"
GREEN="\e[32m" YELLOW="\e[33m" RED="\e[31m" RESET="\e[0m"

# Add a new task
cmd_add() {
  echo "[ ] $*" >> "$TODO_FILE"
  echo "${GREEN}✓ Added:${RESET} $*"
}

# List all tasks with color
cmd_list() {
  echo "=== Todo List ==="
  local i=1
  while IFS= read -r line; do
    if [[ "$line" == "[x]"* ]]; then
      printf "${GREEN}%3d. %s${RESET}\n" $i "$line"
    else
      printf "${YELLOW}%3d. %s${RESET}\n" $i "$line"
    fi
    ((i++))
  done < "$TODO_FILE"
  echo "---"
  echo "$(grep -c '^\[x\]' "$TODO_FILE") done, $(grep -c '^\[ \]' "$TODO_FILE") pending"
}

# Mark task as done
cmd_done() {
  sed -i '' "${1}s/\[ \]/[x]/" "$TODO_FILE"
  echo "${GREEN}✓ Marked task $1 as done${RESET}"
}

# Remove a task
cmd_remove() {
  sed -i '' "${1}d" "$TODO_FILE"
  echo "${RED}✓ Removed task $1${RESET}"
}

# Route subcommands with case
case "$1" in
  add)    shift; cmd_add "$@" ;;
  list)   cmd_list ;;
  done)   cmd_done "$2" ;;
  remove) cmd_remove "$2" ;;
  *)      echo "Usage: todo {add|list|done|remove} [args]"
          echo "  add <task>    Add a new task"
          echo "  list          Show all tasks"
          echo "  done <num>    Mark task as done"
          echo "  remove <num>  Remove a task" ;;
esac

