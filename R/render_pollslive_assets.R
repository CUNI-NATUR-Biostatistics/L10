#----------------------------------------------------------#
#
#
#                         L10
#
#      Render PollsLive evidence assets (retrieves L09)
#
#
#----------------------------------------------------------#

# Revised 2026-12-02 (approved by O. Mottl): the questions test the L09
# concepts on new, simulated data instead of the values students saw in L09.
# Q1 and Q2 use one simulated data set (height of 40 plants, fertiliser dose
# and light); Q3 shows five shuffled steps of the L09 analysis workflow
# (L09 Learning_materials/skripta.qmd, steps 1, 2, 3, 5 and 6, shortened).
# No middle dot separators in the image text.

here::i_am("R/render_pollslive_assets.R")

output_dir <-
  here::here("pollslive", "assets")

dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)

#----------------------------------------------------------#
# 1. Simulate the plants -----
#----------------------------------------------------------#

# Seed chosen so that the printed values give the planned question: the
#   model with both predictors has the lowest AIC, Delta AIC of Hnojivo is
#   close to a whole number, and a random predictor visibly raises R2 and
#   lowers adjusted R2 at two decimals (all guarded below)
set.seed(seed = 383)

pocet_rostlin <- 40

data_rostliny <-
  data.frame(
    hnojivo_g = stats::runif(n = pocet_rostlin, min = 0, max = 10),
    svetlo = factor(
      x = rep(x = c("stín", "slunce"), length.out = pocet_rostlin),
      levels = c("stín", "slunce")
    )
  )

data_rostliny$vyska_cm <-
  20 +
  1 * data_rostliny$hnojivo_g +
  4 * (data_rostliny$svetlo == "slunce") +
  stats::rnorm(n = pocet_rostlin, sd = 5)

# Random numbers unrelated to height (Q2), drawn after the height
data_rostliny$nahodna_cisla <-
  stats::rnorm(n = pocet_rostlin)

#----------------------------------------------------------#
# 2. Candidate models -----
#----------------------------------------------------------#

# Models are looked up by these ASCII keys, never by row position
vec_klice_modelu <-
  c("prumer", "hnojivo", "svetlo", "obe")

# Displayed names, in the same order as the keys
vec_nazvy_modelu <-
  c(
    "Jediný průměr",
    "Hnojivo",
    "Světlo",
    "Hnojivo + světlo"
  )

names(vec_nazvy_modelu) <-
  vec_klice_modelu

list_kandidati <-
  list(
    prumer = stats::lm(
      formula = vyska_cm ~ 1,
      data = data_rostliny
    ),
    hnojivo = stats::lm(
      formula = vyska_cm ~ hnojivo_g,
      data = data_rostliny
    ),
    svetlo = stats::lm(
      formula = vyska_cm ~ svetlo,
      data = data_rostliny
    ),
    obe = stats::lm(
      formula = vyska_cm ~ hnojivo_g + svetlo,
      data = data_rostliny
    )
  )

stopifnot(identical(names(list_kandidati), vec_klice_modelu))

mod_nahodna <-
  stats::lm(
    formula = vyska_cm ~ hnojivo_g + svetlo + nahodna_cisla,
    data = data_rostliny
  )

vec_aic <-
  vapply(list_kandidati, stats::AIC, numeric(1))

# Digits printed in the evidence: the questions are answered from these
#   rounded values, so the keyed answers must hold for both the rounded and
#   the exact numbers
digits_aic <- 0
digits_r2 <- 2

vec_aic_zaokrouhlene <-
  round(vec_aic, digits_aic)

vec_delta_presne <-
  vec_aic - min(vec_aic)

vec_delta_zaokrouhlene <-
  vec_aic_zaokrouhlene - min(vec_aic_zaokrouhlene)

k_obe <-
  length(stats::coef(list_kandidati[["obe"]]))

vec_r2_pred <-
  c(
    r2 = summary(list_kandidati[["obe"]])$r.squared,
    r2_adj = summary(list_kandidati[["obe"]])$adj.r.squared
  )

vec_r2_po <-
  c(
    r2 = summary(mod_nahodna)$r.squared,
    r2_adj = summary(mod_nahodna)$adj.r.squared
  )

vec_r2_pred_zaokrouhlene <-
  round(vec_r2_pred, digits_r2)

vec_r2_po_zaokrouhlene <-
  round(vec_r2_po, digits_r2)

stopifnot(
  # Every model uses the same 40 plants
  all(vapply(list_kandidati, stats::nobs, integer(1)) == pocet_rostlin),
  stats::nobs(mod_nahodna) == pocet_rostlin,
  # Printed AIC table, as quoted in the alt text
  identical(unname(vec_aic_zaokrouhlene), c(264, 244, 257, 236)),
  # Q1 keyed answer: Delta AIC of Hnojivo from the lowest AIC in the set
  #   (Hnojivo + svetlo) is 244 - 236 = 8 from the printed whole numbers and
  #   7.92 (about 7,9) from the exact values
  identical(names(which.min(vec_aic)), "obe"),
  identical(names(which.min(vec_aic_zaokrouhlene)), "obe"),
  sum(vec_aic_zaokrouhlene == min(vec_aic_zaokrouhlene)) == 1,
  vec_delta_zaokrouhlene[["hnojivo"]] == 8,
  abs(vec_delta_presne[["hnojivo"]] - 7.9) < 0.05,
  # Q1 distractors: 0 belongs to the best model only, a negative Delta AIC
  #   cannot occur, and 13 is the printed difference 257 - 244 between
  #   Svetlo and Hnojivo, not a Delta AIC of any model
  sum(vec_delta_zaokrouhlene == 0) == 1,
  all(vec_delta_presne >= 0),
  vec_aic_zaokrouhlene[["svetlo"]] - vec_aic_zaokrouhlene[["hnojivo"]] == 13,
  !any(vec_delta_zaokrouhlene == 13),
  # The keyed value 8 is unique among the printed Delta AIC values
  sum(vec_delta_zaokrouhlene == 8) == 1,
  # Q2 evidence: the printed table of Hnojivo + svetlo, as in the alt text
  k_obe == 3,
  identical(unname(vec_r2_pred_zaokrouhlene), c(0.55, 0.53)),
  # Q2 keyed answer (option C): with the random numbers, R2 0,56 and
  #   adjusted R2 0,52, from the exact and from the printed values
  identical(unname(vec_r2_po_zaokrouhlene), c(0.56, 0.52)),
  vec_r2_po[["r2"]] > vec_r2_pred[["r2"]],
  vec_r2_po[["r2_adj"]] < vec_r2_pred[["r2_adj"]],
  # The distractor pairs differ from the keyed pair; A lowers R2 (cannot
  #   happen when a coefficient is added), B lowers R2 and raises adjusted
  #   R2, D raises both
  0.53 < vec_r2_pred_zaokrouhlene[["r2"]],
  0.54 < vec_r2_pred_zaokrouhlene[["r2"]],
  0.54 > vec_r2_pred_zaokrouhlene[["r2_adj"]],
  0.56 > vec_r2_pred_zaokrouhlene[["r2_adj"]]
)

#----------------------------------------------------------#
# 3. Shared styling -----
#----------------------------------------------------------#

cols <-
  c(
    parchment = "#F4F1EC",
    indigo = "#5D2890",
    graphite = "#2E2E2E",
    grey = "#8A8A8A",
    orange = "#F3A712",
    white = "#FFFFFF"
  )

theme_quiz <-
  ggplot2::theme_minimal(base_size = 20) +
  ggplot2::theme(
    plot.background = ggplot2::element_rect(
      fill = cols[["parchment"]],
      colour = NA
    ),
    panel.grid.minor = ggplot2::element_blank(),
    plot.title = ggplot2::element_text(
      colour = cols[["indigo"]],
      face = "bold",
      size = 26
    ),
    plot.subtitle = ggplot2::element_text(colour = cols[["graphite"]]),
    text = ggplot2::element_text(colour = cols[["graphite"]])
  )

theme_table <-
  theme_quiz +
  ggplot2::theme(
    axis.text = ggplot2::element_blank(),
    axis.title = ggplot2::element_blank(),
    panel.grid = ggplot2::element_blank()
  )

save_quiz_plot <- function(plot, filename, height = 5.625) {
  ggplot2::ggsave(
    filename = here::here(output_dir, filename),
    plot = plot,
    width = 10,
    height = height,
    dpi = 160,
    bg = cols[["parchment"]]
  )
}

# Czech decimal comma; a zero is printed without a sign
format_cz <- function(x, digits) {
  res_value <-
    formatC(x = x, format = "f", digits = digits, decimal.mark = ",")
  res_value <-
    sub(pattern = "^-(0(,0+)?)$", replacement = "\\1", x = res_value)
  return(res_value)
}

# Draw a small metric table: one row per model, one column per metric
plot_metric_table <- function(
    vec_rows, data_cells, vec_headers, vec_x, title, subtitle,
    size_subtitle = 20) {
  n_radku <- length(vec_rows)

  res_plot <-
    ggplot2::ggplot() +
    ggplot2::annotate(
      geom = "text",
      x = c(0.02, vec_x),
      y = n_radku + 0.9,
      label = c("Model", vec_headers),
      hjust = c(0, rep(1, length(vec_headers))),
      size = 7,
      colour = cols[["grey"]]
    ) +
    ggplot2::annotate(
      geom = "text",
      x = 0.02,
      y = n_radku:1,
      label = unname(vec_rows),
      hjust = 0,
      size = 8.5,
      colour = cols[["graphite"]],
      fontface = "bold"
    ) +
    ggplot2::geom_text(
      data = data_cells,
      mapping = ggplot2::aes(
        x = vec_x[sloupec],
        y = n_radku + 1 - radek,
        label = hodnota
      ),
      hjust = 1,
      size = 8.5,
      colour = cols[["indigo"]]
    ) +
    ggplot2::scale_x_continuous(limits = c(-0.02, 1.02)) +
    ggplot2::scale_y_continuous(limits = c(0.4, n_radku + 1.4)) +
    ggplot2::labs(title = title, subtitle = subtitle) +
    theme_table +
    ggplot2::theme(
      plot.subtitle = ggplot2::element_text(size = size_subtitle)
    )

  return(res_plot)
}

text_podtitul_data <-
  paste0(
    "odezva vyska_cm, stejných ", pocet_rostlin,
    " rostlin v každém modelu (simulovaná data)"
  )

#----------------------------------------------------------#
# 4. Q1: AIC without Delta AIC (students compute it) -----
#----------------------------------------------------------#

n_modelu <- length(list_kandidati)

data_q1 <-
  data.frame(
    radek = seq_len(n_modelu),
    sloupec = 1L,
    hodnota = format_cz(vec_aic_zaokrouhlene, digits_aic)
  )

graf_q1 <-
  plot_metric_table(
    vec_rows = vec_nazvy_modelu,
    data_cells = data_q1,
    vec_headers = "AIC",
    vec_x = 0.97,
    title = "AIC čtyř kandidátních modelů",
    # The longer subtitle is broken after the semicolon to fit the width
    subtitle = paste0(
      text_podtitul_data, ";\n",
      "AIC zaokrouhleno na celá čísla"
    ),
    size_subtitle = 18
  )

save_quiz_plot(graf_q1, "l09-aic.png")

#----------------------------------------------------------#
# 5. Q2: k, R2 and adjusted R2 of the model with both predictors -----
#----------------------------------------------------------#

data_q2 <-
  data.frame(
    radek = 1L,
    sloupec = 1:3,
    hodnota = c(
      as.character(k_obe),
      format_cz(vec_r2_pred[["r2"]], digits_r2),
      format_cz(vec_r2_pred[["r2_adj"]], digits_r2)
    )
  )

graf_q2 <-
  plot_metric_table(
    vec_rows = vec_nazvy_modelu[["obe"]],
    data_cells = data_q2,
    vec_headers = c("k", "R²", "adjustované R²"),
    vec_x = c(0.55, 0.72, 0.97),
    title = "Model Hnojivo + světlo před přidáním náhodných čísel",
    subtitle = paste0(
      "odezva vyska_cm, ", pocet_rostlin, " rostlin (simulovaná data);\n",
      "k = počet koeficientů"
    ),
    size_subtitle = 18
  )

save_quiz_plot(graf_q2, "l09-r2-adjustovane.png", height = 3.2)

#----------------------------------------------------------#
# 6. Q3: five shuffled steps of the L09 workflow -----
#----------------------------------------------------------#

# Card numbers are the shuffled order shown to students; the keyed order is
#   4, 2, 5, 1, 3 (question, data, candidates, comparison, checks)
data_kroky <-
  data.frame(
    cislo = 1:5,
    text = c(
      "Porovnejte modely pomocí AIC",
      "Prohlédněte a zobrazte data",
      "Zkontrolujte předpoklady vybraného modelu",
      "Položte biologickou otázku",
      "Sestavte biologicky zdůvodněné kandidáty"
    )
  )

vec_spravne_poradi <- c(4L, 2L, 5L, 1L, 3L)

stopifnot(
  identical(sort(vec_spravne_poradi), data_kroky$cislo),
  # The shuffled card order is not the keyed order
  !identical(vec_spravne_poradi, data_kroky$cislo)
)

graf_q3 <-
  ggplot2::ggplot(
    data = data_kroky,
    mapping = ggplot2::aes(y = 6 - cislo)
  ) +
  ggplot2::geom_tile(
    mapping = ggplot2::aes(x = 0.5),
    width = 0.98,
    height = 0.82,
    fill = cols[["white"]],
    colour = cols[["grey"]],
    linewidth = 0.6
  ) +
  ggplot2::geom_point(
    mapping = ggplot2::aes(x = 0.065),
    size = 17,
    colour = cols[["indigo"]]
  ) +
  ggplot2::geom_text(
    mapping = ggplot2::aes(x = 0.065, label = cislo),
    size = 10,
    fontface = "bold",
    colour = cols[["white"]]
  ) +
  ggplot2::geom_text(
    mapping = ggplot2::aes(x = 0.13, label = text),
    hjust = 0,
    size = 9.5,
    colour = cols[["graphite"]]
  ) +
  ggplot2::scale_x_continuous(limits = c(0, 1)) +
  ggplot2::scale_y_continuous(limits = c(0.5, 5.5)) +
  ggplot2::labs(title = "Kroky analýzy v zamíchaném pořadí") +
  theme_table

save_quiz_plot(graf_q3, "l09-postup.png", height = 5.4)

message("Rendered three L10 PollsLive evidence assets (retrieving L09).")
