#!/usr/bin/env bash
set -euo pipefail

REPO="${1:-$PWD}"
DOCKER_WAIT_SECONDS=90

docker_ready() {
  docker info >/dev/null 2>&1
}

start_docker() {
  echo "docker is not running, starting Docker Desktop..."
  open -a Docker
  for _ in $(seq "$DOCKER_WAIT_SECONDS"); do
    docker_ready && return 0
    sleep 1
  done
  echo "docker did not start within ${DOCKER_WAIT_SECONDS}s" >&2
  exit 1
}

docker_ready || start_docker
cd "$REPO"
echo "starting databases and running migrations..."
go tool task db:up
echo "databases ready"
