# Brand colors, ramps, and dark-mode gt theme for motion lab, read from _brand.yml.
brand_colors <- yaml::read_yaml(here::here("_brand.yml"))$color$palette

# Lab-interpolated sequential ramp (Penn blue -> crimson) with no white washout,
# tuned so light text stays legible across every stop on dark-mode tables.
brand_ramp <- function(n) {
  grDevices::colorRampPalette(
    c(
      brand_colors[["theme-blue"]],
      "#1E356B",
      "#5A2458",
      brand_colors[["theme-red"]],
      "#C23B48"
    ),
    space = "Lab"
  )(n)
}

# Dark-mode row highlight fills
brand_highlight <- "#2D1820"
brand_highlight_border <- "#C23B48"
brand_highlight_muted <- brand_colors[["ui-surface-2"]]

# Dark-mode gt theme matching the motionlab-map atlas aesthetic
gt_theme_motion <- function(data, ...) {
  data |>
    gt::sub_missing(missing_text = "\u2014") |>
    gt::opt_table_font(
      font = list("Public Sans", "system-ui", "-apple-system", "sans-serif")
    ) |>
    gt::tab_options(
      table.width = gt::pct(100),
      table.background.color = brand_colors[["ui-surface"]],
      table.font.color = brand_colors[["ui-ink"]],
      table.font.size = gt::px(14),
      table.border.top.style = "solid",
      table.border.top.width = gt::px(1),
      table.border.top.color = brand_colors[["ui-line"]],
      table.border.bottom.style = "solid",
      table.border.bottom.width = gt::px(1),
      table.border.bottom.color = brand_colors[["ui-line"]],
      table.border.left.style = "solid",
      table.border.left.width = gt::px(1),
      table.border.left.color = brand_colors[["ui-line"]],
      table.border.right.style = "solid",
      table.border.right.width = gt::px(1),
      table.border.right.color = brand_colors[["ui-line"]],
      heading.background.color = brand_colors[["ui-sunk"]],
      heading.title.font.size = gt::px(16),
      heading.subtitle.font.size = gt::px(13),
      heading.border.bottom.color = brand_colors[["ui-line"]],
      column_labels.background.color = brand_colors[["ui-sunk"]],
      column_labels.font.size = gt::px(11.5),
      column_labels.font.weight = "600",
      column_labels.text_transform = "uppercase",
      column_labels.border.top.style = "none",
      column_labels.border.bottom.style = "solid",
      column_labels.border.bottom.width = gt::px(1),
      column_labels.border.bottom.color = brand_colors[["ui-line-strong"]],
      column_labels.padding = gt::px(10),
      table_body.hlines.style = "solid",
      table_body.hlines.width = gt::px(1),
      table_body.hlines.color = brand_colors[["ui-line"]],
      table_body.border.top.color = brand_colors[["ui-line-strong"]],
      table_body.border.bottom.color = brand_colors[["ui-line"]],
      data_row.padding = gt::px(9),
      row_group.background.color = brand_colors[["ui-surface-2"]],
      row_group.border.top.color = brand_colors[["ui-line"]],
      row_group.border.bottom.color = brand_colors[["ui-line"]],
      source_notes.background.color = brand_colors[["ui-sunk"]],
      source_notes.font.size = gt::px(12),
      footnotes.background.color = brand_colors[["ui-sunk"]],
      ...
    ) |>
    gt::tab_style(
      style = gt::cell_text(
        font = c("JetBrains Mono", "ui-monospace", "SFMono-Regular", "monospace"),
        color = brand_colors[["ui-ink-dim"]]
      ),
      locations = gt::cells_column_labels()
    )
}

# Fetch a published Google Sheet CSV with automatic fallback to the local cache
read_sheet_cached <- function(url, cache_path) {
  tryCatch(
    {
      df <- readr::read_csv(url, show_col_types = FALSE)
      readr::write_csv(df, cache_path)
      df
    },
    error = function(e) {
      if (file.exists(cache_path)) {
        readr::read_csv(cache_path, show_col_types = FALSE)
      } else {
        stop(e)
      }
    }
  )
}
