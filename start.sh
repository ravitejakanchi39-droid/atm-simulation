#!/bin/sh
set -eu

if command -v gradle >/dev/null 2>&1; then
  gradle --quiet clean test
  gradle --quiet run
elif [ -x "./gradlew" ]; then
  ./gradlew --quiet clean test
  ./gradlew --quiet run
else
  echo "Gradle is required. Please install Gradle or add the Gradle wrapper."
  exit 1
fi
