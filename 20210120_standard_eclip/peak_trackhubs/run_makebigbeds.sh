#!/usr/bin/env bash

# creates bigbed files from eCLIP peaks for uploading to UCSC

for BED in $(ls /home/bay001/projects/gabriela_chimclip_20201202/permanent_data/20210120_standard_eclip/Au_eCLIP/results/*compressed.bed); do
  module load eclip;\
  fix_bed_for_bigbed_conversion.py \
    --input_bed ${BED} \
    --output_fixed_bed ${BED%.*}.fx.bed;\
  sort -k1,1 -k2,2n ${BED%.*}.fx.bed > ${BED%.*}.fx.sorted.bed;\
  bedToBigBed ${BED%.*}.fx.sorted.bed /projects/ps-yeolab4/software/eclip/0.7.0/examples/inputs/star_2_7_6a_gencode19_sjdb//chrNameLength.txt ${BED%.*}.fx.sorted.bb;\
  mv ${BED%.*}.fx.sorted.bb /home/bay001/projects/gabriela_chimclip_20201202/permanent_data/20210120_standard_eclip/peak_trackhubs
done

for BED in $(ls /home/bay001/projects/gabriela_chimclip_20201202/permanent_data/20210120_standard_eclip/cellsB_IDR/results/*rep2.bed); do
  module load eclip;\
  fix_bed_for_bigbed_conversion.py \
    --input_bed ${BED} \
    --output_fixed_bed ${BED%.*}.fx.bed;\
  sort -k1,1 -k2,2n ${BED%.*}.fx.bed > ${BED%.*}.fx.sorted.bed;\
  bedToBigBed ${BED%.*}.fx.sorted.bed /projects/ps-yeolab4/software/eclip/0.7.0/examples/inputs/star_2_7_6a_gencode19_sjdb//chrNameLength.txt ${BED%.*}.fx.sorted.bb;\
  mv ${BED%.*}.fx.sorted.bb /home/bay001/projects/gabriela_chimclip_20201202/permanent_data/20210120_standard_eclip/peak_trackhubs
done
