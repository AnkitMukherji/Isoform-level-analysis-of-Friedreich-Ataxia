# FXN GTF extraction

[Workflow index](../README.md) · [Complete project guide](../../README.md)

## Script: `01_extract_FXN_v50.awk`

[Source](01_extract_FXN_v50.awk)

**Purpose:** extract reference FXN transcript spans and exon structures into two tab-separated tables for the R visualization scripts. This prepares an annotation catalog; it neither quantifies RNA nor identifies new isoforms.

### Inputs and selection

Pass an uncompressed, nine-column tab-delimited GTF to AWK. Column 3 must contain `transcript`/`exon` feature types and column 9 must use quoted GTF attributes. The script parses semicolon-separated attributes and selects the exact `gene_name` value `FXN`. It is not a generic GFF3 or RefSeq converter.

The intended reference is GENCODE v50, but the parser does not validate release or assembly. The repository does not contain the GTF, checksum or download record. Record those details and the annotation subset used before running. No patient inputs are needed.

### Run in context

Starting at the repository root, after replacing the illustrative absolute input path:

```bash
mkdir -p tables plots
cd tables
awk -f ../scripts/bash/01_extract_FXN_v50.awk /absolute/path/gencode.v50.annotation.gtf
cd ..
```

Requires a shell and AWK; no version is recorded. This source-derived command was not executed during documentation maintenance. The script has no custom options or configurable gene/output paths.

### Outputs and schema

Both files are written to the **current working directory**, hence the temporary change into `tables/`. Each run truncates and regenerates the fixed output files.

| File | Exact column order (actual delimiter: tab) |
| --- | --- |
| `FXN_transcripts.tsv` | `gene_id, gene_name, transcript_id, transcript_name, transcript_type, chromosome, start, end, strand, exon_count` |
| `FXN_exons.tsv` | `chromosome, gene_id, gene_name, transcript_id, transcript_name, transcript_type, start, end, strand, exon_number, exon_id` |

Transcript metadata are collected from transcript features, keyed by `transcript_id`. Exons are written as encountered and counted per transcript. The final transcript table iterates stored transcript IDs without an explicit sort. Missing attributes become empty strings; missing exon counts may also be blank. Counts reflect annotation records, not read counts.

GTF coordinates are copied unchanged: 1-based inclusive, without strand reversal or conversion to BED. Shared exons may occur in multiple transcript rows by design.

### Checks, limitations and next step

Check nonempty FXN rows, expected attributes, duplicate IDs/records, exon-to-transcript membership, numeric ordered coordinates, chromosome/strand consistency and agreement between exon counts and records. These checks are not automated. Header-only output can indicate compressed/incompatible input, a different gene attribute or missing transcript features. The parser does not correct or reject inconsistent annotations.

The expected downstream paths are `tables/FXN_transcripts.tsv` and `tables/FXN_exons.tsv`; return to the root before running the [R visualization scripts](../R/README.md). No actual output tables or validation logs are committed.

Source contribution: [ANKUR77019, commit 4c82432](https://github.com/AnkitMukherji/Isoform-level-analysis-of-Friedreich-Ataxia/commit/4c8243255c083dfcdd726418b65df5727b16a64d). See the [root guide](../../README.md#project-history-credit-and-references) for references, history and license status.
