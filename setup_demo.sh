#!/bin/zsh
# Setup demo environment for Lesson 26: Building a CLI Tool
# This script creates ALL demo artifacts — demo scripts never create files

set -e

echo "Setting up Lesson 26 demo environment..."

# --- 1. Sample todo file for cli_complete demo ---
rm -f /tmp/todo_demo.txt
cat > /tmp/todo_demo.txt << 'TODO'
[ ] Buy groceries
[ ] Review pull request
[x] Set up CI pipeline
[ ] Write unit tests
TODO

echo "  Todo file created at /tmp/todo_demo.txt"

# --- 2. Sample config file for cli_foundations demo ---
cat > /tmp/cli_demo_config.txt << 'CONFIG'
APP_NAME=myapp
VERSION=1.0.0
DEBUG=false
CONFIG

echo "  Config file created at /tmp/cli_demo_config.txt"

# --- 3. Clean up temp files from previous runs ---
rm -f /tmp/cli_demo_spinner.tmp
rm -f /tmp/cli_demo_progress.tmp

echo ""
echo "Demo environment ready!"
