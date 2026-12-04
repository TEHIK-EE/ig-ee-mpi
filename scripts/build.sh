#!/bin/bash
# Build the IG locally with Java, SUSHI (npm install -g fsh-sushi) and Jekyll (gem install jekyll).
# Usage: scripts/build.sh [extra IG Publisher arguments, e.g. -watch or -tx n/a]
# Set UPDATE_PUBLISHER=1 to download the latest IG Publisher first.
set -euo pipefail
cd "$(dirname "$0")/.."

jar=input-cache/publisher.jar
if [ ! -f "$jar" ] || [ "${UPDATE_PUBLISHER:-}" = 1 ]; then
  curl -fL https://github.com/HL7/fhir-ig-publisher/releases/latest/download/publisher.jar -o "$jar" --create-dirs
fi

if ! command -v sushi >/dev/null; then
  echo "SUSHI not found. Install it with: npm install -g fsh-sushi" >&2
  exit 1
fi
if ! command -v jekyll >/dev/null; then
  echo "Jekyll not found. Install it with: gem install jekyll (or use scripts/docker-build.sh)" >&2
  exit 1
fi

export JAVA_TOOL_OPTIONS="${JAVA_TOOL_OPTIONS:-} -Dfile.encoding=UTF-8"
exec java -jar "$jar" publisher -ig . -trust-template "#local-template" "$@"
