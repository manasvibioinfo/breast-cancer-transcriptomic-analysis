#!/usr/bin/env Rscript
# Intersects significant DEG tables by Ensembl gene ID.
files <- c(
  GSE139274="results/GSE139274/tables/DESeq2_significant_DEGs.csv",
  GSE233242="results/GSE233242/tables/DESeq2_significant_DEGs.csv",
  GSE243375="results/GSE243375/tables/DESeq2_significant_DEGs.csv"
)
sets <- lapply(files, function(f) {
  if (!file.exists(f)) stop("Missing DEG table: ",f)
  x <- read.csv(f, stringsAsFactors=FALSE)
  if (!"ensembl_gene_id" %in% names(x)) stop("Missing ensembl_gene_id column in ",f)
  unique(na.omit(sub("\\\\.[0-9]+$","",x$ensembl_gene_id)))
})
shared <- Reduce(intersect, sets)
dir.create("results/shared_gene_analysis",recursive=TRUE,showWarnings=FALSE)
write.csv(data.frame(ensembl_gene_id=sort(shared)),
          "results/shared_gene_analysis/shared_genes_three_way_intersection.csv",
          row.names=FALSE)
write.csv(data.frame(dataset=names(sets), significant_DEGs=lengths(sets)),
          "results/shared_gene_analysis/dataset_DEG_counts.csv",row.names=FALSE)
message("Three-way shared gene count: ",length(shared))
