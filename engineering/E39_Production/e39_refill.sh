#!/bin/bash
# E39 refill driver (HQ 12-11 ruling 2: refill packing). Runs as a 1-core Slurm job on a compute node (sbatch e39_refill.slurm), so it
# survives PC/T3 restarts. Keeps fb31's queued + running Slurm tasks (ALL of fb31's jobs, SMC's included, this driver included) <= CAP,
# topping up chunk by chunk. Each chunk = one sbatch of <= 500 array tasks (E29).
#   Chunk lists: $Q/chunks/*.txt (read in sorted order, re-read every cycle, so lists can be added later), one chunk per line:
#     LABEL|RUN_ROOT|SLURM_FILE (relative to RUN_ROOT)|ARRAY_RANGE|NTASKS|EXTRA_ARGS (optional, passed after the slurm file)
#   State: $Q/submitted.tsv (label, job id, UTC time, tasks). A label in it is never submitted again (no automatic resubmission;
#   failed tasks are retried only by an explicit same-seed retry, never reseeded). Stop: when $Q/FINAL exists and every chunk is submitted.
#   Pause: touch $Q/PAUSE (the loop idles while it exists).
set -uo pipefail
Q=${1:?queue dir}; CAP=${CAP:-600}; POLL=${POLL:-60}
st=$Q/submitted.tsv; touch "$st"; log() { echo "[$(date -Is)] $*"; }
# sbatch from inside a job: drop the driver job's own SLURM_* / SBATCH_* variables so they cannot leak into the submitted arrays
for v in $(compgen -e | grep -E '^(SLURM|SBATCH)_'); do unset "$v"; done
log "refill start: Q=$Q CAP=$CAP POLL=$POLL host=$(hostname)"
while :; do
  if [ -e "$Q/PAUSE" ]; then sleep "$POLL"; continue; fi
  pending=0; submitted_now=0
  for f in $(ls "$Q"/chunks/*.txt 2>/dev/null | sort); do
    while IFS='|' read -r label root sfile arr ntasks extra; do
      [ -z "${label:-}" ] && continue; case $label in \#*) continue;; esac
      grep -q "^${label}	" "$st" && continue
      pending=$((pending + 1))
      [ "$ntasks" -le 500 ] || { log "REFUSED $label: $ntasks > 500 (E29)"; continue; }
      cur=$(squeue -u "$USER" -h -r 2>/dev/null | wc -l) || cur=999999
      if [ $((cur + ntasks)) -gt "$CAP" ]; then break 2; fi
      jid=$(cd "$root" && sbatch --parsable --array="$arr" "$sfile" $extra 2>&1) || { log "sbatch FAILED $label: $jid"; break 2; }
      printf '%s\t%s\t%s\t%s\n' "$label" "$jid" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$ntasks" >> "$st"
      log "submitted $label ($ntasks tasks, array $arr) as $jid; fb31 tasks before: $cur"; submitted_now=$((submitted_now + 1)); pending=$((pending - 1))
    done < "$f"
  done
  if [ "$pending" -eq 0 ] && [ -e "$Q/FINAL" ]; then log "all chunks submitted and FINAL present: driver exits"; exit 0; fi
  sleep "$POLL"
done
