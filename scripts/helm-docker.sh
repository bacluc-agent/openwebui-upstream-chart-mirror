#!/usr/bin/env bash
set -euo pipefail

exec docker run --rm -i --user "$(id -u):$(id -g)" \
  --network host \
  --volume "$PWD":/app --workdir /app \
  --volume "$HOME/.config/helm/registry/":/helm/registry \
  --env HELM_REGISTRY_CONFIG=/helm/registry/config.json \
  --env HELM_CONFIG_HOME=/tmp/helm/config \
  --env HELM_CACHE_HOME=/tmp/helm/cache \
  --env HELM_DATA_HOME=/tmp/helm/data \
  "$HELM_IMAGE:$HELM_VERSION" helm "$@"
