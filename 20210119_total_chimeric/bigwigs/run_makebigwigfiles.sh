#!/bin/bash

for BAM in $( ls outputs/*.rmDup.bam ); do
  makebigwigfiles \
  --bam ${BAM} \
  --genome /projects/ps-yeolab3/bay001/annotations/hg19/hg19.chrom.sizes \
  --bw_pos ${BAM%.*}.norm.pos.bw \
  --bw_neg ${BAM%.*}.norm.neg.bw \
  --direction f
done
