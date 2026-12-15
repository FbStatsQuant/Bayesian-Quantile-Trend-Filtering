#!/bin/bash
# Run at repository root. All compilation and fits inherit the same limits.
set -euo pipefail
w="$PWD/_local/tmp/e46"
mkdir -p "$w"/{tmp,lib,cache,src}
name="e46-owls-$1"
shift
high=3G max=4G
if [[ $name = e46-owls-probe ]]; then high=96M max=96M; fi
exec systemd-run --user --unit="$name" --collect --working-directory="$PWD" \
  -p MemoryHigh="$high" -p MemoryMax="$max" -p MemorySwapMax=0 -p OOMPolicy=continue \
  -p "StandardOutput=append:$w/$name.log" -p StandardError=inherit \
  --setenv=TMPDIR="$w/tmp" --setenv=R_USER_CACHE_DIR="$w/cache" --setenv=R_LIBS="$w/lib" \
  --setenv=MAKEFLAGS=-j1 --setenv=OMP_NUM_THREADS=1 --setenv=OPENBLAS_NUM_THREADS=1 \
  --setenv=MKL_NUM_THREADS=1 --setenv=FLEXIBLAS_NUM_THREADS=1 --setenv=PYTHONDONTWRITEBYTECODE=1 \
  "$HOME/.config/bvs-hq/owls/owls_run" -j 1 -- "$@"
