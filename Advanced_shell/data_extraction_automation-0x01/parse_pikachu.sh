#!/usr/bin/env bash
set -euo pipefail

FILE="../apiAutomation-0x00/data.json"
command -v jq >/dev/null || { echo "jq required"; exit 1; }

name=$(jq -r '.name' "$FILE")
height=$(jq -r '.height' "$FILE")
weight=$(jq -r '.weight' "$FILE")
type=$(jq -r '.types[0].type.name' "$FILE")

height_m=$(awk -v h="$height" 'BEGIN{printf "%.1f", h/10}')
weight_kg=$(awk -v w="$weight" 'BEGIN{printf "%.0f", w/10}')

name_cap=$(echo "$name" | sed 's/.*/\u&/')
type_cap=$(echo "$type" | sed 's/.*/\u&/')

echo "$name_cap is of type $type_cap, weighs ${weight_kg}kg, and is ${height_m}m tall."
