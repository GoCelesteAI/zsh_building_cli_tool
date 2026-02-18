#!/bin/zsh
# CLI Polish — colors, spinner, prompts

# ANSI color helpers
success() { echo "\e[32m✓ $1\e[0m"; }
error()   { echo "\e[31m✗ $1\e[0m"; }
warn()    { echo "\e[33m⚠ $1\e[0m"; }
info()    { echo "\e[34mℹ $1\e[0m"; }

# Show colored output
echo "=== Color Helpers ==="
success "Operation completed"
error "File not found"
warn "Disk space low"
info "Version 2.1.0"

# Simple spinner function
spinner() {
  local msg="$1" chars='|/-\'
  for i in {1..8}; do
    printf "\r%s %s" "${chars:$((i%4)):1}" "$msg"
    sleep 0.2
  done
  printf "\r✓ %s\n" "$msg"
}

echo "\n=== Spinner Demo ==="
spinner "Installing packages"
spinner "Building project"

# Progress bar function
progress_bar() {
  local pct=$1 width=30
  local filled=$((pct * width / 100))
  local empty=$((width - filled))
  local bar="" i
  for ((i=0; i<filled; i++)); do bar+="#"; done
  for ((i=0; i<empty; i++)); do bar+="."; done
  printf "\r[%s] %3d%%" "$bar" "$pct"
}

echo "\n=== Progress Bar ==="
for p in 10 30 50 70 90 100; do
  progress_bar $p; sleep 0.3
done
echo ""

# Interactive prompt
echo "\n=== Interactive Prompt ==="
echo "Would you like to continue? (y/n)"
echo "(Simulated: user typed y)"
echo "-> Proceeding with operation"

