.PHONY: build build-amd64 verify verify-amd64 pwn web rev pwn-x86 web-x86 rev-x86 clean

build:
	docker compose build

build-amd64:
	docker compose -f compose.yaml -f compose.amd64.yaml build

verify:
	./scripts/verify-native.sh

verify-amd64:
	./scripts/verify-amd64.sh

pwn:
	docker compose run --rm pwn

web:
	docker compose run --rm web

rev:
	docker compose run --rm rev

pwn-x86:
	docker compose -f compose.yaml -f compose.amd64.yaml run --rm pwn

web-x86:
	docker compose -f compose.yaml -f compose.amd64.yaml run --rm web

rev-x86:
	docker compose -f compose.yaml -f compose.amd64.yaml run --rm rev

clean:
	docker compose down --remove-orphans
