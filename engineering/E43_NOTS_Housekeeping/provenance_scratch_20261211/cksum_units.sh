#!/bin/bash
# usage: cksum_units.sh label...   (runs on a compute node)
M=/scratch/fb31/_relocation_manifests
for L in "$@"; do
  IFS=$'\t' read -r lab parent kind dest n < <(awk -F'\t' -v l="$L" '$1==l' $M/units.tsv)
  [ "$lab" = "$L" ] || { echo "unknown unit $L"; continue; }
  echo "$(date -u +%T) start $L"
  cd "$parent" || continue
  mapfile -t PATHS < $M/$L.paths
  find "${PATHS[@]}" -type f -print0 2>$M/$L.find.err | sort -z > $M/$L.files0
  xargs -0 -r sha256sum < $M/$L.files0 > $M/$L.sha256.tmp 2>$M/$L.sha.err
  nf=$(tr -cd '\0' < $M/$L.files0 | wc -c)
  nl=$(wc -l < $M/$L.sha256.tmp)
  bytes=$(xargs -0 -r stat -c %s < $M/$L.files0 | awk '{s+=$1} END{printf "%d", s}')
  mv $M/$L.sha256.tmp $M/$L.sha256
  echo "$nf $bytes" > $M/$L.stats
  echo "$(date -u +%T) done $L files=$nf shalines=$nl bytes=$bytes finderr=$(wc -l < $M/$L.find.err) shaerr=$(wc -l < $M/$L.sha.err)"
done
