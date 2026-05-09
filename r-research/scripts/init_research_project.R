#!/usr/bin/env Rscript

args <- commandArgs(trailingOnly = TRUE)

usage <- function() {
  cat("Usage: Rscript init_research_project.R --path <dir> [--quarto] [--renv]\n")
}

get_arg <- function(flag, default = NULL) {
  idx <- match(flag, args)
  if (is.na(idx) || idx == length(args)) {
    return(default)
  }
  args[[idx + 1]]
}

has_flag <- function(flag) flag %in% args

project_path <- get_arg("--path", ".")
make_quarto <- has_flag("--quarto")
make_renv <- has_flag("--renv")

if (has_flag("--help") || has_flag("-h")) {
  usage()
  quit(status = 0)
}

project_path <- normalizePath(project_path, winslash = "/", mustWork = FALSE)

dirs <- c(
  "data/raw",
  "data/processed",
  "scripts",
  "R",
  "reports",
  "figures",
  "tables",
  "outputs"
)

dir.create(project_path, recursive = TRUE, showWarnings = FALSE)
for (dir in dirs) {
  dir.create(file.path(project_path, dir), recursive = TRUE, showWarnings = FALSE)
}

write_if_missing <- function(path, lines) {
  if (!file.exists(path)) {
    writeLines(lines, path, useBytes = TRUE)
  }
}

write_if_missing(
  file.path(project_path, "README.md"),
  c(
    "# R Research Project",
    "",
    "Purpose: describe the research question, data sources, analysis plan, and outputs.",
    "",
    "## Reproduce",
    "",
    "Run scripts in numeric order from a clean R session."
  )
)

write_if_missing(
  file.path(project_path, "scripts", "00_setup.R"),
  c(
    "set.seed(20260509)",
    "",
    "required_packages <- c(",
    "  \"here\",",
    "  \"readr\",",
    "  \"dplyr\",",
    "  \"tidyr\",",
    "  \"ggplot2\"",
    ")",
    "",
    "missing_packages <- required_packages[!vapply(required_packages, requireNamespace, logical(1), quietly = TRUE)]",
    "if (length(missing_packages) > 0) {",
    "  stop(\"Install required packages: \", paste(missing_packages, collapse = \", \"), call. = FALSE)",
    "}",
    "",
    "invisible(lapply(required_packages, library, character.only = TRUE))"
  )
)

write_if_missing(
  file.path(project_path, "scripts", "01_clean_data.R"),
  c(
    "source(\"scripts/00_setup.R\")",
    "",
    "# Read raw data from data/raw/ and write cleaned data to data/processed/.",
    "# Keep raw data immutable."
  )
)

write_if_missing(
  file.path(project_path, "scripts", "02_analysis.R"),
  c(
    "source(\"scripts/00_setup.R\")",
    "",
    "# Fit models or run statistical tests here.",
    "# Save reproducible outputs under outputs/ or tables/."
  )
)

write_if_missing(
  file.path(project_path, "scripts", "03_figures_tables.R"),
  c(
    "source(\"scripts/00_setup.R\")",
    "",
    "# Generate manuscript-ready figures and tables here."
  )
)

if (make_quarto) {
  write_if_missing(
    file.path(project_path, "reports", "analysis.qmd"),
    c(
      "---",
      "title: \"Analysis Report\"",
      "format: html",
      "execute:",
      "  echo: true",
      "  warning: false",
      "  message: false",
      "---",
      "",
      "```{r}",
      "source(\"../scripts/00_setup.R\")",
      "```",
      "",
      "## Research Question",
      "",
      "State the research question and analysis population.",
      "",
      "## Results",
      "",
      "Add reproducible tables and figures."
    )
  )
}

if (make_renv) {
  if (requireNamespace("renv", quietly = TRUE)) {
    old <- setwd(project_path)
    on.exit(setwd(old), add = TRUE)
    renv::init(bare = TRUE)
  } else {
    message("renv is not installed; skipped renv initialization.")
  }
}

cat("Created R research project at: ", project_path, "\n", sep = "")
