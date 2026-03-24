#!/usr/bin/env bash
set -euo pipefail

if ! command -v docker >/dev/null 2>&1; then
  echo "Docker is not installed or not on PATH."
  exit 1
fi

if ! command -v git >/dev/null 2>&1; then
  echo "Git is not installed or not on PATH."
  exit 1
fi

mkdir -p workspace/smoke-test

echo "[*] Building native images"
docker compose build

echo "[*] Running native verification"
./scripts/verify-native.sh

echo "[OK] Host bootstrap complete"
