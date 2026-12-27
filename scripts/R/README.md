# FXN reference-transcript visualization

[Workflow index](../README.md) · [Complete project guide](../../README.md)

These scripts draw reference transcript spans and exon ranges using ggplot2/ggtranscript. An exon is a segment retained in a transcript; the grey overall span is not evidence that intervening bases are retained as RNA. There is no sample-expression analysis or statistical test in either script.

## Contents

- [Environment and working directory](#environment-and-working-directory)
- [01: GENCODE structures](#01-gencode-structures)
- [02: GENCODE versus RefSeq](#02-gencode-versus-refseq)
- [Interpretation and troubleshooting](#interpretation-and-troubleshooting)

## Environment and working directory

Run both scripts from the **repository root**, with `tables/` containing inputs and `plots/` already created. The root guide describes cloning, renv restoration, dependency preparation and complete GENCODE table schemas.

The lockfile records R 4.6.2 and renv 1.3.1 only. The source loads `readr`, `ggplot2`, `magrittr`, `dplyr` and `ggtranscript`; their versions are not pinned. Script 01 installs ggplot2/dplyr/readr, devtools and ggtranscript, then invokes BiocManager for S4Vectors/GenomeInfoDb. It does not install BiocManager first and it loads magrittr without an explicit installation step. Prepare those packages before execution; script 01 can still prompt or change installed versions when rerun. No fixed ggtranscript revision or Bioconductor release is recorded.

Commands below match the inspected source but were not executed during documentation maintenance. No generated figures or run logs are committed.

## 01: GENCODE structures

[Source: 01_GencodeV50transcripts.R](01_GencodeV50transcripts.R)

**Purpose:** visualize the FXN structures extracted from GENCODE, colored by annotated transcript type.

| Contract | Detail |
| --- | --- |
| Inputs | `tables/FXN_transcripts.tsv` and `tables/FXN_exons.tsv`, produced by the [AWK stage](../bash/README.md) |
| Required plotted columns | Both: numeric `start`, `end`, `transcript_id`; exon table also `transcript_type` |
| Output | `plots/FXN_GENCODE_v50_transcripts.png` |
| Figure settings | 14 × 9 inches, 300 dpi; grey transcript spans, exon fill by transcript type |

From the root, after extraction and dependency preparation:

```bash
mkdir -p plots
Rscript scripts/R/01_GencodeV50transcripts.R
```

The script reads the tables with readr, adds transcript-span and exon `geom_range()` layers, applies a white-background theme and saves the figure. Transcript IDs label the y-axis. Transcript spans and exons are reference coordinates; no read counts or abundance are used. Installation calls occur before table loading.

## 02: GENCODE versus RefSeq

[Source: 02_gencodeV50vsREfseqPlot.R](02_gencodeV50vsREfseqPlot.R)

**Purpose:** compare the appearance of two supplied FXN annotation catalogs in separate panels.

| Contract | Detail |
| --- | --- |
| GENCODE inputs | `tables/FXN_transcripts.tsv` and `tables/FXN_exons.tsv` |
| Additional external inputs | `tables/FXN_RefSeq_transcripts.tsv` and `tables/FXN_RefSeq_exons.tsv` |
| Minimum plotted columns | All four tables: numeric `start`, `end`, `transcript_id`; shared column types must be compatible for binding |
| Output | `plots/FXN_GENCODE50_vs_RefSeq.png` |
| Figure settings | 15 × 10 inches, 300 dpi; blue GENCODE exons, orange RefSeq exons, separate annotation panels with free y-scales |

The RefSeq tables and their preparation script are absent. Match the corresponding GENCODE schema where possible and record RefSeq release, source, assembly/accession and coordinate handling. The source subtitle says GRCh38, but no supplied input file proves assembly compatibility.

Once all four tables are available, run from the root:

```bash
Rscript scripts/R/02_gencodeV50vsREfseqPlot.R
```

The script adds `annotation` labels, binds the transcript-table pair and exon-table pair, creates `plot_id` ordering values, and builds a faceted range plot. **The y mapping uses `transcript_id`, not `plot_id`**, so the custom factor ordering does not control the plotted axis through that variable. It does not match equivalent isoforms between sources or compute differences. It reads the stage-1 tables independently of script 01's figure.

## Interpretation and troubleshooting

- Confirm source release, annotation subset and compatible genome coordinates before comparing diagrams. Reference-catalog differences are not proof of disease-specific or tissue-specific splicing.
- Neither plot uses strand to orient transcription or distinguish coding from untranslated sequence. Do not equate the left edge with a 5′ end or infer a protein product.
- Missing files usually indicate the wrong working directory, absent extraction output or absent RefSeq tables. Missing `plots/` can prevent saving.
- Missing-package errors require environment preparation; renv restoration alone cannot restore dependencies absent from its lockfile. Network/build tools may be needed for installation.
- Schema/type inconsistencies can prevent `bind_rows()` or plotting; inspect headers, numeric coordinate types, missing values and IDs before execution.
- Output filenames are fixed; rerunning can replace local figures. There are no command-line options, automatic QC checks, benchmark inputs or documented successful runs.

The source was introduced by [ANKUR77019 in commit 4c82432](https://github.com/AnkitMukherji/Isoform-level-analysis-of-Friedreich-Ataxia/commit/4c8243255c083dfcdd726418b65df5727b16a64d). [ggtranscript documentation](https://dzhang32.github.io/ggtranscript/) explains the plotting framework. See the [project guide](../../README.md#project-history-credit-and-references) for full references, attribution and license status.
