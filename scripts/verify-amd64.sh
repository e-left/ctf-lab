#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT_DIR"

mkdir -p workspace/smoke-test

echo "[*] Building amd64 images"
docker compose -f compose.yaml -f compose.amd64.yaml build

echo "[*] Verifying pwn architecture is x86_64"
docker compose -f compose.yaml -f compose.amd64.yaml run --rm pwn uname -m

echo "[*] Checking pwntools on amd64"
docker compose -f compose.yaml -f compose.amd64.yaml run --rm pwn \
  python3 -c "import pwn; print('pwntools ok on amd64')"

echo "[*] Checking rev toolchain on amd64"
docker compose -f compose.yaml -f compose.amd64.yaml run --rm rev \
  python3 -c "import angr, r2pipe; print('rev python ok on amd64')"

echo "[*] Building amd64 smoke-test binary"
./scripts/build-smoke-x86.sh

echo "[*] Running amd64 smoke-test binary"
docker compose -f compose.yaml -f compose.amd64.yaml run --rm pwn \
  bash -lc "/workspace/smoke-test/hello_amd64"

echo "[*] Inspecting amd64 smoke-test binary"
docker compose -f compose.yaml -f compose.amd64.yaml run --rm pwn \
  bash -lc "file /workspace/smoke-test/hello_amd64"

echo "[OK] amd64 verification complete"
