# Prepare workspace -------------------------------------------------------

## Import libraries
library(data.table)
library(brms)
library(ggplot2)

## Load functions
source("R/_functions.R")

## Import data
load("data/climaterio.RData")

## Load models
fit_adj <- readRDS("models/fit_adj.rds") |> as_draws_df() |> as.data.table()

# -------------------------------------------------------------------------

fit_sdmt <- fit_adj[,  c("b_sdmtscore_etapa_climaterio.L", "b_sdmtscore_etapa_climaterio.Q",
                        "b_sdmtscore_edad_diagnositco_menop", "b_sdmtscore_edad", "b_sdmtscore_nivel_educativo.L",
                        "b_sdmtscore_nivel_educativo.Q", ".draw", ".iteration", ".chain")]
fit_acer <- fit_adj[,  c("b_acertotal_etapa_climaterio.L", "b_acertotal_etapa_climaterio.Q",
                        "b_acertotal_edad_diagnositco_menop", "b_acertotal_edad", "b_acertotal_nivel_educativo.L",
                        "b_acertotal_nivel_educativo.Q", ".draw", ".iteration", ".chain")]

names(fit_acer) <-
  names(fit_sdmt) <-
  c("[Climateric stage].L", "[Climateric stage].Q",
    "[Age at diagnostic]", "[Age]", "[Educational level].L",
    "[Educational level].Q", ".draw", ".iteration", ".chain")

# -------------------------------------------------------------------------

sdmt_long <- melt.data.table(fit_sdmt, id.vars = c(".draw", ".iteration", ".chain"))

# fig_sdmt_a <- ggplot(sdmt_long, aes(x = value)) +
#   facet_wrap(~variable, scales = "free", ncol = 1) +
#   scale_color_viridis_d(option = "A") +
#   tidybayes::stat_dist_halfeye(normalize = "panels", fill = "darkorange") +
#   labs(x = "Standardized effects", y = NULL) +
#   theme_classic() +
#   theme(strip.text = element_blank(), strip.background = element_blank())

fig_sdmt_b <- ggplot(sdmt_long, aes(x = .iteration, y = value, color = as.ordered(.chain))) +
  facet_wrap(~variable, scales = "free_y", ncol = 1, strip.position = "right") +
  geom_line(linewidth = 0.25) +
  scale_x_continuous(expand = c(0,0)) +
  scale_color_viridis_d(option = "A") +
  labs(color = "Chain", y = "Standardized effects", x = "Iteration") +
  theme_classic()

# fig_sdmt <- ggpubr::ggarrange(fig_sdmt_a, fig_sdmt_b, ncol = 2, widths = c(0.3,0.7))


# -------------------------------------------------------------------------

acer_long <- melt.data.table(fit_acer, id.vars = c(".draw", ".iteration", ".chain"))

# fig_acer_a <- ggplot(acer_long, aes(x = value)) +
#   facet_wrap(~variable, scales = "free", ncol = 1) +
#   scale_color_viridis_d(option = "A") +
#   tidybayes::stat_dist_halfeye(normalize = "panels", fill = "darkorange") +
#   labs(x = "Standardized effects", y = NULL) +
#   theme_classic() +
#   theme(strip.text = element_blank(), strip.background = element_blank())

fig_acer_b <- ggplot(acer_long, aes(x = .iteration, y = value, color = as.ordered(.chain))) +
  facet_wrap(~variable, scales = "free_y", ncol = 1, strip.position = "right") +
  geom_line(linewidth = 0.25) +
  scale_x_continuous(expand = c(0,0)) +
  scale_color_viridis_d(option = "A") +
  labs(color = "Chain", y = "Standardized effects", x = "Iteration") +
  theme_classic()
#
# fig_acer <- ggpubr::ggarrange(fig_acer_a, fig_acer_b, ncol = 2, widths = c(0.3,0.7))

# -------------------------------------------------------------------------

fig_diagnostics <- ggpubr::ggarrange(fig_sdmt_b, fig_acer_b,
                  ncol = 2, nrow = 1, labels = c("A", "B"),
                  align = "hv",
                  common.legend = TRUE)

ggsave(filename = "figures/figure_sup_2.png",
       plot = fig_diagnostics, device = "png",
       width = 570, height = 720, units = "px", dpi = 400, scale = 6)
