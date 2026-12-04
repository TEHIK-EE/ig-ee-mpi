#!/bin/bash
# Build the IG in the IG Publisher Docker image used by CI (needs only Docker).
# Usage: scripts/docker-build.sh [extra IG Publisher arguments]
# Set UPDATE_PUBLISHER=1 to download the latest IG Publisher first.
set -euo pipefail
cd "$(dirname "$0")/.."

jar=input-cache/publisher.jar
if [ ! -f "$jar" ] || [ "${UPDATE_PUBLISHER:-}" = 1 ]; then
  curl -fL https://github.com/HL7/fhir-ig-publisher/releases/latest/download/publisher.jar -o "$jar" --create-dirs
fi

mkdir -p "$HOME/.fhir/packages"
docker pull hl7fhir/ig-publisher-base:latest
docker run --rm \
  -v "$PWD":/ig -v "$HOME/.fhir/packages":/root/.fhir/packages -w /ig \
  --entrypoint /bin/sh hl7fhir/ig-publisher-base:latest \
  -c 'npm install -g fsh-sushi >/dev/null 2>&1 && export PATH="$(npm prefix -g)/bin:$PATH" &&
      java -Xmx6g -jar input-cache/publisher.jar publisher -ig . -trust-template "#local-template" "$@"' \
  sh "$@"
