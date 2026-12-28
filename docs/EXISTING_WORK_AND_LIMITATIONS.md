# Existing work preserved for public project presentation

## Purpose
This repository packages the work already completed for the dissertation. The aim is to document and present it clearly, not to require the author to repeat six months of analysis.

## Existing analysis outputs retained
- Three GEO count matrices supplied by the author.
- Existing dissertation volcano plots, PCA plots and heatmaps for all three datasets.
- Existing Venn/shared-gene figure and supplied Ensembl gene lists.
- Existing STRING interaction output, Cytoscape network image and MCC hub-gene ranking.
- Existing reported dataset-level DEG counts and biological interpretation from the dissertation.

## What has been checked during repository preparation
- Count-matrix dimensions and basic integer/non-negative value properties were checked.
- Ensembl identifiers were cleaned for the packaged matrices and duplicate IDs were handled during preparation.
- GSE233242 sample columns were compared with the GEO sample list; 84 of the 86 listed samples are present. The two absent samples are GSM7416151 and GSM7416157. The 84 present samples include 41 complete pairs and two unmatched samples.
- A metadata file for the 41 complete pairs is included as an audit aid, not as a claim that the original dissertation analysis used this exact subset.

## Results that are preserved, not newly recalculated
The reported DEG totals, original plots, 82/83 shared-gene discrepancy, STRING network and MCC rankings are retained from the supplied dissertation materials and result files. The current package does not claim to have independently regenerated these scientific outputs from the count matrices.

## Important limitations
1. The supplied GSE233242 count matrix is missing two GEO samples. Their absence is documented; no counts were invented.
2. The provenance and quantification method for each uploaded count matrix should be stated from the original workflow records if available. Integer-valued data alone do not prove that a matrix is raw-count input suitable for DESeq2.
3. The dissertation reports 83 shared genes, while the supplied workbook contains 82 unique Ensembl IDs. The additional three-ID workbook is a subset of those 82. Without the original per-dataset DEG tables, this discrepancy cannot be independently resolved.
4. The R scripts in `analysis_scripts/` are reproducibility templates based on the methods described in the dissertation. They are not represented as the exact original scripts used to generate the submitted results.
5. The uploaded matrices and metadata should be checked against GEO and data-use terms before public redistribution.

## Recommended GitHub description
“Multi-cohort breast cancer transcriptomic analysis using public GEO RNA-seq datasets, DESeq2-based differential expression, shared-gene comparison, STRING PPI analysis and Cytoscape/cytoHubba hub-gene prioritisation. Repository includes dissertation figures, result tables, source matrices and workflow documentation.”
