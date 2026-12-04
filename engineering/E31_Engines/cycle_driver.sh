#!/bin/bash
# Driver for the Onizuka cycle batches (E29/E28): lists the batches in order and submits ONE at a time. Run from the RUN FOLDER (the folder that
# holds code/ and tasks/). Needs the batch directory made by make_cycle_batches.sh (committed for banded: cycle_batches/banded/).
#   cycle_driver.sh BATCHDIR list            the batches in order with the number of completed tasks (SUCCESS markers) in the run folder
#   cycle_driver.sh BATCHDIR status          the same, for every batch, and which is next
#   cycle_driver.sh BATCHDIR next [--force]  submit the next batch if (a) no job of this user at all is queued or running and
#                                            (b) every earlier batch has all 500 tasks complete (--force skips (b) only)
# State: ./cycle_submitted.tsv (order, job id, UTC time). Nothing is resubmitted automatically; a failed or incomplete batch is retried
# with cycle_retry.slurm from the indices that cycle_onizuka_read.R writes (retry_indices.txt).
set -uo pipefail
bd=${1:?BATCHDIR}; cmd=${2:-list}; force=${3:-}
tsv=$bd/batches.tsv; state=cycle_submitted.tsv; [ -f "$tsv" ] || { echo "no $tsv" >&2; exit 1; }
nz_name() { echo "$1"; }
done_count() {   # completed tasks of one batch: SUCCESS markers under tasks/<method>/<baseline>/<noise>/n_NNNN/
  local m=$1 b=$2 nz=$3 n=$4 meth; case $m in lap) meth=onizuka_lap;; hs) meth=onizuka_hs;; esac
  local root; root=$(printf 'tasks/%s/%s/%s/n_%04d' "$meth" "$b" "$nz" "$n")
  if [ -d "$root" ]; then find "$root" -name SUCCESS 2>/dev/null | wc -l; else echo 0; fi
}
show() {
  printf '%-5s %-26s %-6s %-6s %-6s %-10s %-5s %-12s %s\n' order name n time mem tasks done state slurm
  tail -n +2 "$tsv" | while IFS=$'\t' read -r order name m b nz n first last tasks time mem file impl; do
    d=$(done_count "$m" "$b" "$nz" "$n"); st=pending
    [ "$d" -ge "$tasks" ] && st=complete
    grep -q "^${order}	" "$state" 2>/dev/null && [ "$st" != complete ] && st=submitted
    printf '%-5s %-26s %-6s %-6s %-6s %-10s %-5s %-12s %s\n' "$order" "$name" "$n" "$time" "$mem" "$tasks" "$d" "$st" "$file"
  done
}
case $cmd in
  list|status) show;;
  next)
    if grep -q SET_FROM_PILOT "$tsv"; then echo "refuse: time limits not set in $tsv (set them in make_cycle_batches.sh from the pilot and regenerate)" >&2; exit 5; fi
    inflight=$(squeue -h -u "$USER" -o %j 2>/dev/null | grep -c . || true)   # ANY job of this user (Onizuka, ADMM, E30 joint, selection): one in flight
    [ "$inflight" -eq 0 ] || { echo "refuse: $inflight job(s) of $USER still queued or running (one batch in flight at a time, across projects)" >&2; exit 2; }
    prev_ok=1; nxt=""
    while IFS=$'\t' read -r order name m b nz n first last tasks time mem file impl; do
      d=$(done_count "$m" "$b" "$nz" "$n")
      if grep -q "^${order}	" "$state" 2>/dev/null || [ "$d" -ge "$tasks" ]; then
        [ "$d" -ge "$tasks" ] || prev_ok=0; continue
      fi
      nxt="$order	$name	$file"; break
    done < <(tail -n +2 "$tsv")
    [ -n "$nxt" ] || { echo "nothing left to submit (every batch is complete or submitted)"; exit 0; }
    if [ "$prev_ok" -ne 1 ] && [ "$force" != "--force" ]; then echo "refuse: an earlier submitted batch is not complete; use retry or --force" >&2; exit 3; fi
    IFS=$'\t' read -r order name file <<< "$nxt"
    mkdir -p logs
    out=$(sbatch "$bd/$file") || { echo "sbatch failed" >&2; exit 4; }
    echo "$out"; jid=$(echo "$out" | awk '{print $NF}')
    printf '%s\t%s\t%s\n' "$order" "$jid" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" >> "$state"
    echo "submitted batch $order ($name) as job $jid";;
  *) echo "usage: cycle_driver.sh BATCHDIR list|status|next [--force]" >&2; exit 1;;
esac
