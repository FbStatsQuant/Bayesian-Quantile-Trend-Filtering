#!/bin/bash
set -euo pipefail
d=engineering/E46_Cost_Update/owls
for s in collect tables figures; do Rscript --vanilla "$d/$s.R"; done
python3 "$d/check.py" > "$d/checks.txt"
cat "$d/checks.txt"
echo "REPORT COMPLETE"
