# Transcriptomic Analysis of Breast Cancer

> **Release approach: existing-work preservation.** This repository organises the analysis outputs and source files supplied for the completed dissertation. It does not claim that the DESeq2 analysis has been rerun from scratch. Existing DEG counts and dissertation plots are retained as reported results; the uploaded count matrices and sample audit are included as supporting inputs. See `docs/EXISTING_WORK_AND_LIMITATIONS.md` for exactly what is verified and what is not independently regenerated.

Multi-cohort RNA-seq differential expression and protein–protein interaction analysis to identify candidate shared genes and network hubs.

## Study design

Three public NCBI GEO datasets were analysed independently:

| Accession | Cohort / contrast | Design |
|---|---|---|
| [GSE139274](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE139274) | Luminal B tumour vs adjacent tissue | Paired; 4 + 4 samples |
| [GSE233242](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE233242) | Tumour vs normal tissue | Paired; 42 + 42 samples |
| [GSE243375](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE243375) | HER2-positive residual vs pre-treatment tumour | Unpaired; 23 + 158 samples |

## Methods

The dissertation describes Ensembl ID cleanup and annotation, low-count filtering, independent DESeq2 analysis, Benjamini–Hochberg adjustment, and thresholds of `padj < 0.05` and `|log2FC| >= 1`. Pairing factors were included for GSE139274 and GSE233242. Significant DEG lists were intersected by Ensembl ID. The shared list was submitted to STRING v12.0 (Homo sapiens; combined score >= 0.4), and Cytoscape/cytoHubba MCC was used to rank the top 20 hub genes.

## Findings reported in the dissertation

- Significant DEGs: 277 (GSE139274), 5,553 (GSE233242), 11,806 (GSE243375).
- The dissertation reports 83 shared genes.
- STRING network: 166 interactions among 42 connected proteins.
- Leading MCC hubs reported: FOXP3 (350), CD80 (338), IL21R (306), ICOS (247), EOMES (240), STAT1 (234), TNFRSF9 (162), FN1 (110).
- The interpretation discusses immune regulation/T-cell signalling and extracellular-matrix remodelling.

## Current repository contents and reproducibility status

This repository preserves the existing outputs and supporting files from the completed dissertation.

It contains:

- Supplied count matrices for all three GEO datasets.
- Sample metadata and dataset-specific sample audits.
- R scripts documenting the DESeq2 workflow, Ensembl annotation, volcano plots, PCA, heatmaps and DEG intersection.
- Selected figures extracted from the original dissertation report.
- Shared-gene workbooks and STRING/Cytoscape network outputs.
- Hub-gene MCC rankings.
- A public-safe project summary and presentation.

**Reproducibility status:** The original analysis scripts were not available. The included R scripts are documented reimplementations of the reported methods and have not been executed to regenerate the dissertation results. The provenance and suitability of the supplied count matrices, particularly for DESeq2 input, require confirmation. See `docs/EXISTING_WORK_AND_LIMITATIONS.md` for details.

**Not yet fully reproducible:** original raw count matrices and complete sample metadata were not included in the supplied files. The R scripts are a documented reimplementation of the dissertation methods, not the original analysis scripts, and have not been executed against the source matrices. They generate new result tables and plots when correctly formatted inputs are supplied.

## Shared-gene count: verification note

The dissertation text and presentation state **83** shared genes. The supplied workbook `82 common genes.xlsx` contains **82 unique Ensembl IDs**. The separate `common genes-03.xlsx` contains three IDs, all of which are already present in the 82-ID workbook; its union therefore remains 82, not 85. The original three per-dataset DEG tables were not supplied, so the intersection cannot yet be independently recomputed. The supplied 82-ID list is labelled provisional pending comparison with the original DEG tables.

## Limitations

This is computational, hypothesis-generating work. Bulk RNA-seq cannot identify the precise cell types contributing to expression signals. MCC ranking describes network topology and does not prove causality or clinical biomarker validity. Experimental and independent-cohort validation are required.

## Software reported in the dissertation

R 4.4.2; DESeq2 1.46.0; org.Hs.eg.db 3.20.0; ggplot2/pheatmap; STRING v12.0; Cytoscape 3.10.3; cytoHubba 0.1.

## Author and acknowledgements

Add the appropriate author name and acknowledgements only after confirming that public attribution and any third-party acknowledgements are permitted. The public project materials intentionally omit student identifiers, certificates, signatures, supervisor contact details, and organisation-specific confidential information.


## GSE233242 sample audit (important update)

The official GEO record lists 86 samples (43 matched pairs), while the uploaded matrix contains 84 GSM columns. The missing samples are GSM7416151 (Tumor 19) and GSM7416157 (Normal 22). The uploaded matrix therefore contains 41 complete pairs plus two unmatched samples, not 42 complete pairs. The metadata was corrected to use the actual GEO pair numbering; see `docs/GSE233242_SAMPLE_AUDIT.md` and `docs/GSE233242_GEO_vs_matrix_sample_audit.csv`. A 41-complete-pair metadata file is provided for a conservative paired analysis. The count matrix provenance still needs confirmation: GEO's listed processed supplementary file is TPM, which must not be used as raw DESeq2 input.
