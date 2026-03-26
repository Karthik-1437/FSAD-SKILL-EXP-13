#!/usr/bin/env bash
# Copy React build into Spring Boot static resources (Linux/macOS)
# Usage: ./copy-build.sh ../frontend/build ../backend/src/main/resources/static
if [ "$#" -ne 2 ]; then
  echo "Usage: $0 path/to/frontend/build path/to/backend/static"
  exit 1
fi
rsync -a --delete "$1/" "$2/"
echo "Copied $1 to $2"
