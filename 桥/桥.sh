#!/bin/sh
# Portable launcher for macOS / Linux (chmod +x this file)
exec python3 "$(dirname "$0")/bridge.py" "$@"
