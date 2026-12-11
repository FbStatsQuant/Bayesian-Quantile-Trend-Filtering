#!/bin/bash
# runs on NOTS login node: split big qr units into ~8 GB chunks (file lists) from their verified-at-source sha lists
M=/scratch/fb31/_relocation_manifests; cd /scratch/fb31
for U in qr_inner_joint qr_inner_individual_S qr_inner_individual; do
  [ -f $M/${U}_c01.paths ] && continue
  cut -c67- $M/$U.sha256 > $M/$U.flist
  xargs -d '\n' stat -c '%s' < $M/$U.flist > $M/$U.fsizes
  paste -d'|' $M/$U.fsizes $M/$U.flist $M/$U.sha256 > $M/$U.joined
  awk -F'|' -v U=$U -v M=$M '
    function flush(){ if(n>0){ printf "%s %d %d\n", lab, n, b > (M "/chunks_" U ".idx"); close(P); close(H); } }
    BEGIN{ c=0; n=0; b=0; }
    { if(n==0){ c++; lab=sprintf("%s_c%02d",U,c); P=M "/" lab ".paths"; H=M "/" lab ".sha256"; }
      print $2 > P; print $3 > H; n++; b+=$1;
      if(b>=8000000000){ flush(); n=0; b=0 } }
    END{ flush() }' $M/$U.joined
  while read lab n b; do
    echo "$n $b" > $M/$lab.stats
    printf '%s\t/scratch/fb31\tother\t.\t%s\n' "$lab" "$n" >> $M/units.tsv
  done < $M/chunks_$U.idx
  cat $M/chunks_$U.idx
done
