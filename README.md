# Gene Expression Analysis: msl2 vs mof Knockdowns

This repository provides a reproducible analysis of the chromosome-level effects of `msl2` and `mof` knockdowns in *Drosophila melanogaster* RNA-seq datasets.

## Project Structure

* `data/`: Raw input TSV files and saved `SummarizedExperiment` object (`se_object.rds`).
* `reports/`: Rendered figures (`chromosome_effects.png`).
* `report.qmd`: Quarto source code containing full analysis pipeline.
* `report.html`: Rendered reproducible report.
* `renv.lock`: Environment lockfile for package versions.

## How to Reproduce Analysis

1. Clone this repository:
   ```bash
   git clone <YOUR_GITHUB_REPO_URL>
   cd gene-expression-analysis