#!/bin/bash
# E43 phase 1 inventory scan of /projects/ml75/fb31/BQTF (read-only). Runs as a Slurm job, never on the login node.
# Excluded from every listing: .git internals, the two E39 authoritative cycle copies (du -sk total only).
set -u
OUT=/scratch/fb31/BQTF/tmp/e43/projects
R=/projects/ml75/fb31/BQTF
cd "$R" || exit 1
echo "host=$(hostname) start=$(date -Is)"
NI="nice -n 19 ionice -c3"

echo "== du -x -k -d 3 (excl .git and the 2 cycle copies)"
$NI du -x -k -d 3 --exclude=.git --exclude=E-T21-CYCLE-20261206 --exclude=E-T21-CYCLE-ADMM-20261207 . | sort -n > "$OUT/du_d3.txt"
echo "du_d3 lines: $(wc -l < "$OUT/du_d3.txt") at $(date -Is)"

echo "== du -sk special items (size only)"
$NI du -x -sk .git runs/E-T21-CYCLE-20261206 runs/E-T21-CYCLE-ADMM-20261207 2>&1 > "$OUT/du_special.txt"
cat "$OUT/du_special.txt"

echo "== find -printf (type, size, blocks512, mtime epoch, path), excl .git and the 2 cycle copies"
$NI find . \( -path ./.git -o -path ./runs/E-T21-CYCLE-20261206 -o -path ./runs/E-T21-CYCLE-ADMM-20261207 \) -prune -o -printf '%y\t%s\t%b\t%T@\t%p\n' > "$OUT/find_all.tsv"
echo "find lines: $(wc -l < "$OUT/find_all.tsv") at $(date -Is)"

echo "== aggregate per item"
awk -F'\t' '
{
  t=$1; s=$2; b=$3; m=$4; p=$5;
  n=split(p, a, "/");           # a[1]="." a[2]=top a[3]=sub ...
  if (n < 2) { next }
  top=a[2];
  if (top=="runs" || top=="ops" || top=="tmp" || top=="archive" || top=="_to_delete") {
    if (n < 3) { key="./" top "/"; }   # the folder itself
    else key="./" top "/" a[3];
  } else key="./" top;
  if (t=="f") { nf[key]++; by[key]+=s; bl[key]+=b*512;
     if (!(key in mn) || m<mn[key]) mn[key]=m; if (!(key in mx) || m>mx[key]) mx[key]=m; }
  else if (t=="d") nd[key]++;
  else if (t=="l") nl[key]++;
  else no[key]++;
  seen[key]=1;
}
END {
  printf "key\tfiles\tdirs\tsymlinks\tother\tapparent_bytes\tdisk_bytes\tmin_mtime\tmax_mtime\n";
  for (k in seen) printf "%s\t%d\t%d\t%d\t%d\t%.0f\t%.0f\t%.0f\t%.0f\n", k, nf[k], nd[k], nl[k], no[k], by[k], bl[k], mn[k], mx[k];
}' "$OUT/find_all.tsv" | sort > "$OUT/agg_items.tsv"
echo "agg lines: $(wc -l < "$OUT/agg_items.tsv")"

echo "== file counts by extension/size class (runs/ and tmp/ only), top big files"
$NI awk -F'\t' '$1=="f" && $2>50000000 {printf "%d\t%s\n", $2, $5}' "$OUT/find_all.tsv" | sort -rn | head -60 > "$OUT/big_files.tsv"
echo "big files (>50MB): $(wc -l < "$OUT/big_files.tsv")"

echo "== mode/owner survey of the runs/ folders (stat, top level only)"
for d in runs/*/; do d=${d%/}; case "$d" in runs/E-T21-CYCLE-*) echo "excluded $d"; continue;; esac; stat -c "%a %U %G %y %n" "$d"; done > "$OUT/runs_stat.txt" 2>&1
for d in runs/*/; do d=${d%/}; case "$d" in runs/E-T21-CYCLE-*) echo "excluded $d"; continue;; esac; if [ -e "$d/MANIFEST.sha256" ]; then echo "MANIFEST $d"; elif [ -e "$d/SHA256SUMS" ]; then echo "SHA256SUMS $d"; else echo "none $d"; fi; done > "$OUT/runs_seal.txt"
for d in runs/*/; do d=${d%/}; case "$d" in runs/E-T21-CYCLE-*) continue;; esac; ls -la --time-style=long-iso "$d/MANIFEST.sha256" 2>/dev/null; done > "$OUT/runs_manifest_ls.txt"

echo "end=$(date -Is)"
