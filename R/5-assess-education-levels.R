# Prepare workspace -------------------------------------------------------

## Import libraries
library(data.table)
library(brms)
library(ggplot2)
library(tidybayes)

## Load functions
source("R/_functions.R")

## Import data
load("data/climaterio.RData")

## Load models
fit_adj <- readRDS("models/fit_adj.rds") |> as.data.table()
fit_sim <- readRDS("models/fit_simple.rds") |> as.data.table()

# -------------------------------------------------------------------------

pars <- c("b_sdmtscore_etapa_climaterio.L",
          "b_sdmtscore_etapa_climaterio.Q", "b_sdmtscore_edad_diagnositco_menop",
          "b_sdmtscore_edad", "b_sdmtscore_etapa_climaterio.L:edad_diagnositco_menop",
          "b_sdmtscore_etapa_climaterio.Q:edad_diagnositco_menop", "b_sdmtscore_etapa_climaterio.L:edad",
          "b_sdmtscore_etapa_climaterio.Q:edad", "b_sdmtscore_edad_diagnositco_menop:edad",
          "b_acertotal_etapa_climaterio.L", "b_acertotal_etapa_climaterio.Q",
          "b_acertotal_edad_diagnositco_menop", "b_acertotal_edad", "b_acertotal_etapa_climaterio.L:edad_diagnositco_menop",
          "b_acertotal_etapa_climaterio.Q:edad_diagnositco_menop", "b_acertotal_etapa_climaterio.L:edad",
          "b_acertotal_etapa_climaterio.Q:edad", "b_acertotal_edad_diagnositco_menop:edad")

# -------------------------------------------------------------------------

fit_adj <- fit_adj[, .SD, .SDcols = pars]
fit_sim <- fit_sim[, .SD, .SDcols = pars]

fit_adj[, model := "adjusted"]
fit_sim[, model := "simple"]

models <- rbind(fit_adj,fit_sim)

comparison <- models[, lapply(.SD, function(x) {
  if(!is.numeric(x)) return(NA)
  x[model == "adjusted"] - x[model == "simple"]
})]

comparison[, model := NULL]

comparison[, lapply(.SD, function(x) {
  paste0(round(mean(x), 2), " ± ", round(sd(x), 2))
})]

comp_long <- melt(comparison, measure.vars = 1:18)


# -------------------------------------------------------------------------

comp_long[,response := fcase(
  grepl("sdmtscore", variable), "SDMT",
  grepl("acertotal", variable), "ACE-R"
)][]

comp_long[, variable := gsub(
  pattern = "b_sdmtscore_|b_acertotal_",
  replacement = "",
  x = variable
)][]

comp_long[, variable := gsub(
  pattern = "etapa_climaterio",
  replacement = "[Climateric stage]",
  x = variable
)][]

comp_long[, variable := gsub(
  pattern = "edad_diagnositco_menop",
  replacement = "[Age at diagnostic]",
  x = variable
)][]

comp_long[, variable := gsub(
  pattern = "edad",
  replacement = "[Age]",
  x = variable
)][]

comp_long[, variable := gsub(
  pattern = "\\:",
  replacement = " x ",
  x = variable
)][]


# -------------------------------------------------------------------------

fig_a <-
  ggplot(comp_long[response == "SDMT"], aes(value)) +
  facet_wrap(~variable, scales = "free") +
  tidybayes::stat_halfeye(normalize = "panels", fill = "darkorange") +
  geom_vline(xintercept = 0, linetype = 2, linewidth = 0.5) +
  labs(y = NULL, x = "Standardized Mean Difference",
       title = "Mean Difference in SDMT Model Estimates",
       subtitle = "From the model using education as a covariate vs. not including it") +
  theme_classic()

fig_b <-
  ggplot(comp_long[response == "ACE-R"], aes(value)) +
  facet_wrap(~variable, scales = "free") +
  tidybayes::stat_halfeye(normalize = "panels", fill = "darkorange") +
  geom_vline(xintercept = 0, linetype = 2, linewidth = 0.5) +
  labs(y = NULL, x = "Standardized Mean Difference",
       title = "Mean Difference in ACE-R Model Estimates",
       subtitle = "From the model using education as a covariate vs. not including it") +
  theme_classic()

fig_sup_1 <- ggpubr::ggarrange(
  fig_a,fig_b,
  ncol = 1, labels = "AUTO",
  align = "hv"
)

ggsave(filename = "figures/figure_sup_1.png", plot = fig_sup_1,device = "png",
       width = 570, height = 720, units = "px", dpi = 400, scale = 6)
