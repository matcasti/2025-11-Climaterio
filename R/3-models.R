
# Prepare workspace -------------------------------------------------------

## Import libraries
library(data.table)
library(brms)
library(parameters)
library(tidybayes)

## Load functions
source("R/_functions.R")

## Import data
load("data/climaterio.RData")

## Prepare the data for the models
model_data <- model.frame(
  formula =  ~ sdmt_score + ace_r_total +
    etapa_climaterio + edad_diagnositco_menop + edad +
    nivel_educativo + id,
  data = climaterio
) |> as.data.table()

model_data[, nivel_educativo := as.ordered(nivel_educativo)]
model_data[, etapa_climaterio := as.ordered(etapa_climaterio)]

model_data_std <-
  model_data |>
  datawizard::standardise()

# Specify the models ------------------------------------------------------

## Unadjusted models ===

model_formula <-
  bf(formula = mvbind(sdmt_score, ace_r_total) ~
       etapa_climaterio * edad_diagnositco_menop +
       etapa_climaterio:edad + edad_diagnositco_menop:edad + edad) +
  set_rescor(TRUE)

fit_simple <- brm(
  formula = model_formula,
  data = model_data_std,
  family = gaussian(),
  prior = set_prior("normal(0, 3)", class = "b"),
  chains = 4, cores = 4,
  iter = 7500, warmup = 2500,
  seed = 1234,
  control = list(
    adapt_delta = 0.99
  ),
  file = "models/fit_simple.rds"
)

rstan::check_hmc_diagnostics(fit_adj$fit)

## Adjusted models ===

model_formula <-
  bf(formula = mvbind(sdmt_score, ace_r_total) ~
       etapa_climaterio * edad_diagnositco_menop +
       etapa_climaterio:edad + edad_diagnositco_menop:edad + edad +
       etapa_climaterio:nivel_educativo + edad_diagnositco_menop:nivel_educativo + nivel_educativo) +
  set_rescor(TRUE)

fit_adj <- brm(
  formula = model_formula,
  data = model_data_std,
  family = gaussian(),
  prior = set_prior("normal(0, 3)", class = "b"),
  chains = 4, cores = 4,
  iter = 7500, warmup = 2500,
  seed = 1234,
  control = list(
    adapt_delta = 0.99
  ),
  file = "models/fit_adj.rds"
)

rstan::check_hmc_diagnostics(fit_adj$fit)
