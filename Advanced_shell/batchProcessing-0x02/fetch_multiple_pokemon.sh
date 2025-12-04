#!/usr/bin/env bash
set -euo pipefail

OUTDIR="../pokemon_data"
mkdir -p "$OUTDIR"
command -v curl >/dev/null || { echo "curl required"; exit 1; }

pokemons=(bulbasaur ivysaur venusaur charmander charmeleon)

for p in "${pokemons[@]}"; do
  echo "Fetching data for $p..."
  if curl -sS "https://pokeapi.co/api/v2/pokemon/$p" -o "$OUTDIR/${p}.json"; then
    echo "Saved data to $OUTDIR/${p}.json ✅"
  else
    echo "Failed to fetch $p" >&2
  fi
  sleep 1
done
