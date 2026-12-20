# Isoform-level analysis of Friedreich ataxia

**Status: project scaffold; analysis implementation has not yet been committed.**

This repository is a workspace for isoform-level analysis in Friedreich ataxia (FRDA). An isoform is an alternative RNA transcript produced from a gene, for example through different splice junctions or transcript ends. Studying transcripts separately can address questions that gene-level expression summaries cannot resolve. The current biological focus is **FXN isoform diversity across blood, cardiac and neural datasets in FRDA**. This extends earlier gene-level blood and cardiomyocyte transcriptomic work. This scope describes ongoing research; the current files do not document the full study design or implement a transcript-analysis method.

## Contents

- [Current scope](#current-scope)
- [Repository map](#repository-map)
- [Environment and setup](#environment-and-setup)
- [Data and study requirements](#data-and-study-requirements)
- [Outputs and interpretation](#outputs-and-interpretation)
- [Reproducibility and project history](#reproducibility-and-project-history)

## Current scope

The current default branch contains an R project and environment-management scaffold. There are no analysis scripts, notebooks, datasets, transcript references, result tables or figures in the current tree. No computational stages, isoform findings or completed validation can be inferred from the project name.

Related FRDA workspaces are the [blood-transcriptomics biomarker study](https://github.com/AnkitMukherji/FRDA_Biomarker_Study_From_Blood_Transcriptomics) and [cardiomyocyte transcriptomic analysis](https://github.com/AnkitMukherji/FRDA_Cardiomyopathy_Analysis). They have separate scopes and availability; their methods or results should not be assumed to be implemented here.

## Repository map

| Path | Purpose and current limits |
| --- | --- |
| [`frda_project.Rproj`](frda_project.Rproj) | RStudio project settings, UTF-8 encoding and code-indexing preferences. It is not an analysis entry point. |
| [`.Rprofile`](.Rprofile) | Sources `renv/activate.R` when R starts in the project. |
| [`renv.lock`](renv.lock) | Records R **4.6.2** and `renv` **1.3.1**. Only the environment manager is locked; analysis dependencies have not been recorded. |
| [`renv/activate.R`](renv/activate.R) | Project-local renv activation/bootstrap code. |
| [`renv/settings.json`](renv/settings.json) | Environment settings, with Bioconductor enabled but no Bioconductor version selected. |
| [`gitignore.txt`](gitignore.txt) | Text containing proposed ignore rules. Git does not automatically apply a file with this name as a repository `.gitignore`. |
| `.Rproj.user/` | Committed editor-session state; not a scientific input or workflow. |

## Environment and setup

For environment inspection, clone the repository, enter its root and open `frda_project.Rproj` in RStudio. The lockfile records the original R version; compatibility with another installation has not been tested in this documentation review.

The following command is an **environment restore entry point**, not a command to run an analysis:

```bash
git clone https://github.com/AnkitMukherji/Isoform-level-analysis-of-Friedreich-Ataxia.git
cd Isoform-level-analysis-of-Friedreich-Ataxia
R -e 'renv::restore()'
```

The project activation file may bootstrap renv, and restoration can require network/package-repository access. Restoring this lockfile supplies only its recorded package set. It cannot recreate absent analysis scripts, reference files or study inputs. These commands were not executed during documentation maintenance.

There is no supported execution order beyond opening/restoring the project environment. Once analysis code is committed, its dependencies, configuration, run order and output contracts need to be documented from that code.

## Data and study requirements

No public accession or data-access procedure is committed. The following information is currently unspecified:

| Requirement | Information still needed |
| --- | --- |
| Study design | Cohort, biological replicates, tissue/cell model, conditions, time points and relevant covariates |
| Assay | Read technology, library preparation, sequencing configuration and QC criteria |
| Inputs | File formats, sample/metadata schema, identifiers and access conditions |
| Reference | Genome build, transcript annotation release, reference checksums and chromosome naming |
| Methods | Transcript quantification/discovery approach, statistical design, parameters and rationale |
| Validation | Controls, orthogonal support, independent validation and reproducibility records |

Only use study inputs through authorized access. Patient-level and restricted research data should remain in approved storage. A public code repository does not authorize disclosure of those inputs.

## Outputs and interpretation

There are no committed outputs or documented output paths. Expected result types, file names and interpretation rules cannot yet be specified from implemented code. No analysis has been reproduced as part of this README update.

Future transcript-level associations will need to account for read coverage, transcript ambiguity, reference dependence, study design and multiple testing. These are considerations for a future analysis, not methods already implemented in this scaffold.

## Reproducibility and project history

This repository was previously named `FRDA_Analysis`. The current history includes a restart that removed the earlier analysis tree from the default branch. This README describes the current files and does not restore or represent older analyses as present.

Historical Git commits include contributions from **ANKUR77019** and **AnkitMukherji**; consult the [commit history](https://github.com/AnkitMukherji/Isoform-level-analysis-of-Friedreich-Ataxia/commits/main/) for attribution. The repository name and ownership do not establish sole authorship of all historical code or study material.

No repository-level license file or analysis-specific publication citation is present in the inspected tree. Do not infer a reuse license from public visibility. Environment-management documentation is available from [renv](https://rstudio.github.io/renv/).

[Research portfolio](https://github.com/AnkitMukherji) · [CV index](https://github.com/AnkitMukherji/CV)
