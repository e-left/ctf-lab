# ctf-lab

Portable, reproducible CTF environment for macOS with:

- thin host setup
- native containers for day-to-day work
- first-class amd64 override for x86_64 workflows
- minimal pinning: only fragile Python packages are pinned

## Repo layout

- `compose.yaml` - native services
- `compose.amd64.yaml` - amd64 override
- `docker/Dockerfile` - multi-stage build for `pwn`, `web`, and `rev`
- `scripts/verify-native.sh` - verify native setup
- `scripts/verify-amd64.sh` - verify amd64 setup
- `workspace/` - persistent challenge data

## Quick start

```bash
git clone <your-copy-of-this-repo> ctf-lab
cd ctf-lab
./scripts/bootstrap-host.sh
make verify-amd64
```

## Build and enter containers

```bash
make build
make pwn
make web
make rev
```

## Enter amd64 variants

```bash
make build-amd64
make pwn-x86
make web-x86
make rev-x86
```

## Verification

Native:

```bash
make verify
```

amd64:

```bash
make verify-amd64
```

The amd64 verification:

- builds amd64 images
- confirms `uname -m` is `x86_64`
- imports core Python tooling
- compiles an amd64 smoke-test ELF
- runs the compiled ELF inside the amd64 container

## Notes on pinning

This repo intentionally pins only a small set of Python packages that are more likely to affect solve workflows:

- `pwntools`
- `angr`

Everything else is intentionally allowed to move unless it proves fragile in practice.

## Notes on architecture

On Apple Silicon, native runs are fast and usually enough for scripting, web, and many tasks. Use the amd64 override when you need architecture fidelity for x86_64 challenge binaries.
