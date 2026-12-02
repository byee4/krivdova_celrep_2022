samtools merge Au2-3-reads_overlapping_IDR_peaks.bam Au2-3-intersectAu2.reverse_mir_alignments.filtered.chimeric_candidates.STARAligned.outSo.rmDup.bammiR-130a.sorted.bam Au2-3-intersectAu3.reverse_mir_alignments.filtered.chimeric_candidates.STARAligned.outSo.rmDup.bammiR-130a.sorted.bam
samtools sort Au2-3-reads_overlapping_IDR_peaks.bam > Au2-3-reads_overlapping_IDR_peaks.sorted.bam 
samtools index Au2-3-reads_overlapping_IDR_peaks.sorted.bam
