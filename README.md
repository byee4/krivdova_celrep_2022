# krivdova_celrep_2022

Code for the chimeric AGO2 eCLIP analyses in:

> Krivdova G, Voisin V, Schoof EM, Marhon SA, Murison A, McLeod JL, Gabra M, Zeng AGX, Aigner S, Yee BA,
> Shishkin AA, Van Nostrand EL, Hermans KG, Trotman-Grant AC, Mbong N, Kennedy JA, Gan OI, Wagenblast E,
> De Carvalho DD, Salmena L, Minden MD, Bader GD, Yeo GW, Dick JE, Lechman ER.
> **Identification of the global miR-130a targetome reveals a role for TBL1XR1 in hematopoietic stem cell
> self-renewal and t(8;21) AML.** *Cell Reports* 38(10):110481 (2022).
> doi:[10.1016/j.celrep.2022.110481](https://doi.org/10.1016/j.celrep.2022.110481) · PMID 35263585 · PMCID PMC11185845

This repo holds only B. Yee's code (eCLIP / chimeric eCLIP processing at UCSD). The RNA-seq, proteomics,
CUT&RUN, GSEA/EnrichmentMap, TCGA and microarray analyses were done by co-authors and are not included
(see "Co-author analyses").

## Data

| Accession | Content |
|---|---|
| [GSE181140](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE181140) | SuperSeries |
| [GSE180129](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE180129) | Total and miR-130a targeted chimeric AGO2 eCLIP, CD34+ cord blood (CB) and Kasumi-1 (this code) |
| GSE181136, GSE181137, GSE181138, GSE181139, GSE196177 | CUT&RUN, RNA-seq (3 series), NanoString (co-authors) |
| EGAD00001008412 | Raw RNA-seq and CUT&RUN (co-authors) |

eCLIP libraries in GSE180129 (all hg19):

| Library | GEO sample | Description |
|---|---|---|
| Au1 | GSM5470531 | Kasumi-1 total chimeric eCLIP |
| Au5 | GSM5470532 | Kasumi-1 size-matched input |
| Au2, Au3 | GSM5453665, GSM5453666 | CB total chimeric eCLIP rep 1, rep 2 |
| Au6, Au7 | GSM5453667, GSM5453668 | CB size-matched input rep 1, rep 2 |
| Au9 | GSM5453670 | Kasumi-1 miR-130a targeted chimeric eCLIP |
| Au13 | GSM5453669 | CB miR-130a targeted chimeric eCLIP |
| Au14 | GSM5733559 | CB targeted chimeric eCLIP "_2" (see Notes) |

## Contents

| File | What it does | Feeds |
|---|---|---|
| `20210120_standard_eclip/Au_eCLIP.yaml` | eCLIP pipeline (YeoLab eclip 0.7.0, `wf_get_peaks_scatter_chimeric_se`) manifest: IP vs size-matched input, Au1/Au5, Au2/Au6, Au3/Au7 | GEO `gk.Au{1,2,3,5,6,7}...norm.{pos,neg}.bw`, `gk.Au1...peakClusters.normed.compressed.bed` (md5 confirmed); `gk.Au1...peakClusters.bed` (in the GEO submission checksum sheet, but not posted on the GEO sample page); AGO2 peaks in Methods "Chimeric AGO2 eCLIP data analysis" |
| `20210120_standard_eclip/cellsB_IDR.yaml` | IDR / merge_peaks pipeline (0.0.6, `wf_full_IDR_pipeline_2inputs_scatter`) on CB rep 1 and rep 2 | GEO `cellsB_rep1.vs.cellsB_rep2.bed` (md5 confirmed); "CB peaks" track in Fig 3F |
| `20210120_standard_eclip/peak_trackhubs/run_makebigbeds.sh` | Fixes and sorts eCLIP peak BEDs and converts them to bigBed (UCSC hub). Its second loop writes `cellsB_rep1.vs.cellsB_rep2.fx.sorted.bed` | "CB eCLIP Peaks" track in Fig 3F / Fig S3I (`CB-eclip-peaks.bed` in the IGV session is this file, md5 4eeb93d69e47647af39493e8ba5ddfeb) |
| `20210120_standard_eclip/Au_eCLIP/qc/run_qc.sh` | eCLIP read/mapping QC summary (`eclipqc` 0.1.0) | Table S3 (probable) |
| `20210119_total_chimeric/Au-total.yaml` | Chimeric eCLIP pipeline (eclash 0.0.4, `wf_clashseqcore_se_1barcode_scatter`): collapse, bowtie2 reverse-map of miRBase mature miRs, STAR on the mRNA part, PCR dedup | Chimera BAMs used by all downstream steps; Methods "To identify chimeras within total eCLIP datasets" |
| `20210119_total_chimeric/Au-total/qc/run_qc.sh` | Chimera QC summary | Table S3 (probable) |
| `20210119_total_chimeric/bigwigs/run_makebigwigfiles.sh` | RPM-normalized bigWigs from deduplicated chimera BAMs | GEO `Au{1,2,3}.reverse_mir_alignments...norm.{pos,neg}.bw` (md5 confirmed); "Chimeras" tracks in Fig 3F |
| `20210119_targeted_chimeric/Au-targeted.yaml` | Targeted chimeric eCLIP pipeline (eclash 0.0.4, `wf_clashseqcore_targeted_scatter`), filters reads for the miR primer | GEO `gk.Au{9,13,14}...norm.{pos,neg}.bw` (md5 confirmed for Au13) |
| `20210119_targeted_chimeric/Au-targeted/qc/run_qc.sh` | Targeted library QC summary | Table S3 (probable) |
| `01_clipper_targeted/Untitled.ipynb` | Runs CLIPper on deduplicated targeted BAMs | GEO `gk.Au{9,13,14}...peakClusters.bed` (md5 confirmed); "Targeted miR-130a eCLIP" peaks |
| `02_annotate_peaks/run_annotation.sh` | Annotates peaks to GENCODE v19 regions with E. Van Nostrand's `annotate_peaks_bedformat_wproxdistal_lncRNA.pl` (not included) | Inputs to `identify_region_distribution.ipynb`, `04_*`, `05_*` |
| `02_annotate_peaks/identify_region_distribution.ipynb` | Region (CDS/3'UTR/intron) fractions for total and targeted peaks; writes the `*.formatted.txt` peak/gene tables sent to G. Krivdova | Methods "peaks were annotated (Gencode v19) to identify the fractions of bound genic regions" (probable); target gene lists behind Fig 3E-G, Fig 4H, Fig 5N, Table S4 (probable) |
| `04_overlap_targeted_peaks_seeds/run_homer_cmds.ipynb` | De novo HOMER motifs (`analyze_motifs`, eclipanalysis 0.0.3a) on targeted peaks | Methods "De novo motif analysis using HOMER ... expected miRNA seed" (probable) |
| `05_overlap_total_chimeric_eclip_peaks/overlap_chimeric_reads_with_eclip_peaks.ipynb` | Overlaps deduplicated chimeric reads with reproducible (IDR) AGO2 peaks; assigns a miR to each read; pulls miR-130a chimeras | Methods "Chimeric reads were then PCR-deduplicated and overlapped with identified AGO2 peaks"; "miR-130a chimeras" track in Fig 3F; miR-130a target lists (probable). The sample lists in the two loops were edited between runs (first `Au1`/`Au2`/`Au3`, then the `Au2-3-intersectAu{2,3}` reps); the saved cells show the last edit only |
| `05_overlap_total_chimeric_eclip_peaks/inputs/run_samtools_merge.sh` | Merges, sorts and indexes the Au2 and Au3 (CB rep 1, rep 2) miR-130a chimera BAMs from the 05 notebook into `Au2-3-reads_overlapping_IDR_peaks.sorted.bam` | "miR-130a chimeras" track in Fig 3F / Fig S3I (probable: same BAM, md5 030a1db09e79d593c4747183143df192, is in the 2021-06-25 IGV figure folder) |
| `IGV/igv_session.xml` | Desktop IGV session (2021-06-23, from `permanent_data/IGV/gabriela.tar.gz`): CB1/CB2 eCLIP (CLIP), eCLIP (Input) and Chimeric Reads coverage, "CB eCLIP Peaks", miR-130a seed (AGTGCA) tracks, with track names, colors and data ranges | Fig 3F, Fig S3I browser panels (probable: the panels were rendered from this session; the miR-130a chimeras track was added afterwards) |
| `IGV/IGV.ipynb` | igv-jupyterlab preview with CB1/CB2 eCLIP, input and chimera BAMs plus reproducible peaks | Preview of the Fig 3F, Fig S3I tracks (probable) |

## Tools and versions (as loaded by the code)

- eclip pipeline 0.7.0 (CWL/toil): umi_tools 1.0.0, cutadapt 1.14, STAR 2.7.6a (RepBase 18.05, hg19 GENCODE v19 index), samtools 1.6, CLIPper, `overlap_peakfi_with_bam.pl`, `compress_l2foldenrpeakfi_for_replicate_overlapping_bedformat.pl` (https://github.com/YeoLab/eclip)
- merge_peaks / IDR pipeline 0.0.6 (IDR 2.0.2)
- eclash 0.0.4 (chimeric eCLIP; bowtie2 2.2.6, miRBase 22.1 `hsa_mature`, STAR 2.7.6a)
- CLIPper module `clipper/5d865bb` for targeted peaks. Methods cite "CLIPper (3.0)"; the GEO record says 1.2.2. Both refer to the same run; the module loaded is the git commit above.
- HOMER through `eclipanalysis/0.0.3a` (`analyze_motifs`). Methods cite HOMER 4.9.1-6.
- perl 5.10.1, bedtools 2.29.2, `makebigwigfiles`
- Jupyter kernels: `python2essential` (Python 2.7.15) for `01_*` and `04_*`; `python3essential` (Python 3.6.7) for `02_*` and `05_*`; IGV notebook on Python 3.9 with `igv_jupyterlab`

## Co-author analyses (not included)

| Analysis | Co-author(s) | Code |
|---|---|---|
| Peak annotation script `annotate_peaks_bedformat_wproxdistal_lncRNA.pl` | E. L. Van Nostrand | `eric_van_nostrand/annotate_peaks_bedformat_wproxdistal_lncRNA.pl` |
| Chimeric eCLIP and miR-130a targeted library preparation | S. Aigner, A. A. Shishkin, E. L. Van Nostrand | Wet lab, no code |
| RNA-seq (STAR, HTSeq, DESeq2), GSEA, EnrichmentMap, g:Profiler pathway analyses, overlap of eCLIP targets with proteomics/RNA-seq (Figs 2E-F, 3A-B, 3D-E, 3G, 4H-K, 5K-N, 6F-H; Table S4) | G. Krivdova, V. Voisin, G. D. Bader | Not found (Princess Margaret Cancer Centre) |
| Mass spectrometry (MaxQuant, limma) | E. M. Schoof | Not found |
| CUT&RUN (fastp, bowtie2, MACS2, HOMER 4.8, deepTools) (Fig 6C-E) | S. A. Marhon, D. D. De Carvalho | Not found |
| TCGA clustering, deconvolution, ssGSEA (Fig 5A-C, 5M) | A. G. X. Zeng, A. Murison, V. Voisin | Not found |
| NanoString / microarray of CBF-AML patients | L. Salmena | Not found |

## Notes

- Notebook outputs were cleared (outputs removed, `execution_count` and cell metadata reset). Code is otherwise as run.
- Paths refer to TSCC storage (`/home/bay001`, `/projects/ps-yeolab3`, `/projects/ps-yeolab4`). Raw FASTQs are in GEO.
- The sequencing run held 19 libraries (Au1-Au19). The first commit keeps the pipeline manifests as run; the second
  commit removes the libraries that are not in the paper (Au4, Au8, Au10-Au12, Au15-Au19).
- Au14 is listed in GEO as "cells B hsa-miR-130a targeted chimeric eCLIP_2", but the sample sheet and
  `Au-targeted.yaml` give its enrichment primer as miR-126-3p (`CGTACCGTGAGTAATAATGCG`), not miR-130a-3p
  (`CAGTGCAATGTTAAAAGGGCAT`, used for Au9 and Au13). Au9 (Kasumi-1) is titled "cells C" in GEO; in the lab sample
  sheet Kasumi-1 is "cells A".
- The `Au2-3-intersectAu{2,3}...` inputs of `05_*` are renamed symlinks: the BAMs and metrics point to the Au2 and Au3
  chimera outputs of `Au-total.yaml`, and the peak file points to the annotated IDR peaks (`cellsB_rep1.vs.cellsB_rep2.bed`
  through `02_*`). The overlap itself is done in the `05_*` notebook.
- The miR-130a chimera counts in the paper (100 and 890 in Kasumi-1, 67 shared, 40 3'UTR genes; Table S4) are not
  computed by this code. They come from co-author filtering of the tables delivered from `05_*` and `02_*`.
- `IGV/igv_session.xml` keeps the paths of the laptop it was saved on (`/Users/brianyee/Downloads/gabriela/...`); the
  BAMs it loads are copies of the TSCC BAMs named in `IGV/IGV.ipynb`, and `CB-eclip-peaks.bed` is a copy of
  `cellsB_rep1.vs.cellsB_rep2.fx.sorted.bed` from `run_makebigbeds.sh`.
- Table S3 and the supplementary figures could not be downloaded to check against the QC tables and region plots,
  so those links are marked probable.
