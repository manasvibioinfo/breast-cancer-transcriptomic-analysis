# Standardised count matrices

The three uploaded matrices have been converted to compressed tab-delimited files with:
- first column `gene_id` (Ensembl ID without version suffix);
- remaining columns named by GEO sample accession (GSM);
- one row per unique Ensembl gene ID;
- duplicate Ensembl IDs summed across rows;
- rows with missing Ensembl IDs removed.

Files:
- `GSE139274_counts_gene_level.tsv.gz`
- `GSE233242_counts_gene_level.tsv.gz`
- `GSE243375_counts_gene_level.tsv.gz`

All retained values were checked to be non-negative integer counts. These are the user-supplied matrices after ID cleanup, not a replacement for the original GEO source files. The GSE139274 count matrix's derivation should be documented (e.g. quantification tool/reference annotation) before publication.
