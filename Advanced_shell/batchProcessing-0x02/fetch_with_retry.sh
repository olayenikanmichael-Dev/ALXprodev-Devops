#!/usr/bin/env bash
set -euo pipefail

OUTDIR="../pokemon_data"
mkdir -p "$OUTDIR"
ERRLOG="../pokemon_data/errors.txt"
command -v curl >/dev/null || { echo "curl required"; exit 1; }

fetch_retry() {
  local name=$1
  local attempts=0
  local max=3
  local wait=1
  while [ $attempts -lt $max ]; do
    attempts=$((attempts+1))
    if curl -sS -o "$OUTDIR/${name}.json" "https://pokeapi.co/api/v2/pokemon/${name}"; then
      echo "Saved data to $OUTDIR/${name}.json ✅"
      return 0
    else
      echo "Attempt $attempts for $name failed. Retrying in ${wait}s..."
      sleep $wait
      wait=$((wait * 2))
    fi
  done
  echo "$(date -u +"%Y-%m-%dT%H:%M:%SZ") - Failed to fetch $name after $max attempts" >> "$ERRLOG"
  return 1
}

pokemons=(bulbasaur ivysaur venusaur charmander charmeleon)
for p in "${pokemons[@]}"; do
  echo "Fetching $p..."
  fetch_retry "$p" || echo "Skipping $p after retries."
done
