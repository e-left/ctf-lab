#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT_DIR"

mkdir -p workspace/smoke-test

echo "[*] Building amd64 smoke-test binary inside the amd64 pwn container"
docker compose -f compose.yaml -f compose.amd64.yaml run --rm pwn \
  bash -lc "gcc -O2 -o /workspace/smoke-test/hello_amd64 /workspace/smoke-test/hello.c && file /workspace/smoke-test/hello_amd64"
