# GSE233242 sample audit

Audit performed against the official NCBI GEO Series record for GSE233242 and the uploaded count matrix `GSE233242_raw_count_Ensembl(1).csv`.

- GEO reports 86 samples arranged as 43 matched normal/tumour pairs.
- The uploaded matrix contains 84 GSM sample columns.
- The two GEO samples absent from the uploaded matrix are **GSM7416151 (Tumor 19)** and **GSM7416157 (Normal 22)**.
- Their corresponding samples are present: GSM7416150 (Normal 19) and GSM7416158 (Tumor 22).
- Therefore, the uploaded matrix has 41 complete pairs plus 2 unmatched singleton samples (Normal 19 and Tumor 22). It does not contain 42 complete pairs.

## Correct pairing

The previous metadata file paired samples by the order of columns, which incorrectly shifted pair assignments after the first missing GEO sample. The corrected metadata in `data/metadata/GSE233242_metadata.csv` now follows the pair labels on the GEO record. Use `data/metadata/GSE233242_metadata_41_complete_pairs.csv` for a conservative paired analysis after restricting the count matrix to those 82 GSM columns.

## Important: count provenance remains unverified

The GEO Series record lists a processed supplementary file named `GSE233242_Processed_file_tpm.csv.gz`; sample-level GEO records describe RSEM quantification and state that raw RSEM counts were transformed to TPM. The user-supplied matrix has integer-looking values and count-like column totals, but that alone does not establish that it is the original raw count matrix. Confirm its origin (for example, whether it was generated from SRA FASTQ files using a documented pipeline, or obtained from another source) before using it with DESeq2. Do not use the GEO TPM matrix as DESeq2 raw-count input.

## Uploaded matrix structure observed

- 43,320 rows and 84 GSM columns, plus an index-like first column and an Ensembl ID column.
- 12,893 rows have missing Ensembl IDs.
- 514 duplicated non-missing Ensembl IDs were observed.
- After removing missing IDs and collapsing duplicates, 29,913 unique Ensembl IDs remain (as previously prepared).

Duplicate gene rows should only be summed after confirming that rows represent count features that can legitimately be aggregated. Preserve the original file and document every transformation.

## Recommended next steps

1. Recover or regenerate the two missing samples if the original count-generation pipeline and raw data are available.
2. If they cannot be recovered, use the 41 complete matched pairs for the primary paired DESeq2 comparison and document the two missing samples plus the two unmatched samples excluded from that paired run.
3. Confirm the uploaded matrix is raw counts, not TPM/FPKM/normalised values.
4. Record the exact count-generation pipeline, genome build, annotation release, software versions and sample exclusions.
5. Re-run DESeq2 and regenerate plots only after the above checks.
