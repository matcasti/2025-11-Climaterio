
# Prepare workspace -------------------------------------------------------

## Load libraries
library(data.table)
library(gtsummary)

## Load data
load("data/climaterio.RData")

# Prepare data ------------------------------------------------------------

tbl_data <- climaterio[, -c("id")]

plot(tbl_data, pch = ".")

tbl_summary(tbl_data,
            by = etapa_climaterio,
            statistic = all_continuous() ~ "{mean} ± {sd}",
            digits = all_continuous() ~ 1,
            type = list(everything() ~ "continuous",
                        nivel_educativo ~ "categorical"
                        ),
            label = list(
              edad ~ "Age (years old)",
              nivel_educativo ~ "Educational level",
              edad_diagnositco_menop ~ "Age at menopause diagnostic (years old)",
              tiempo_postmenop ~ "Time after menopause diagnostic (years)",
              ace_r_total ~ "ACE-R | Total score",
              ace_r_at_orientacion ~ "ACE-R | Orientation score",
              ace_r_memoria ~ "ACE-R | Memory score",
              ace_r_fluencias ~ "ACE-R | Fluencies score",
              ace_r_lenguaje ~ "ACE-R | Language score",
              ace_r_visoespacial ~ "ACE-R | Visoespacial score",
              sdmt_bruto ~ "SDMT | Raw score",
              numero_errores ~ "SDMT | Errors (Nº)",
              sdmt_vel ~ "SDMT | Velocity (%)",
              sdmt_pre ~ "SDMT | Precision (%)",
              sdmt_eff ~ "SDMT | Combined efficiency",
              sdmt_score ~ "SDMT | Total score"
            ),
            missing = "no") |>
  add_overall()

