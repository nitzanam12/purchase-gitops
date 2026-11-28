#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")"

export VAULT_ADDR="http://127.0.0.1:8200"

read -rsp "Vault admin token: " VAULT_TOKEN
echo
export VAULT_TOKEN

trap 'unset VAULT_TOKEN' EXIT

vault auth enable kubernetes

vault write auth/kubernetes/config \
  kubernetes_host="https://kubernetes.default.svc:443"

vault secrets enable -path=secret kv-v2

vault policy write purchase-backend policies/backend.hcl
vault policy write purchase-consumer policies/consumer.hcl

vault write auth/kubernetes/role/purchase-backend \
  bound_service_account_names=backend-api \
  bound_service_account_namespaces=purchase \
  token_policies=purchase-backend \
  token_ttl=15m

vault write auth/kubernetes/role/purchase-consumer \
  bound_service_account_names=consumer \
  bound_service_account_namespaces=purchase \
  token_policies=purchase-consumer \
  token_ttl=15m

read -rsp "Backend MongoDB URI: " backend_uri
echo

printf '%s' "$backend_uri" |
  vault kv put -mount=secret purchase/backend uri=-

unset backend_uri

read -rsp "Consumer MongoDB URI: " consumer_uri
echo

printf '%s' "$consumer_uri" |
  vault kv put -mount=secret purchase/consumer uri=-

unset consumer_uri