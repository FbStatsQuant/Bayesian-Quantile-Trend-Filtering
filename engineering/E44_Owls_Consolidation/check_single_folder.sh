#!/usr/bin/env bash
# E44 acceptance item zero (Felipe 12-11, P18): "there cannot be more than 1 bqtf folder when done".
# READ-ONLY. Run after the "go E44 removal" gate:
#     bash ~/BQTF-owls/engineering/E44_Owls_Consolidation/check_single_folder.sh
# Prints the ls evidence and one PASS/FAIL/WARN line per check. Exit 0 = no FAIL.
# It changes nothing: only ls, find, grep, git read commands, sha256sum -c.
set -u
H=/home/fb31
REPO=$H/BQTF-owls
PAT='bqtf|quantile[-_]trend|bayesian-quantile'
fail=0
pass() { printf 'PASS  %s\n' "$1"; }
bad()  { printf 'FAIL  %s\n' "$1"; fail=1; }
warn() { printf 'WARN  %s\n' "$1"; }
hr()   { printf '\n==== %s ====\n' "$1"; }

hr "Evidence 1: ls -d ~/*"
ls -d "$H"/*
hits=$(ls -d "$H"/* "$H"/.[!.]* 2>/dev/null | grep -iE "$PAT" | grep -vx "$REPO")
if [ -z "$hits" ]; then pass "only ~/BQTF-owls matches /$PAT/ in ~"; else bad "other BQTF-named entries in ~:"; echo "$hits"; fi

hr "Evidence 2: ls ~/.t3/worktrees"
ls "$H/.t3/worktrees"
hits=$(ls "$H/.t3/worktrees" 2>/dev/null | grep -iE "$PAT")
if [ -z "$hits" ]; then pass "no BQTF entry under ~/.t3/worktrees"; else bad "BQTF worktrees remain: $hits"; fi

hr "Evidence 2b: Claude CLI state (~/.claude*/projects, ~/.cache/claude-cli-nodejs)"
# HQ R21 (12-11): only the live -home-fb31-BQTF-owls* entries may match.
cl=$(ls -d "$H"/.claude*/projects/* "$H"/.cache/claude-cli-nodejs/* 2>/dev/null | grep -iE "$PAT")
printf '%s\n' "$cl" | grep .
cl_bad=$(printf '%s\n' "$cl" | grep . | grep -vE '/-home-fb31-BQTF-owls[^/]*$' || true)
if [ -z "$cl_bad" ]; then pass "Claude CLI state: only -home-fb31-BQTF-owls* entries match"
else bad "old-path Claude CLI state remains:"; printf '%s\n' "$cl_bad"; fi

hr "Removed paths (E44 INVENTORY removal list)"
for p in "$H/Bayesian-Quantile-Trend-Filtering" "$H/bqtf-wt-e21" \
         "$H/.t3/worktrees/Bayesian-Quantile-Trend-Filtering" "$H/lean-build" \
         /tmp/RtmpAL0C6C /tmp/Rtmpf4zsZI /tmp/RtmpoNZlqW /tmp/RtmpTgZsTa /tmp/Rtmpys8YMM /tmp/RtmpzZXDco; do
  if [ -e "$p" ] || [ -L "$p" ]; then bad "still exists: $p"; else pass "absent: $p"; fi
done

hr "Evidence 3: BQTF grep of /tmp (names, depth <= 4, owner fb31)"
# Claude Code session scratch dirs are named after the session cwd (-home-fb31-BQTF-owls...).
tmp_hits=$(find /tmp -maxdepth 4 -user fb31 2>/dev/null | grep -iE "$PAT|e39code" | sort)
claude_live=$(printf '%s\n' "$tmp_hits" | grep -E '^/tmp/claude-[0-9]+/-home-fb31-BQTF-owls[^/]*$' || true)
other=$(printf '%s\n' "$tmp_hits" | grep -vE '^/tmp/claude-[0-9]+/-home-fb31-BQTF-owls' | grep . || true)
printf '%s\n' "$tmp_hits" | grep . | sed -n '1,200p'
if [ -z "$other" ]; then pass "no BQTF files in /tmp outside Claude session scratch dirs"
else bad "BQTF items in /tmp:"; printf '%s\n' "$other" | sed -n '1,50p'; fi
if [ -n "$claude_live" ]; then
  printf 'INFO  %s\n' "tool-fixed exception (HQ ruling 12-11): Claude harness scratch for ~/BQTF-owls (live sessions; not removed; no BQTF content may be kept there):"
  printf '%s\n' "$claude_live"
fi
# content check: small text files of fb31 directly in /tmp (depth 1-2), outside claude dirs
c=$(find /tmp -maxdepth 2 -user fb31 -type f -size -2M ! -path '/tmp/claude-*' 2>/dev/null \
      | xargs -r grep -lIiE 'BQTF-owls|Bayesian-Quantile-Trend-Filtering' 2>/dev/null)
if [ -z "$c" ]; then pass "no small /tmp text file (depth<=2) mentions BQTF"; else bad "/tmp files mention BQTF:"; echo "$c"; fi

hr "Repo checks"
n=$(git -C "$REPO" worktree list | wc -l)
if [ "$n" -eq 1 ]; then pass "git worktree list of ~/BQTF-owls has 1 line"; else warn "~/BQTF-owls has $n worktrees:"; git -C "$REPO" worktree list; fi
if git -C "$REPO" check-ignore -q _local/x; then pass "_local/ is gitignored"; else bad "_local/ not ignored"; fi
s=$(git -C "$REPO" ls-files -- _local | wc -l)
[ "$s" -eq 0 ] && pass "no file under _local/ is tracked by git" || bad "$s files under _local/ are tracked"

hr "Archive integrity (_local/outside_20261211, _local/old_clone_20261211)"
for M in "$REPO/_local/outside_20261211"; do
  if [ -f "$M/SHA256SUMS" ] && (cd "$M" && sha256sum -c --quiet SHA256SUMS >/dev/null 2>&1); then
    pass "sha256sum -c $M/SHA256SUMS ($(wc -l < "$M/SHA256SUMS") files)"
  else bad "sha256 check failed or manifest missing in $M"; fi
  # its 47 symlinks are faithful copies of tool links (some absolute or broken at the source); count only
  printf 'INFO  %s symlinks in %s (not data; see OUTSIDE_TRACES.md)\n' "$(find "$M" -type l | wc -l)" "$M"
done
[ -d "$REPO/.git" ] && pass "$REPO exists" || bad "$REPO missing"
nfs=$(find "$H" "$H/.t3/worktrees" -maxdepth 1 -name '.nfs*' 2>/dev/null)
[ -z "$nfs" ] && pass "no .nfs* residue in ~ or ~/.t3/worktrees" || { bad ".nfs* residue:"; echo "$nfs"; }
A=$REPO/_local/old_clone_20261211
x=$(find "$A" -xtype l 2>/dev/null)
[ -z "$x" ] && pass "no broken symlinks in $A" || { bad "broken symlinks:"; echo "$x"; }
y=$(find "$A" -type l -printf '%p -> %l\n' 2>/dev/null | grep -E '^[^>]*-> /' || true)
[ -z "$y" ] && pass "no absolute symlinks in $A" || { bad "absolute symlinks:"; echo "$y"; }
if [ -f "$A/SHA256SUMS" ]; then
  if (cd "$A" && sha256sum -c --quiet SHA256SUMS >/dev/null 2>&1); then
    pass "sha256sum -c $A/SHA256SUMS ($(wc -l < "$A/SHA256SUMS") files)"
  else bad "sha256sum -c failed in $A (run it by hand to see which files)"; fi
else bad "missing $A/SHA256SUMS"; fi

hr "Result"
if [ "$fail" -eq 0 ]; then echo "ITEM ZERO: PASS (~/BQTF-owls is the only BQTF folder)"; else echo "ITEM ZERO: FAIL"; fi
exit "$fail"
