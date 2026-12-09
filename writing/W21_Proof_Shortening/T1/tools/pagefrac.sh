#!/bin/bash
# usage: pagefrac.sh main.pdf startpage "start heading regex" endpage "end heading regex"
pdf=$1; p1=$2; h1=$3; p2=$4; h2=$5
f() { pdftotext -f $1 -l $1 -layout "$pdf" - | grep -vE '^\s*$' | awk -v pat="$2" '{n++} $0 ~ pat && !hit {hit=n} END{printf "%d %d\n", hit, n}'; }
read a1 n1 < <(f $p1 "$h1"); read a2 n2 < <(f $p2 "$h2")
echo "start: page $p1, text line $a1 of $n1; end: page $p2, text line $a2 of $n2"
awk -v p1=$p1 -v a1=$a1 -v n1=$n1 -v p2=$p2 -v a2=$a2 -v n2=$n2 'BEGIN{printf "length = %.1f pages\n", (p2 + (a2-1)/n2) - (p1 + (a1-1)/n1)}'
