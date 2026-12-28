#!/usr/bin/env bash
set -euo pipefail
Rscript analysis_scripts/01_deseq2_and_plots.R analysis_scripts/GSE139274_config.csv
Rscript analysis_scripts/01_deseq2_and_plots.R analysis_scripts/GSE233242_config.csv
Rscript analysis_scripts/01_deseq2_and_plots.R analysis_scripts/GSE243375_config.csv
Rscript analysis_scripts/02_shared_gene_intersection.R
