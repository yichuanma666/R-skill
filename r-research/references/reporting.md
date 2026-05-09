# Reporting Reference

Use this reference for research tables, figures, captions, and manuscript-ready language.

## Tables

- Match table format to audience: concise summary tables for manuscripts, richer diagnostic tables for internal review.
- Include sample size and missingness where it affects interpretation.
- For baseline or descriptive tables, report units and summary statistics appropriate to distribution.
- For model tables, include estimate scale, confidence intervals, p-values when required, and model covariates.
- Prefer reproducible table generators such as `gt`, `gtsummary`, `modelsummary`, `flextable`, or `knitr::kable()` when available.

## Figures

- Put the main result in the visual center: model estimates with intervals, distributions, trajectories, or paired changes depending on the design.
- Use captions that state what is plotted, the sample, the model or summary method, and the uncertainty definition.
- Export with explicit size and resolution. For journals, use vector formats (`.pdf`, `.svg`) when line art must scale cleanly.

## Statistical Language

- Describe results as estimates with uncertainty. Avoid saying an effect "exists" only because a p-value is below a threshold.
- Distinguish exploratory analyses from preregistered or confirmatory analyses.
- Mention adjustment sets, reference categories, transformations, and exclusions.
- For observational data, avoid causal language unless design and assumptions support it.

## Deliverables

Common output paths:

- `figures/` for image files.
- `tables/` for `.csv`, `.docx`, `.html`, `.tex`, or spreadsheet-ready tables.
- `reports/` for `.qmd`, `.Rmd`, `.html`, `.pdf`, or `.docx` reports.
- `outputs/` for model objects, logs, and intermediate artifacts.
