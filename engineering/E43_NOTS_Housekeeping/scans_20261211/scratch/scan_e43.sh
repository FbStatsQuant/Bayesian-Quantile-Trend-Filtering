#!/bin/bash
# E43 scratch inventory: metadata only (stat/du/find -printf). No reads of data, no writes except to OUT.
OUT=/scratch/fb31/BQTF/tmp/e43/scratch
NOW=$(date +%s)
R=/scratch/fb31/BQTF/runs
T=/scratch/fb31/BQTF/tmp
summ() { # $1 = path ; prints one TSV line: path nfiles ndirs nlinks bytes newest_m_d oldest_m_d newest_a_d oldest_a_d
  nice -n 19 ionice -c3 find "$1" -xdev -printf "%y\t%A@\t%T@\t%s\n" 2>/dev/null | awk -F"\t" -v now=$NOW -v p="$1" "
  BEGIN{mn=1e18;mx=0;an=1e18;ax=0}
  {if(\$1==\"f\"){nf++;b+=\$4}else if(\$1==\"d\"){nd++}else if(\$1==\"l\"){nl++}
   if(\$1!=\"d\"){ if(\$3>mx)mx=\$3; if(\$3<mn)mn=\$3; if(\$2>ax)ax=\$2; if(\$2<an)an=\$2 }}
  END{ if(nf+nl==0){mn=mx=an=ax=now}
   printf \"%s\t%d\t%d\t%d\t%d\t%.2f\t%.2f\t%.2f\t%.2f\n\", p, nf, nd, nl, b, (now-mx)/86400, (now-mn)/86400, (now-ax)/86400, (now-an)/86400 }"
}
exts() { # extension breakdown of files under $1
  nice -n 19 ionice -c3 find "$1" -xdev -type f -printf "%f\t%s\n" 2>/dev/null | awk -F"\t" "
  {n=split(\$1,a,\".\"); e=(n>1)?a[n]:\"(none)\"; if(length(e)>8)e=\"(other)\"; c[e]++; s[e]+=\$2}
  END{for(e in c)printf \"%s\t%d\t%d\n\", e, c[e], s[e]}" | sort -t"	" -k3,3nr | head -8 | awk -v p="$1" "{printf \"EXT\t%s\t%s\n\", p, \$0}"
}
echo "# started $(date) host=$(hostname) now=$NOW" > $OUT/scan_summary.tsv
echo -e "# path\tnfiles\tndirs\tnlinks\tbytes\tnewest_mtime_days\toldest_mtime_days\tnewest_atime_days\toldest_atime_days" >> $OUT/scan_summary.tsv
# 1. top-level items of /scratch/fb31 except excluded SMC
for p in /scratch/fb31/BQTF/runs /scratch/fb31/BQTF/logs /scratch/fb31/BQTF/state /scratch/fb31/qr_data /scratch/fb31/transcribe /scratch/fb31/.claude-science; do summ "$p" >> $OUT/scan_summary.tsv; done
# 2. runs, except excluded production
for d in $R/*; do b=$(basename "$d"); case "$b" in E39-prod-k1e3-20261211|E-T21-CYCLE-20261206|E-T21-CYCLE-ADMM-20261207) continue;; esac
  summ "$d" >> $OUT/scan_summary.tsv; exts "$d" >> $OUT/scan_ext.tsv; done
# du depth 2 per run folder (non-excluded)
for d in $R/*; do b=$(basename "$d"); case "$b" in E39-prod-k1e3-20261211|E-T21-CYCLE-20261206|E-T21-CYCLE-ADMM-20261207) continue;; esac
  nice -n 19 ionice -c3 du -x -k -d 2 "$d" 2>/dev/null; done > $OUT/du_runs_d2.txt
# 3. tmp top-level entries: skip e39_* and numeric job dirs modified today (counted only)
TODAY=$(date +%Y-%m-%d)
skipped=0
for d in $T/*; do b=$(basename "$d")
  case "$b" in e39_*) skipped=$((skipped+1)); continue;; e43) continue;; esac
  if [[ "$b" =~ ^[0-9]+(_[0-9]+)?$ ]] && [ "$(stat -c %y "$d" 2>/dev/null | cut -c1-10)" = "$TODAY" ]; then echo "$b" >/dev/null; skipped_num=$((skipped_num+1)); continue; fi
  summ "$d" >> $OUT/scan_tmp.tsv
done
echo "skipped_e39_named=$skipped skipped_numeric_today=${skipped_num:-0}" > $OUT/scan_tmp_skipped.txt
nice -n 19 ionice -c3 du -x -k -d 0 $T 2>/dev/null > $OUT/du_tmp_total.txt
# 4. other small stuff: stat of loose files
stat -c "%n\t%s\t%y\t%x" /scratch/fb31/*.sh /scratch/fb31/*.md /scratch/fb31/BQTF/cyc_check.R > $OUT/loose_files.txt
nice -n 19 ionice -c3 du -x -k -d 2 /scratch/fb31/transcribe /scratch/fb31/qr_data /scratch/fb31/.claude-science /scratch/fb31/BQTF/logs /scratch/fb31/BQTF/state > $OUT/du_misc.txt 2>/dev/null
echo "# done $(date)" >> $OUT/scan_summary.tsv
