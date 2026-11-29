# Brand colors for R graphics and gt tables, read from _brand.yml so they stay in sync.
brand_colors <- yaml::read_yaml(here::here("_brand.yml"))$color$palette

# Sequential ramp (dark -> light), a drop-in replacement for viridis::mako(n)
brand_ramp <- function(n) {
  grDevices::colorRampPalette(c(
    brand_colors[["theme-blue"]],
    brand_colors[["theme-red"]],
    brand_colors[["theme-white"]]
  ))(n)
}

# Light tint of the brand red, for row highlights that need dark text on top
brand_highlight <- grDevices::colorRampPalette(c(brand_colors[["theme-red"]], "#FFFFFF"))(5)[4]
