#----------------------------------------------------------#
#
#
#                         L10
#
#     Diagnostic panels of a linear model for written text
#
#                       O. Mottl
#                         2026
#
#----------------------------------------------------------#

#' Draw three diagnostic panels of a fitted linear model
#'
#' The panels show the residuals against the fitted values, a Q-Q plot of
#' the residuals with a line through the quartiles (as `qqline()` draws it)
#' and Cook's distance with the orientation line 4/n. Czech labels are
#' written with Unicode escapes so that this file stays ASCII.
#'
#' @param mod A fitted `lm` object.
#' @param residual_unit Character scalar. Unit of the residuals, shown in the
#'   axis labels, or `""` for a unitless response.
#' @param add_smoother Logical scalar. Add a loess curve to the residual
#'   panel to make an arch easier to see. Use `FALSE` for models whose fitted
#'   values take only a few distinct values (group means).
#' @param col_points Colour of points and bars.
#' @param col_line Colour of the reference line and the smoother.
#' @param col_text Colour of the zero line.
#' @param base_size Base font size of the panels.
#' @param title Character scalar. Optional overall title above the three
#'   panels, for example a model label; `""` draws no title.
#'
#' @return A `ggplot` object with the three panels side by side.
plot_model_diagnostics <- function(
    mod,
    residual_unit = "",
    add_smoother = TRUE,
    col_points = "#5D2890",
    col_line = "#D55E00",
    col_text = "#2E2E2E",
    base_size = 11,
    title = "") {
  stopifnot(
    "`mod` must be a fitted lm object." = inherits(mod, "lm"),
    "`residual_unit` must be one string." =
      is.character(residual_unit) && length(residual_unit) == 1,
    "`add_smoother` must be TRUE or FALSE." = isTRUE(add_smoother) ||
      isFALSE(add_smoother),
    "`title` must be one string." =
      is.character(title) && length(title) == 1
  )

  vec_residuals <- stats::residuals(mod)
  vec_fitted <- stats::fitted(mod)
  vec_cook <- stats::cooks.distance(mod)
  cook_limit <- 4 / length(vec_residuals)

  # "Residuum" with the unit in brackets, e.g. "Residuum (cm)"
  label_residual <-
    if (residual_unit == "") {
      "Residuum"
    } else {
      paste0("Residuum (", residual_unit, ")")
    }

  theme_panel <-
    ggplot2::theme_bw(base_size = base_size) +
    ggplot2::theme(
      plot.title = ggplot2::element_text(size = base_size)
    )

  plot_residuals <-
    ggplot2::ggplot(
      data = tibble::tibble(
        odhadnuta_hodnota = vec_fitted,
        residuum = vec_residuals
      ),
      mapping = ggplot2::aes(
        x = odhadnuta_hodnota,
        y = residuum
      )
    ) +
    ggplot2::geom_hline(
      yintercept = 0,
      linetype = "dashed",
      color = col_text
    ) +
    ggplot2::geom_point(
      color = col_points,
      size = 1.3,
      alpha = 0.7
    ) +
    ggplot2::labs(
      # "Odhadnuta hodnota", "Graf residui"
      x = "Odhadnut\u00e1 hodnota",
      y = label_residual,
      title = "Graf residu\u00ed"
    ) +
    theme_panel

  if (add_smoother) {
    plot_residuals <-
      plot_residuals +
      ggplot2::geom_smooth(
        method = "loess",
        formula = y ~ x,
        se = FALSE,
        color = col_line,
        linewidth = 0.9
      )
  }

  # Q-Q coordinates and the line through the quartiles, as in qqline()
  list_qq <-
    stats::qqnorm(
      y = vec_residuals,
      plot.it = FALSE
    )
  vec_quartiles_sample <-
    stats::quantile(
      x = vec_residuals,
      probs = c(0.25, 0.75)
    )
  vec_quartiles_theory <- stats::qnorm(p = c(0.25, 0.75))
  qq_slope <-
    diff(vec_quartiles_sample) / diff(vec_quartiles_theory)
  qq_intercept <-
    vec_quartiles_sample[[1]] - qq_slope * vec_quartiles_theory[[1]]

  plot_qq <-
    ggplot2::ggplot(
      data = tibble::tibble(
        teoreticky_kvantil = list_qq$x,
        residuum = list_qq$y
      ),
      mapping = ggplot2::aes(
        x = teoreticky_kvantil,
        y = residuum
      )
    ) +
    ggplot2::geom_abline(
      intercept = qq_intercept,
      slope = qq_slope,
      color = col_line,
      linewidth = 0.9
    ) +
    ggplot2::geom_point(
      color = col_points,
      size = 1.3,
      alpha = 0.7
    ) +
    ggplot2::labs(
      # "Teoreticky kvantil", "Q-Q graf residui"
      x = "Teoretick\u00fd kvantil",
      y = label_residual,
      title = "Q\u2013Q graf residu\u00ed"
    ) +
    theme_panel

  plot_cook <-
    ggplot2::ggplot(
      data = tibble::tibble(
        poradi = seq_along(vec_cook),
        cookova_vzdalenost = vec_cook
      ),
      mapping = ggplot2::aes(
        x = poradi,
        y = cookova_vzdalenost
      )
    ) +
    ggplot2::geom_segment(
      mapping = ggplot2::aes(
        xend = poradi,
        yend = 0
      ),
      color = col_points,
      linewidth = 0.6
    ) +
    ggplot2::geom_hline(
      yintercept = cook_limit,
      linetype = "dashed",
      color = col_line,
      linewidth = 0.8
    ) +
    ggplot2::labs(
      # "Poradi pozorovani", "Cookova vzdalenost"
      x = "Po\u0159ad\u00ed pozorov\u00e1n\u00ed",
      y = "Cookova vzd\u00e1lenost",
      title = "Cookova vzd\u00e1lenost"
    ) +
    theme_panel

  res_plot <-
    cowplot::plot_grid(
      plot_residuals,
      plot_qq,
      plot_cook,
      nrow = 1,
      align = "h"
    )

  # Overall title row above the panels, left-aligned like the panel titles
  if (title != "") {
    plot_title <-
      cowplot::ggdraw() +
      cowplot::draw_label(
        label = title,
        fontface = "bold",
        size = base_size + 1,
        x = 0.01,
        hjust = 0
      )

    res_plot <-
      cowplot::plot_grid(
        plot_title,
        res_plot,
        ncol = 1,
        rel_heights = c(0.1, 1)
      )
  }

  return(res_plot)
}
