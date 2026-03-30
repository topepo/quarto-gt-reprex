
# ------------------------------------------------------------------------------
# Misc options for chunks and printing

set_options <- function() {
  options(digits = 4, width = 84)
  options(dplyr.print_min = 6, dplyr.print_max = 6)
  options(cli.width = 85)
  options(crayon.enabled = FALSE)
  options(pillar.advice = FALSE, pillar.min_title_chars = Inf)
  invisible(NULL)
}

# ------------------------------------------------------------------------------
# Differentially set the graphics device depending on the target format

is_html <- knitr::is_html_output()

if (is_html) {
  knitr::opts_chunk$set(
    comment = "#>",
    collapse = TRUE,
    fig.align = 'center',
    fig.width = 10,
    fig.height = 6,
    out.width = "95%",
    dev = 'svg',
    dev.args = list(bg = "transparent"),
    tidy = FALSE,
    echo = FALSE
  )
} else {
  knitr::opts_chunk$set(
    comment = "#>",
    collapse = TRUE,
    fig.align = 'center',
    fig.width = 10,
    fig.height = 6,
    out.width = "95%",
    dev = "pdf",
    tidy = FALSE,
    echo = FALSE
  )
}
