# FXN reference-annotation workflow

[Project overview and complete reproduction requirements](../README.md)

This directory contains three source scripts for extracting FXN reference transcript/exon structures and drawing annotation diagrams. It does not process sample reads or test FRDA disease associations. No inputs, results or successful run logs are committed.

## Workflow and script index

| Order | Script | Inputs | Key outputs |
| --- | --- | --- | --- |
| 1 | [bash/01_extract_FXN_v50.awk](bash/01_extract_FXN_v50.awk) | Uncompressed, quoted-attribute GTF containing FXN transcript/exon records | `FXN_transcripts.tsv`, `FXN_exons.tsv` in the current directory |
| 2 | [R/01_GencodeV50transcripts.R](R/01_GencodeV50transcripts.R) | `tables/FXN_transcripts.tsv`, `tables/FXN_exons.tsv` | `plots/FXN_GENCODE_v50_transcripts.png` |
| 3, optional | [R/02_gencodeV50vsREfseqPlot.R](R/02_gencodeV50vsREfseqPlot.R) | The two GENCODE tables plus externally prepared `tables/FXN_RefSeq_transcripts.tsv` and `tables/FXN_RefSeq_exons.tsv` | `plots/FXN_GENCODE50_vs_RefSeq.png` |

Stage 3 depends on the tables from stage 1 and external RefSeq preparation, not on stage 2's figure. There is no RefSeq extractor or reference downloader in this tree.

## Working directory and execution

Prepare the R environment and verified GTF as explained in the root guide. Starting at the repository root:

```bash
mkdir -p tables plots
cd tables
awk -f ../scripts/bash/01_extract_FXN_v50.awk /absolute/path/gencode.v50.annotation.gtf
cd ..
Rscript scripts/R/01_GencodeV50transcripts.R
# Only after providing both compatible RefSeq tables:
Rscript scripts/R/02_gencodeV50vsREfseqPlot.R
```

The GTF path is illustrative and must be replaced. These commands were checked against source paths but not executed. AWK writes fixed filenames to its working directory and overwrites existing tables; R reads/writes relative to the root. All script parameters and output names are embedded in source.

## Detailed folder guides

- [AWK extraction](bash/README.md): exact columns, selection rules, coordinates and extraction checks.
- [R visualization](R/README.md): dependencies, each script's table contract, figures and interpretation.

The lockfile records R 4.6.2 and renv 1.3.1 but does not lock plotting packages. Script 01 installs packages while running and assumes BiocManager/magrittr are available. The root guide gives preparation steps and reproducibility limitations.

## Interpretation and credit

The figures visualize reference catalogs, not expression, coding potential or disease effects. Both sources must use compatible assemblies and coordinate conventions; release labels in a plot do not prove input provenance. No scientific results or cohort validation are available in this tree.

The source scripts were introduced by [ANKUR77019 in commit 4c82432](https://github.com/AnkitMukherji/Isoform-level-analysis-of-Friedreich-Ataxia/commit/4c8243255c083dfcdd726418b65df5727b16a64d). Preserve contributor credit and consult the [project history, references and license status](../README.md#project-history-credit-and-references).
