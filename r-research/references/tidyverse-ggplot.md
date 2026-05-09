# Tidyverse and ggplot Reference

Use this reference for R data cleaning, transformation, summaries, and publication figures.

## Data Import and Cleaning

- Keep raw files unchanged. Read raw inputs and write cleaned data to a separate path.
- Prefer typed imports and explicit parsing:
  - CSV/TSV: `readr::read_csv()`, `readr::read_tsv()`, or `vroom::vroom()`.
  - Excel: `readxl::read_excel()`.
  - SPSS/Stata/SAS: `haven`.
  - Large tabular data: `data.table::fread()` or `arrow` when already used.
- Normalize names early with a consistent convention, such as `janitor::clean_names()` if available.
- Convert IDs to character unless numeric operations are meaningful.
- Convert grouping variables to factors only when level order matters for modeling or plotting.

## Wrangling Patterns

- Use `dplyr::count()` and `summarise(.by = ...)` or `group_by()`/`summarise()` for descriptive checks.
- Use `tidyr::pivot_longer()` and `pivot_wider()` for analysis-ready shapes.
- Validate joins with row counts and key uniqueness checks before and after joining.
- Make missingness explicit with `is.na()`, `tidyr::replace_na()`, or labeled missing categories only when analytically justified.
- Avoid `attach()`, implicit global state, and manual copy-paste transformations.

## ggplot Guidance

- Encode the research question, not decoration. Put the primary comparison on position or aligned scales before color or shape.
- Use colorblind-safe palettes when groups are color encoded.
- Label axes with units and avoid unexplained abbreviations.
- Use facets when comparisons share scales and the facet count remains readable.
- For uncertainty, use intervals, ribbons, pointranges, or model-based predictions rather than raw bars alone.
- Export figures with explicit dimensions and resolution:

```r
ggplot2::ggsave(
  filename = "figures/main_result.png",
  plot = p,
  width = 6.5,
  height = 4,
  dpi = 300
)
```

## Common Checks

- Confirm group sizes before plotting proportions or summaries.
- Confirm factor order matches the intended narrative.
- Confirm transformed variables are documented and named clearly.
- Confirm exported figures are not clipped and remain legible at manuscript size.
