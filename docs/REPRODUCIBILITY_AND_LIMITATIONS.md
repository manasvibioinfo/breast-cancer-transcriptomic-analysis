# Reproducibility and limitations

## Files needed to reproduce the analysis
1. Raw integer count matrices for each GEO accession.
2. Correct sample metadata with condition labels and paired patient identifiers.
3. The original three significant-DEG tables or the source matrices to regenerate them.
4. Original analysis scripts/logs if exact replication of the dissertation is required.

## What this repository currently provides
- A newly written DESeq2 workflow script and shared-gene intersection script.
- Selected plots extracted from the submitted dissertation report (clearly named as dissertation figures).
- Supplied shared-gene list and PPI/hub outputs.
- Public-safe summary documentation and slides.

## Scientific verification issues
- The dissertation says 83 shared genes, but the supplied workbook has 82 unique IDs. The separate three-ID workbook is a subset of those 82. Recompute the intersection from the three complete DEG tables before finalising the count.
- The new scripts are not claimed to be the exact original scripts and have not been run on source count matrices.
- Dataset-specific sample annotations and paired IDs must be checked against GEO metadata before running the scripts.
- For GSE243375, the documented contrast is residual disease versus pre-treatment. The generated log2 fold-change direction follows this order.

## Public release checklist
- Confirm permission to publish the work and any institutional/company acknowledgements.
- Remove student ID, certificates, signatures, private correspondence, and confidential files.
- Cite the GEO studies and software/database publications.
- Do not upload raw patient-level data unless redistribution terms permit it.
