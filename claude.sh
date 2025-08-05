#!/bin/bash

# Load environment variables from .env file
if [ -f .env ]; then
  export $(cat .env | grep -v '^#' | xargs)
  echo "✓ Loaded environment variables from .env"
else
  echo "⚠️  Warning: .env file not found"
fi

# Start Claude Code
echo "Starting Claude Code..."
claude