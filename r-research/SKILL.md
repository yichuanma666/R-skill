---
name: r-research
description: R language scientific research workflows for reproducible data analysis, statistical modeling, visualization, tables, Quarto/R Markdown reports, package-aware debugging, and research project setup. Use when Codex needs to create, inspect, debug, or revise R scripts, .R/.Rmd/.qmd files, renv projects, tidyverse/ggplot2 analyses, statistical tests, regression models, experimental datasets, survey/clinical/biological/social-science analyses, or manuscript-ready research outputs.
---

# R Research

## Core Workflow

1. Clarify the research question, study design, unit of analysis, variables, hypotheses, and required outputs before choosing methods.
2. Inspect the existing project first: look for `renv.lock`, `DESCRIPTION`, `*.Rproj`, `_quarto.yml`, `targets.R`, `Makefile`, `data/`, `R/`, `scripts/`, `reports/`, `figures/`, and `tables/`.
3. Preserve raw data. Read from raw inputs, write cleaned/intermediate data to a separate location, and avoid edits that overwrite source files.
4. Make analyses reproducible: use deterministic seeds, explicit package calls or imports, stable file paths such as `here::here()`, and scripted outputs.
5. Separate data cleaning, exploratory analysis, confirmatory modeling, and reporting unless the existing project has a different convention.
6. Run the smallest reliable verification command after edits, such as `Rscript path/to/script.R`, `quarto render report.qmd`, or relevant `testthat` tests.

## Reference Routing

- Read `references/statistics.md` before choosing tests, models, diagnostics, multiple-comparison handling, effect sizes, or power/sensitivity checks.
- Read `references/tidyverse-ggplot.md` for data import, cleaning, joins, tidy summaries, publication plots, and graphics export.
- Read `references/reproducible-projects.md` for project layout, `renv`, Quarto/R Markdown, `targets`, path handling, and validation commands.
- Read `references/reporting.md` for manuscript-ready tables, figure captions, statistical reporting language, and export formats.

## Implementation Defaults

- Prefer base R plus established research packages already used by the project. Do not introduce a new framework when local code has a clear pattern.
- Prefer `readr`, `readxl`, `haven`, or `vroom` for input; `dplyr`, `tidyr`, `stringr`, `forcats`, and `purrr` for wrangling; `ggplot2` for graphics; `broom`, `modelsummary`, `gtsummary`, or `gt` for tables when available.
- Use explicit missing-data handling. Report how missing values are filtered, imputed, or modeled.
- Report estimates with uncertainty: confidence intervals, standard errors, credible intervals, or bootstrap intervals as appropriate.
- Treat p-values as supporting evidence, not as the whole result. Include effect sizes and practical interpretation when possible.
- Keep outputs deterministic: set seeds near stochastic operations and record package/session information for reports.
- When package availability is uncertain, check with `Rscript -e "requireNamespace('pkg', quietly = TRUE)"` before relying on it.

## Project Scaffolding

Use `scripts/init_research_project.R` when asked to create a new R research project or organize an empty analysis workspace.

Example:

```bash
Rscript scripts/init_research_project.R --path ./my-study --quarto --renv
```

The script creates a conservative directory layout, starter scripts, a README placeholder, an optional Quarto report, and optional `renv` initialization if `renv` is installed.

## Quality Checks

Before finishing R research work:

- Verify code parses or runs in a clean R session when feasible.
- Confirm generated figures/tables are written to expected paths.
- Confirm statistical claims match the model/test actually run.
- Note unverified assumptions, unavailable packages, or data limitations in the final response.
