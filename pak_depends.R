# Install the R packages needed to render this Quarto site.
# Run once (or after adding packages) with: source("pak_depends.R")

if (!requireNamespace("pak", quietly = TRUE)) {
  install.packages("pak")
}

pak::pak(c(
  # rendering
  "rmarkdown",    # knitr engine for .qmd files
  "knitr",
  "ragg",         # ragg_png device (lab_project_overview.qmd)
  "systemfonts",  # require_font("Roboto") (lab_project_overview.qmd)
  "svglite",      # SVG export (lab_project_overview.qmd)

  # data wrangling
  "tidyverse",
  "stringr",
  "glue",
  "janitor",
  "here",         # scripts/brand_palette.R
  "yaml",         # reads _brand.yml in scripts/brand_palette.R

  # tables and graphics
  "gt",
  "gtExtras",
  "htmltools",
  "ggtext",
  "viridis",
  "colorspace"
))
