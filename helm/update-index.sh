#!/usr/bin/env sh

RELEASE_NAME=$1 # Supposed to be equal to tag, e.g., v0.3.0

if [ -z "$RELEASE_NAME" ]; then
  echo "Usage: $0 <release-tag>, e.g., $0 v0.3.0" >&2
  exit 1
fi

# Helm packages are published to the releases of this fork.
RELEASE_PATH="https://github.com/luka-leko/theodolite/releases/download"
REPO_INDEX="../docs/index.yaml"

helm repo index . --url $RELEASE_PATH/$RELEASE_NAME --merge $REPO_INDEX && \
  mv index.yaml $REPO_INDEX
