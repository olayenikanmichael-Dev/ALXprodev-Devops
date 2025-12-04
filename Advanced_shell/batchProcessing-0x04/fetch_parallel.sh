#!/usr/bin/env bash
set -euo pipefail

OUTDIR="../pokemon_data"
mkdir -p "$OUTDIR"
command -v curl >/dev/null || { echo "curl required"; exit 1; }

MAX_CONCURRENT=3
pokemons=(bulbasaur ivysaur venusaur charmander charmeleon)

fetch_one() {
  local name=$1
  if curl -sS -o "$OUTDIR/${name}.json" "https://pokeapi.co/api/v2/pokemon/${name}"; then
    echo "Saved $name ✅"
  else
    echo "Failed $name" >&2
  fi
}

for p in "${pokemons[@]}"; do
  while [ "$(jobs -rp | wc -l)" -ge "$MAX_CONCURRENT" ]; do
    sleep 0.2
  done
  fetch_one "$p" &
done

wait
echo "All fetches complete."
