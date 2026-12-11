#!/bin/bash
# usage: del_unit.sh LABEL "LOCALDEST" "FILES" "BYTES" "SHA_FILE_PATH_ON_NOTS"   (runs on NOTS login node)
M=/scratch/fb31/_relocation_manifests
L=$1; LOCAL=$2; NF=$3; NB=$4
IFS=$'\t' read -r lab parent kind dest n < <(awk -F'\t' -v l="$L" '$1==l' $M/units.tsv)
[ "$lab" = "$L" ] || { echo "unknown $L"; exit 9; }
[ "$kind" = copyonly ] && { echo "copy-only unit, refusing"; exit 9; }
case "$parent" in /scratch/fb31) ;; *) echo "REFUSED: parent $parent not allowed (stop-rule: nothing under bench20261019 or Benchmarks)"; exit 9;; esac
excl=$(grep -c -e extreme_individual -e extreme_joint $M/$L.sha256); NF=$((NF - excl)); cd "$parent" && cur=$(find $(grep -v -e extreme_individual -e extreme_joint $M/$L.paths) -type f 2>/dev/null | wc -l); if [ "$cur" != "$NF" ]; then echo "ABORT: file count now $cur != verified $NF (unit changed since checksum)"; exit 8; fi; echo "count guard ok: $cur"
while IFS= read -r p; do
  case "$p" in *qr_data/extreme_individual*|*qr_data/extreme_joint*) echo "KEEP (live data): $p"; continue;; esac
  case "$p" in ""|.|..|/*|*..*|*truth*|*A3_Horseshoe*|qr_data) echo "REFUSE protected/odd path: $p"; exit 9;; esac
  [ -e "$parent/$p" ] || [ -L "$parent/$p" ] || { echo "missing $parent/$p (already gone?)"; continue; }
  echo "rm -rf $parent/$p"; chmod -R u+w -- "$parent/$p" 2>/dev/null; rm -rf -- "$parent/$p" || exit 7
done < $M/$L.paths
if echo "$L" | grep -q "_c[0-9][0-9]$"; then echo "chunk unit $L deleted (no per-chunk pointer)"; exit 0; fi
cat > "$parent/${L}_MOVED.md" <<EOT
# $L moved off NOTS
Date: $(date -u +%FT%TZ)
Moved paths (relative to $parent): $(tr '\n' ' ' < $M/$L.paths)
Local destination: $LOCAL
Files: $NF   Bytes: $NB
Checksum list (relative to $parent): $M/$L.sha256 (verified locally with sha256sum -c, all OK before deletion)
EOT
echo "deleted $L; pointer $parent/${L}_MOVED.md"
