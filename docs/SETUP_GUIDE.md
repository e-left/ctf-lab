# Step-by-step setup and verification guide

## 1. Install host prerequisites

### Option A: Docker Desktop (recommended)
1. Install Docker Desktop for your Mac.
2. Launch it once and wait until Docker shows as running.
3. Open a terminal and verify:

```bash
docker version
docker compose version
```

### Option B: Colima
1. Install Homebrew if needed.
2. Install Colima and Docker CLI:

```bash
brew install colima docker docker-compose
```

3. Start Colima:

```bash
colima start --cpu 4 --memory 8 --disk 100
```

4. Verify:

```bash
docker version
docker compose version
```

### Optional but useful host tools
- VS Code
- Dev Containers extension
- Burp Suite
- Wireshark
- a VPN client if the CTF uses one

## 2. Put the artifact somewhere permanent

Example:

```bash
mkdir -p ~/src
cd ~/src
unzip ~/Downloads/ctf-lab-artifact.zip
mv ctf-lab-artifact ctf-lab
cd ctf-lab
```

If you download the tarball instead, extract it with `tar -xzf`.

## 3. Inspect the repo layout

You should see:

```bash
ls
```

Expected important files:
- `compose.yaml`
- `compose.amd64.yaml`
- `docker/Dockerfile`
- `Makefile`
- `scripts/`
- `workspace/`

## 4. Build the native images

```bash
make build
```

This builds:
- `ctf-pwn:latest`
- `ctf-web:latest`
- `ctf-rev:latest`

## 5. Verify the native setup

```bash
make verify
```

What success looks like:
- `uname -m` prints your native container architecture
- pwntools imports successfully
- web Python modules import successfully
- nmap prints a version line
- angr and r2pipe import successfully
- radare2 prints a version line

## 6. Build and verify the amd64 path

This is the important x86_64 portability test.

```bash
make build-amd64
make verify-amd64
```

What success looks like:
- `uname -m` prints `x86_64`
- pwntools works in the amd64 container
- angr works in the amd64 container
- a test program is compiled into `workspace/smoke-test/hello_amd64`
- that test program runs and prints:

```text
hello from amd64 smoke test
```

- `file workspace/smoke-test/hello_amd64` shows an x86-64 ELF binary

## 7. Enter the environments interactively

Native:

```bash
make pwn
make web
make rev
```

amd64:

```bash
make pwn-x86
make web-x86
make rev-x86
```

Inside a container, your working directory is `/workspace`.
Files written there persist in the repo's `workspace/` directory on your host.

## 8. Open the repo in VS Code Dev Containers

1. Open the repo folder in VS Code.
2. Install the Dev Containers extension if needed.
3. Run: `Dev Containers: Reopen in Container`
4. VS Code will attach to the `pwn` service defined in `.devcontainer/devcontainer.json`.

This gives you a consistent editor environment across laptops.

## 9. Daily usage pattern

### For pwn challenges
```bash
mkdir -p workspace/my-ctf/my-pwn
cp /path/to/challenge workspace/my-ctf/my-pwn/
make pwn
```

### For web challenges
```bash
mkdir -p workspace/my-ctf/my-web
make web
```

### For reversing challenges
```bash
mkdir -p workspace/my-ctf/my-rev
make rev
```

### When x86_64 fidelity matters
```bash
make pwn-x86
```

## 10. Updating the environment

Because pinning is intentionally minimal, updates are simple.

To refresh images after editing Dockerfiles or requirements:

```bash
make build
make verify
```

To refresh the amd64 path:

```bash
make build-amd64
make verify-amd64
```

## 11. Troubleshooting

### Docker is not running
Start Docker Desktop or Colima, then rerun the command.

### amd64 verification is slow on Apple Silicon
That is expected. The amd64 path uses emulation when needed. Keep your default workflow native and only use amd64 when architecture fidelity matters.

### A package starts breaking in the future
Pin that specific package in the relevant requirements file. Do not pin everything unless you have an actual reproducibility reason.

### You want to add a new tool
Add it to the Dockerfile or the relevant requirements file, rebuild, then rerun verification.

## 12. What this setup intentionally does not do

- It does not install a huge pile of tools on macOS.
- It does not pin every apt package.
- It does not force amd64 for every run.
- It does not require a Kali VM for normal use.

That keeps it portable, reproducible enough for real work, and maintainable.
