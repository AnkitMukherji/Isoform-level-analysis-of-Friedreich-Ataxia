# Isoform-level analysis of Friedreich ataxia

**Status: FXN reference-annotation extraction and visualization implemented; cohort-level isoform analysis remains in development.**

This repository is a workspace for isoform-level analysis in Friedreich ataxia (FRDA). An isoform is an alternative RNA transcript produced from a gene, for example through different splice junctions or transcript ends. Studying transcripts separately can address questions that gene-level expression summaries cannot resolve. The current biological focus is **FXN isoform diversity across blood, cardiac and neural datasets in FRDA**, extending earlier gene-level blood and cardiomyocyte transcriptomic work.

The available code starts with **reference transcript structures**: it extracts FXN transcript/exon records from a GENCODE-style GTF and plots GENCODE v50 structures, optionally alongside externally prepared NCBI RefSeq tables. Reference annotations describe catalogued transcripts; these plots do not establish expression, novel isoforms, tissue specificity or disease associations. No cohort data or generated results are committed.

## Contents

- [Objectives and implemented workflow](#objectives-and-implemented-workflow)
- [Repository map](#repository-map)
- [Inputs, provenance and table contracts](#inputs-provenance-and-table-contracts)
- [Environment and setup](#environment-and-setup)
- [Execution order](#execution-order)
- [Outputs and interpretation](#outputs-and-interpretation)
- [QC, limitations and troubleshooting](#qc-limitations-and-troubleshooting)
- [Study information still needed](#study-information-still-needed)
- [Project history, credit and references](#project-history-credit-and-references)

## Objectives and implemented workflow

The immediate objective is to inspect how FXN transcript structures are represented in two annotation resources before undertaking sample-based analysis.

```text
User-supplied GENCODE v50 GTF
  → AWK extraction of gene_name="FXN" transcript and exon records
  → tables/FXN_transcripts.tsv + tables/FXN_exons.tsv
  → R script 01 → GENCODE-only transcript diagram
                      +
Externally prepared, compatible FXN RefSeq transcript/exon tables
  → R script 02 → faceted GENCODE-versus-RefSeq diagram
```

Extraction and plotting are implemented. Reference download, RefSeq table preparation, RNA-seq processing, transcript discovery/quantification and statistical comparisons are not implemented in the current tree. The comparison script reads the extracted tables directly; it does not consume the first figure.

Related workspaces are the [blood-transcriptomics biomarker study](https://github.com/AnkitMukherji/FRDA_Biomarker_Study_From_Blood_Transcriptomics) and [cardiomyocyte transcriptomic analysis](https://github.com/AnkitMukherji/FRDA_Cardiomyopathy_Analysis). Their methods/results should not be assumed to be implemented here.

## Repository map

| Path | Purpose |
| --- | --- |
| [scripts/README.md](scripts/README.md) | Workflow index, dependencies between stages and execution context |
| [scripts/bash/01_extract_FXN_v50.awk](scripts/bash/01_extract_FXN_v50.awk) | Select FXN transcript/exon GTF records and write two TSVs; [extraction guide](scripts/bash/README.md) |
| [scripts/R/01_GencodeV50transcripts.R](scripts/R/01_GencodeV50transcripts.R) | Plot GENCODE transcript spans and exons; includes package-installation calls |
| [scripts/R/02_gencodeV50vsREfseqPlot.R](scripts/R/02_gencodeV50vsREfseqPlot.R) | Combine two annotation catalogs and draw separate panels; [R script guide](scripts/R/README.md) |
| [frda_project.Rproj](frda_project.Rproj) | RStudio project settings, UTF-8 encoding and code-indexing preferences |
| [.Rprofile](.Rprofile), [renv/activate.R](renv/activate.R) | Project-local renv activation/bootstrap |
| [renv.lock](renv.lock), [renv/settings.json](renv/settings.json) | Records R **4.6.2**, renv **1.3.1** and Bioconductor-enabled settings; analysis packages and Bioconductor release are not locked |
| [gitignore.txt](gitignore.txt) | Proposed ignore rules; Git does not apply this filename as a repository-level `.gitignore` |
| `.Rproj.user/` | Committed editor-session state, not scientific inputs |
| [.github/CODEOWNERS](.github/CODEOWNERS) | Assigns review ownership to @AnkitMukherji; not a scientific authorship declaration |

The `tables/` and `plots/` directories are runtime locations to create locally; they are absent from the inspected source tree.

## Inputs, provenance and table contracts

Supply an **uncompressed, tab-delimited GTF**, with nine standard columns and quoted attributes such as `gene_name "FXN"; transcript_id "...";`. The AWK parser selects the exact gene name `FXN` and feature types `transcript` and `exon`. It does not accept GFF3 attribute syntax as an equivalent input, download references, or verify their release.

Scripts label the annotation as **GENCODE v50** and the comparison subtitle as **GRCh38**. The [GENCODE human reference page](https://www.gencodegenes.org/human/) identifies release 50 on GRCh38.p14, but the repository does not record the actual input filename, assembly patch level, annotation subset, download URL/date or checksum. Record these for your chosen file; the plot label alone does not validate provenance. The RefSeq release, assembly accession and preparation procedure are also unrecorded. Both catalogs must use compatible assemblies, coordinates and chromosome naming before comparison.

The extractor writes these exact tab-separated headers:

| Output | Columns in order |
| --- | --- |
| `FXN_transcripts.tsv` | `gene_id, gene_name, transcript_id, transcript_name, transcript_type, chromosome, start, end, strand, exon_count` |
| `FXN_exons.tsv` | `chromosome, gene_id, gene_name, transcript_id, transcript_name, transcript_type, start, end, strand, exon_number, exon_id` |

Here commas describe column order; the actual separator is a tab. Coordinates are copied from GTF without conversion (GTF uses 1-based inclusive positions). Exon rows retain input order; transcript rows follow AWK associative-array iteration and are not explicitly sorted. `exon_count` counts exon records per transcript, not reads or expression.

For comparison, provide `tables/FXN_RefSeq_transcripts.tsv` and `tables/FXN_RefSeq_exons.tsv`. Both must expose at least numeric `start`/`end` and matching `transcript_id` fields. Keep compatible names/types for shared columns because `bind_rows()` combines each table pair. Matching the full corresponding GENCODE schema is the clearest table contract, but the repository supplies neither these tables nor their generator. Do not relabel GENCODE rows as RefSeq or assume this AWK parser works on a RefSeq source.

No public study accession or access procedure is committed. This reference-only stage requires no patient-level inputs.

## Environment and setup

Clone and enter the repository root:

```bash
git clone https://github.com/AnkitMukherji/Isoform-level-analysis-of-Friedreich-Ataxia.git
cd Isoform-level-analysis-of-Friedreich-Ataxia
R -e 'renv::restore()'
mkdir -p tables plots
```

You need Git, a shell, AWK and R; RStudio is optional. The recorded R version is 4.6.2; other versions have not been tested here. Restoration may bootstrap renv and require network access. **The lockfile currently records only renv**, so restoration alone does not install the analysis dependencies.

The R source uses `readr`, `ggplot2`, `magrittr`, `dplyr` and `ggtranscript`. Script 01 also installs `devtools` and calls `BiocManager::install()` for `S4Vectors` and `GenomeInfoDb`, without first installing BiocManager. An initial interactive R session at the repository root can prepare the missing packages:

```r
install.packages(c("ggplot2", "dplyr", "readr", "magrittr", "devtools", "BiocManager"))
devtools::install_github("dzhang32/ggtranscript")
BiocManager::install(c("S4Vectors", "GenomeInfoDb"))
```

These preparation commands follow the source imports/install calls; **they and the analysis commands below were not executed during documentation maintenance**. Installation may require system build tools. Script 01 repeats installation calls when run, so it can prompt for updates or change installed versions. No fixed ggtranscript commit or analysis-package versions are recorded. Use an isolated project environment and record resolved versions/session information for any scientific run.

## Execution order

### 1. Extract the GENCODE FXN catalog

From the repository root, replace the example absolute path with your verified, decompressed GTF:

```bash
cd tables
awk -f ../scripts/bash/01_extract_FXN_v50.awk /absolute/path/gencode.v50.annotation.gtf
cd ..
```

The GTF filename above is an illustrative local path, not a committed/downloaded file. The script has no command-line options; the input filename is passed to AWK. Its output names are fixed and written to the **current working directory**, which is why extraction runs inside `tables/`. Running it again overwrites both table headers/files and regenerates their contents.

Before plotting, check that both tables have FXN rows, expected attributes and compatible coordinates; see [QC](#qc-limitations-and-troubleshooting).

### 2. Plot the GENCODE structures

Run from the **repository root**, where the relative `tables/` and `plots/` paths resolve:

```bash
Rscript scripts/R/01_GencodeV50transcripts.R
```

This draws grey transcript-span ranges and exons colored by `transcript_type`, with transcript identifiers on the y-axis. It saves `plots/FXN_GENCODE_v50_transcripts.png` at 14 × 9 inches, 300 dpi. These dimensions are hard-coded figure settings, not biological parameters.

### 3. Compare with RefSeq, when its tables are available

Prepare and document the two RefSeq TSVs described above; their preparation is an unresolved external step. Then, from the repository root:

```bash
Rscript scripts/R/02_gencodeV50vsREfseqPlot.R
```

The script combines transcript/exon tables, adds annotation labels, and plots separate GENCODE and RefSeq panels with free y-scales. GENCODE exons are blue (`#377EB8`), RefSeq exons orange (`#E68632`). It saves `plots/FXN_GENCODE50_vs_RefSeq.png` at 15 × 10 inches, 300 dpi. There are no command-line parameters; paths, labels and plotting settings are embedded in the source.

## Outputs and interpretation

| Expected local output | Meaning and limits |
| --- | --- |
| `tables/FXN_transcripts.tsv` | One row per selected GTF transcript record identifier, with its span and counted exon records |
| `tables/FXN_exons.tsv` | One row per selected exon record; exons shared by transcripts appear in each transcript's records |
| `plots/FXN_GENCODE_v50_transcripts.png` | Catalogued transcript/exon layouts, not measured transcript abundance |
| `plots/FXN_GENCODE50_vs_RefSeq.png` | Visual differences between supplied catalogs; not an isoform equivalence test or evidence of disease-associated splicing |

No generated tables, figures, execution logs or validated biological findings are committed. These are expected paths inferred from the source, not reproduced results.

Genomic position increases along the x-axis. Strand is retained in the TSVs but is not used to reverse axes or mark transcription direction. A leftmost end therefore should not automatically be called a 5′ end. The diagrams do not distinguish coding sequence from untranslated sequence, infer protein products, or establish which isoforms are present in blood, cardiac or neural samples.

## QC, limitations and troubleshooting

- **Check reference compatibility:** verify assembly/accession, release, annotation subset and coordinate system for both resources. Annotation differences can reflect catalog scope or curation rather than biology.
- **Check extraction:** empty/header-only tables can arise from the wrong gene attribute, absent transcript records, compressed input or incompatible format. Missing attributes become empty strings; the parser does not enforce completeness.
- **Check identifiers and coordinates:** every exon transcript ID should have the expected transcript row; inspect duplicates, exon counts, chromosome consistency, strand, and numeric `start <= end`. The scripts do not implement these checks.
- **Missing-file errors:** create `tables/` and `plots/`, run extraction inside `tables/`, and launch R scripts from the root. The comparison additionally requires both external RefSeq tables.
- **Missing packages/install failures:** the lockfile is incomplete for plotting. BiocManager and magrittr need explicit preparation; network access, compilers and compatible Bioconductor packages may be needed. Investigate installation output rather than assuming restoration supplied everything.
- **Table binding errors:** incompatible shared column types can stop `bind_rows()`; reconcile the external RefSeq schema and document any conversions.
- **Ordering:** script 02 creates ordered `plot_id` values but maps the plotted y-axis to `transcript_id`. Its intended custom ordering is therefore not applied through `plot_id`.
- **Validation:** no automated tests, benchmark inputs or recorded successful runs are present. Neither scientific execution nor figure rendering was validated in this documentation review.

For future cohort analysis, read coverage, transcript ambiguity, tissue/batch composition, clinical covariates and multiple testing will require explicit treatment. Those analyses are not implemented by these reference plots.

## Study information still needed

| Area | Missing information |
| --- | --- |
| Samples/design | Cohort, biological replicates, tissue/cell models, conditions, time points, covariates and sample/metadata schema |
| Assay | Read technology, library preparation, sequencing configuration, accession/access conditions and QC thresholds |
| References | Actual input files, checksums, GENCODE subset/build and RefSeq release/assembly plus its table-generation code |
| Sample analysis | Discovery/quantification strategy, parameters, statistical design, validation controls and independent support |
| Reproduction | Complete locked dependencies, execution logs, example inputs and reviewed outputs |

Use study inputs only through authorized access. Restricted and patient-level data belong in approved storage.

## Project history, credit and references

This repository was previously named `FRDA_Analysis`; its history includes a restart that removed the earlier analysis tree. The current guide describes available files and does not represent removed analyses as present.

The extraction and visualization source was introduced by **[ANKUR77019](https://github.com/ANKUR77019)** in [commit 4c82432](https://github.com/AnkitMukherji/Isoform-level-analysis-of-Friedreich-Ataxia/commit/4c8243255c083dfcdd726418b65df5727b16a64d). Historical commits also include **AnkitMukherji**. Consult the [commit history](https://github.com/AnkitMukherji/Isoform-level-analysis-of-Friedreich-Ataxia/commits/main/) for attribution; repository ownership and review ownership do not imply sole scientific authorship.

No repository-level license file or analysis-specific publication citation is present. Public visibility does not establish a reuse license. Supporting resource documentation:

- [GENCODE human annotation](https://www.gencodegenes.org/human/)
- [NCBI RefSeq](https://www.ncbi.nlm.nih.gov/refseq/)
- [ggtranscript plotting documentation](https://dzhang32.github.io/ggtranscript/)
- [renv environment management](https://rstudio.github.io/renv/)

[Research portfolio](https://github.com/AnkitMukherji) · [CV index](https://github.com/AnkitMukherji/CV)
