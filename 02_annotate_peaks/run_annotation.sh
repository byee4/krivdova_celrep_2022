#!/bin/bash

### perl 5.10.1

for BED in $(ls /home/bay001/projects/gabriela_chimclip_20201202/permanent_data/02_annotate_peaks/inputs/*.bed ); do
  perl annotate_peaks_bedformat_wproxdistal_lncRNA.pl ${BED} hg19
done
