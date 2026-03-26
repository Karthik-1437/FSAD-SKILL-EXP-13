#!/usr/bin/env bash
# Start the backend JAR (Linux/macOS)
# Usage: ./run-backend.sh ../backend/target/your-app.jar
if [ "$#" -eq 0 ]; then
  echo "Usage: $0 path/to/your-backend.jar"
  exit 1
fi
java -jar "$1"
