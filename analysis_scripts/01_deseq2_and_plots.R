#!/usr/bin/env Rscript
# Run independently for each GEO cohort.
# Input: raw integer count matrix + sample metadata CSV.
# Output: full DESeq2 results, significant DEGs, volcano/PCA/heatmap figures.

suppressPackageStartupMessages({
  library(DESeq2)
  library(AnnotationDbi)
  library(org.Hs.eg.db)
  library(ggplot2)
  library(pheatmap)
  library(readr)
  library(dplyr)
  library(tibble)
})

args <- commandArgs(trailingOnly = TRUE)
if (length(args) != 1) {
  stop("Usage: Rscript 01_deseq2_and_plots.R <dataset_config.csv>")
}
cfg <- read.csv(args[1], stringsAsFactors = FALSE)
required_cfg <- c("dataset","counts_file","metadata_file","condition_reference",
                  "condition_test","design_type","pair_column","min_samples")
if (!all(required_cfg %in% names(cfg)) || nrow(cfg) != 1) {
  stop("Config must contain: ", paste(required_cfg, collapse=", "), " (one row).")
}
cfg <- cfg[1,]
dataset <- cfg$dataset
outdir <- file.path("results", dataset)
dir.create(file.path(outdir,"tables"), recursive=TRUE, showWarnings=FALSE)
dir.create(file.path(outdir,"figures"), recursive=TRUE, showWarnings=FALSE)

counts_df <- read.delim(cfg$counts_file, check.names=FALSE, stringsAsFactors=FALSE)
if (!"gene_id" %in% names(counts_df)) stop("Counts file must have a gene_id column.")
gene_id <- sub("\\\\.[0-9]+$", "", as.character(counts_df$gene_id))
count_mat <- as.matrix(counts_df[, setdiff(names(counts_df),"gene_id"), drop=FALSE])
storage.mode(count_mat) <- "numeric"
if (anyNA(count_mat) || any(count_mat < 0) || any(count_mat != round(count_mat))) {
  stop("DESeq2 input must contain non-negative integer raw counts.")
}
rownames(count_mat) <- gene_id
if (anyDuplicated(rownames(count_mat))) stop("Duplicate Ensembl IDs after suffix removal; resolve before analysis.")

meta <- read.csv(cfg$metadata_file, stringsAsFactors=FALSE, check.names=FALSE)
if (!all(c("sample_id","condition") %in% names(meta))) stop("Metadata needs sample_id and condition columns.")
if (anyDuplicated(meta$sample_id)) stop("Duplicate sample_id in metadata.")
if (!setequal(colnames(count_mat), meta$sample_id)) {
  stop("Count matrix sample columns and metadata sample_id do not match exactly.")
}
meta <- meta[match(colnames(count_mat), meta$sample_id), , drop=FALSE]
rownames(meta) <- meta$sample_id
meta$condition <- factor(meta$condition, levels=c(cfg$condition_reference,cfg$condition_test))
if (anyNA(meta$condition)) stop("Metadata condition values must match reference/test labels in config.")

design_formula <- if (cfg$design_type == "paired") {
  pair_col <- cfg$pair_column
  if (!nzchar(pair_col) || !pair_col %in% names(meta)) stop("Paired design requires a valid pair_column in metadata.")
  meta[[pair_col]] <- factor(meta[[pair_col]])
  if (anyNA(meta[[pair_col]])) stop("Missing pairing IDs.")
  as.formula(paste("~", pair_col, "+ condition"))
} else if (cfg$design_type == "unpaired") {
  ~ condition
} else stop("design_type must be paired or unpaired.")

min_samples <- as.integer(cfg$min_samples)
keep <- rowSums(count_mat >= 10) >= min_samples
count_mat <- round(count_mat[keep,,drop=FALSE])
if (nrow(count_mat) == 0) stop("No genes remain after low-count filtering.")

dds <- DESeqDataSetFromMatrix(countData=count_mat, colData=meta, design=design_formula)
dds <- DESeq(dds)
res <- results(dds, contrast=c("condition", cfg$condition_test, cfg$condition_reference),
               alpha=0.05, independentFiltering=TRUE)
res_df <- as.data.frame(res) %>%
  rownames_to_column("ensembl_gene_id") %>%
  mutate(gene_symbol=mapIds(org.Hs.eg.db, keys=ensembl_gene_id,
                            column="SYMBOL", keytype="ENSEMBL", multiVals="first"),
         status=case_when(
           !is.na(padj) & padj < 0.05 & log2FoldChange >= 1 ~ "Upregulated",
           !is.na(padj) & padj < 0.05 & log2FoldChange <= -1 ~ "Downregulated",
           TRUE ~ "Not significant"
         )) %>%
  arrange(padj)
write.csv(res_df, file.path(outdir,"tables","DESeq2_all_genes.csv"), row.names=FALSE)
sig <- res_df %>% filter(!is.na(padj), padj < 0.05, abs(log2FoldChange) >= 1)
write.csv(sig, file.path(outdir,"tables","DESeq2_significant_DEGs.csv"), row.names=FALSE)

# Volcano plot
vol <- res_df %>% mutate(neglog10padj=-log10(pmax(padj, .Machine$double.xmin)))
p_vol <- ggplot(vol, aes(log2FoldChange, neglog10padj, colour=status)) +
  geom_point(alpha=0.65, size=1) +
  scale_colour_manual(values=c("Upregulated"="#2878B5","Downregulated"="#C94C4C","Not significant"="grey75")) +
  geom_vline(xintercept=c(-1,1), linetype="dashed") +
  geom_hline(yintercept=-log10(0.05), linetype="dashed") +
  labs(title=paste(dataset,"- Volcano plot"),
       x="log2 fold change (test vs reference)", y="-log10 adjusted p-value",
       colour="DEG status") + theme_classic(base_size=12)
ggsave(file.path(outdir,"figures","volcano_plot.png"),p_vol,width=8,height=6,dpi=300)

# VST, PCA and heatmap
vsd <- vst(dds, blind=FALSE)
pca_data <- plotPCA(vsd, intgroup="condition", returnData=TRUE)
percentVar <- round(100*attr(pca_data,"percentVar"))
p_pca <- ggplot(pca_data, aes(PC1,PC2,colour=condition)) +
  geom_point(size=3, alpha=0.9) +
  labs(title=paste(dataset,"- PCA"), x=paste0("PC1: ",percentVar[1],"% variance"),
       y=paste0("PC2: ",percentVar[2],"% variance"), colour="Condition") +
  theme_classic(base_size=12)
ggsave(file.path(outdir,"figures","PCA_plot.png"),p_pca,width=7,height=6,dpi=300)

top_ids <- sig %>% arrange(padj) %>% slice_head(n=50) %>% pull(ensembl_gene_id)
if (length(top_ids) >= 2) {
  mat <- assay(vsd)[top_ids,,drop=FALSE]
  mat_z <- t(scale(t(mat)))
  mat_z[!is.finite(mat_z)] <- 0
  ann <- data.frame(condition=meta$condition)
  rownames(ann) <- rownames(meta)
  png(file.path(outdir,"figures","top50_DEG_heatmap.png"),width=2400,height=2200,res=300)
  pheatmap(mat_z, annotation_col=ann, show_rownames=FALSE,
           main=paste(dataset,"- Top 50 significant DEGs"))
  dev.off()
} else {
  warning("Fewer than two significant DEGs; heatmap skipped.")
}
write.csv(as.data.frame(colData(dds)),file.path(outdir,"tables","sample_metadata_used.csv"))
writeLines(capture.output(sessionInfo()),file.path(outdir,"sessionInfo.txt"))
message(dataset,": ",nrow(sig)," significant DEGs")
