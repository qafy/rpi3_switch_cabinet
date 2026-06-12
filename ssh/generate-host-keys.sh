#!/usr/bin/env bash
# Generate missing SSH host keys in this directory (gitignored).
# Run from repo root: ./ssh/generate-host-keys.sh
set -euo pipefail

SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)
cd "$SCRIPT_DIR"

generate() {
	local type=$1
	local bits=${2:-}
	local key="ssh_host_${type}_key"

	if [[ -f "$key" ]]; then
		echo "skip (exists): $key"
		return
	fi

	if [[ -n "$bits" ]]; then
		ssh-keygen -t "$type" -b "$bits" -f "$key" -N ""
	else
		ssh-keygen -t "$type" -f "$key" -N ""
	fi
}

generate rsa 4096
generate ecdsa 521
generate ed25519

# DSA is deprecated; only generate if you still need it for legacy clients.
if [[ "${GENERATE_DSA_HOST_KEY:-0}" == "1" ]]; then
	generate dsa 1024
fi

echo "Done. Public keys: ssh_host_*_key.pub"
