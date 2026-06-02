#!/bin/bash
# Exit immediately if a command exits with a non-zero status
set -e

echo "=== Starting OpenClaw Skill Synchronization ==="

# 1. Install your required skills via the CLI
# (Add any additional skills you need here)
openclaw skill install whatsapp
openclaw skill install github

echo "=== Skills Installed Successfully ==="

# 2. Start the core OpenClaw dashboard / application
# Using exec ensures the app receives shutdown signals correctly
exec openclaw start --port ${PORT:-8080}