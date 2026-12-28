# Sample metadata

The CSVs here are paired with the uploaded count matrices.

- `GSE139274_metadata.csv`: 8 samples; four adjacent and four tumour samples; patient pairing is encoded by the sample labels 5, 9, 11 and 15.
- `GSE233242_metadata.csv`: 84 samples represented in the uploaded count matrix; 42 normal/tumour pairs. The GEO series page describes 43 pairs (86 samples), so two GEO samples are not represented in this count matrix. Pair IDs follow the alternating Normal/Tumor sample order in the GEO series record. Confirm the omitted pair/sample status before final publication.
- `GSE243375_metadata.csv`: 181 samples; 158 pre-treatment and 23 residual-disease samples. The supplied workbook places the 23 residual-disease sample columns after the 158 pre-treatment columns; this ordering is used to assign conditions. Verify against the original sample sheet before interpreting.

Metadata is sample-level information, not inferred from gene expression. Review it against the GEO sample records before final analysis.
