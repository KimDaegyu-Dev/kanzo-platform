#!/usr/bin/env bash
# Vault policy and Kubernetes auth role for the Kanzo agent. The secret values at
# kv/mcp/kanzo-agent are written separately; this script never touches them.
set -euo pipefail
set +x

[[ $EUID -eq 0 ]] || { echo "Run inside Ubuntu with sudo." >&2; exit 1; }
command -v k3s >/dev/null 2>&1 || { echo "Run on the configured K3s host." >&2; exit 1; }

read -r -s -p "Vault admin token (hidden): " token
echo
pod_token="/tmp/kanzo-vault-token-$$"
cleanup() { k3s kubectl exec -n vault vault-0 -- rm -f "$pod_token" >/dev/null 2>&1 || true; }
trap cleanup EXIT
printf '%s' "$token" | k3s kubectl exec -i -n vault vault-0 -- sh -c 'umask 077; cat >"$1"' sh "$pod_token"
unset token

vault_cmd() {
  k3s kubectl exec -i -n vault vault-0 -- sh -c 'token_file="$1"; shift; export VAULT_TOKEN="$(cat "$token_file")" VAULT_ADDR=http://127.0.0.1:8200; exec vault "$@"' sh "$pod_token" "$@"
}

echo 'path "kv/data/mcp/kanzo-agent" { capabilities = ["read"] }' | vault_cmd policy write kanzo-agent-vso -
vault_cmd write auth/kubernetes/role/kanzo-agent-vso \
  bound_service_account_names=kanzo-agent-vault-auth \
  bound_service_account_namespaces=mcp \
  audience=vault token_policies=kanzo-agent-vso token_ttl=1h
