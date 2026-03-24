#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT_DIR"

mkdir -p workspace/smoke-test

echo "[*] Building native images"
docker compose build

echo "[*] Checking pwn architecture"
docker compose run --rm pwn uname -m

echo "[*] Checking pwntools"
docker compose run --rm pwn python3 -c "import pwn; print('pwntools ok')"

echo "[*] Checking web toolchain"
docker compose run --rm web python3 -c "import httpx, bs4; print('web python ok')"

echo "[*] Checking nmap"
docker compose run --rm web bash -lc "nmap --version | head -n 1"

echo "[*] Checking rev toolchain"
docker compose run --rm rev python3 -c "import angr, r2pipe; print('rev python ok')"

echo "[*] Checking radare2"
docker compose run --rm rev bash -lc "r2 -v | head -n 1"

echo "[OK] Native verification complete"
