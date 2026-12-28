# Analysis scripts

## Inputs now included

The supplied count matrices have been standardised to one row per Ensembl gene ID and compressed under `data/raw/`. Duplicate Ensembl IDs were summed; rows without an Ensembl ID were excluded. Counts were checked to be non-negative integers.

Sample metadata CSVs are in `data/metadata/`. Read `data/metadata/README.md` before running: GSE233242 is 84 samples (42 pairs) although the GEO series record describes 86 samples (43 pairs), and GSE243375 group labels use the order in the supplied workbook.

## Run all datasets

Install R and Bioconductor packages `DESeq2`, `AnnotationDbi`, `org.Hs.eg.db`, plus CRAN packages `ggplot2`, `pheatmap`, `readr`, `dplyr`, `tibble`.

From the repository root:
```bash
bash analysis_scripts/run_all_datasets.sh
```

This runs the three per-dataset config files and then calculates the three-way intersection. Outputs are written under `results/<GSE accession>/`.

The scripts are a newly prepared reimplementation of the methods documented in the dissertation, not the original scripts used for the dissertation. They have not yet been executed here because R/DESeq2 is not installed in this environment. Review sample metadata and contrast direction before interpreting outputs.
