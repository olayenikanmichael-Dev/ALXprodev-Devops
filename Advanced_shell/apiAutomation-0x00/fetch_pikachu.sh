#!/usr/bin/env bash
set -euo pipefail

API_URL="https://pokeapi.co/api/v2/pokemon/pikachu"
OUT="data.json"
ERR="errors.txt"

command -v curl >/dev/null || { echo "curl required"; exit 1; }

echo "Fetching Pikachu..."
http_code=$(curl -sS -w "%{http_code}" -o "$OUT" "$API_URL" 2>curl_err.txt) || true

if [ "$http_code" -eq 200 ]; then
  echo "Saved $OUT ✅"
  rm -f curl_err.txt
else
  ts=$(date -u +"%Y-%m-%dT%H:%M:%SZ")
  echo "$ts - Request failed: HTTP $http_code" >> "$ERR"
  cat curl_err.txt >> "$ERR"
  echo "Error logged to $ERR ❌"
fi
