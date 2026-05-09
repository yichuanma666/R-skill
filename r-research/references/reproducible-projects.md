# Reproducible R Projects

Use this reference when creating or reorganizing R research work.

## Suggested Layout

Use the existing project layout if one is already established. For a new project, prefer:

```text
project/
  data/
    raw/
    processed/
  scripts/
    00_setup.R
    01_clean_data.R
    02_analysis.R
    03_figures_tables.R
  R/
  reports/
  figures/
  tables/
  outputs/
  README.md
```

Keep raw data immutable and document any files that are too sensitive or too large to commit.

## Environment

- Prefer `renv` for dependency capture when the project already uses it or when reproducibility is important.
- Before adding `renv`, check whether it is installed and whether the user expects a locked environment.
- Record `sessionInfo()` or `sessioninfo::session_info()` in rendered reports or analysis logs.
- Avoid hidden dependencies on the current working directory; use `here::here()` when available or robust relative paths from the project root.

## Scripts and Reports

- Keep scripts runnable from a clean R session.
- Place package loading, options, seeds, and path setup near the top.
- Use Quarto (`.qmd`) or R Markdown (`.Rmd`) for narrative reports when the user needs text, code, tables, and figures together.
- Use `targets` or `drake` only when the workflow is multi-step enough to benefit from a pipeline.

## Validation Commands

Use the narrowest command that verifies the touched surface:

```bash
Rscript scripts/02_analysis.R
Rscript -e "source('scripts/00_setup.R')"
quarto render reports/report.qmd
Rscript -e "testthat::test_dir('tests/testthat')"
```

If R, Quarto, or a package is unavailable, state that clearly and still validate static structure where possible.
