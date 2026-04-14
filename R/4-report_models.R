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
fit <- readRDS("models/fit_adj.rds")

# -------------------------------------------------------------------------

report_model(fit)

# Una mayor etapa de climaterio se asocia a un menor score total en el SDMT.
#>  3:                        b sdmtscore etapa climaterio.L      $\beta$ = -1.09, CI~95%~[-1.8, -0.36], pd = 99.9%, ps = 99.7%

# Tener una mayor edad cronológico, al igual que un diagnóstico más tardío de menopausia, se asoció a menor score total en el SDMT.
#>  5:                    b sdmtscore edad diagnositco menop        $\beta$ = -0.39, CI~95%~[-0.79, 0.01], pd = 97%, ps = 92.2%
#>  6:                                      b sdmtscore edad      $\beta$ = -0.18, CI~95%~[-0.63, 0.26], pd = 79.3%, ps = 64.4%

# El nivel educativo no se asoció a un mejor puntaje en el SDMT.
#>  7:                         b sdmtscore nivel educativo.L          $\beta$ = 0.07, CI~95%~[-0.06, 0.2], pd = 83.9%, ps = 31%
#>  8:                         b sdmtscore nivel educativo.Q        $\beta$ = 0.08, CI~95%~[-0.05, 0.2], pd = 89.8%, ps = 38.3%

# Sin embargo, en mujeres con un diagnóstico más tardío de menopausia, una
#>  9: b sdmtscore etapa climaterio.L:edad diagnositco menop        $\beta$ = 0.99, CI~95%~[0.25, 1.71], pd = 99.6%, ps = 99.2%
#> 10: b sdmtscore etapa climaterio.Q:edad diagnositco menop     $\beta$ = -0.77, CI~95%~[-1.43, -0.07], pd = 98.6%, ps = 97.3%
#> 11:                   b sdmtscore etapa climaterio.L:edad       $\beta$ = -1.52, CI~95%~[-2.32, -0.72], pd = 100%, ps = 100%
#> 12:                   b sdmtscore etapa climaterio.Q:edad       $\beta$ = 0.71, CI~95%~[-0.06, 1.46], pd = 96.6%, ps = 94.2%
#> 13:               b sdmtscore edad diagnositco menop:edad        $\beta$ = -0.23, CI~95%~[-0.3, -0.15], pd = 100%, ps = 100%
#> 14:      b sdmtscore etapa climaterio.L:nivel educativo.L       $\beta$ = 0.13, CI~95%~[-0.12, 0.39], pd = 84.4%, ps = 59.9%
#> 15:      b sdmtscore etapa climaterio.Q:nivel educativo.L       $\beta$ = 0.07, CI~95%~[-0.16, 0.28], pd = 72.3%, ps = 37.8%
#> 16:      b sdmtscore etapa climaterio.L:nivel educativo.Q       $\beta$ = 0.01, CI~95%~[-0.24, 0.27], pd = 52.3%, ps = 23.8%
#> 17:      b sdmtscore etapa climaterio.Q:nivel educativo.Q       $\beta$ = 0.14, CI~95%~[-0.08, 0.35], pd = 89.6%, ps = 62.9%
#> 18:  b sdmtscore edad diagnositco menop:nivel educativo.L      $\beta$ = -0.01, CI~95%~[-0.16, 0.14], pd = 53.4%, ps = 10.8%
#> 19:  b sdmtscore edad diagnositco menop:nivel educativo.Q       $\beta$ = 0.04, CI~95%~[-0.12, 0.18], pd = 67.9%, ps = 20.3%
#> 20:                        b acertotal etapa climaterio.L       $\beta$ = -1.49, CI~95%~[-1.88, -1.11], pd = 100%, ps = 100%
#> 21:                        b acertotal etapa climaterio.Q       $\beta$ = 0.19, CI~95%~[-0.07, 0.44], pd = 92.7%, ps = 75.2%
#> 22:                    b acertotal edad diagnositco menop       $\beta$ = -0.12, CI~95%~[-0.33, 0.1], pd = 85.5%, ps = 55.9%
#> 23:                                      b acertotal edad       $\beta$ = 0.09, CI~95%~[-0.15, 0.32], pd = 76.7%, ps = 46.9%
#> 24:                         b acertotal nivel educativo.L       $\beta$ = -0.02, CI~95%~[-0.09, 0.05], pd = 73.4%, ps = 1.4%
#> 25:                         b acertotal nivel educativo.Q        $\beta$ = 0.01, CI~95%~[-0.05, 0.08], pd = 66.4%, ps = 0.6%
#> 26: b acertotal etapa climaterio.L:edad diagnositco menop           $\beta$ = 1.31, CI~95%~[0.93, 1.7], pd = 100%, ps = 100%
#> 27: b acertotal etapa climaterio.Q:edad diagnositco menop     $\beta$ = -0.39, CI~95%~[-0.77, -0.04], pd = 98.2%, ps = 94.4%
#> 28:                   b acertotal etapa climaterio.L:edad        $\beta$ = -1.4, CI~95%~[-1.83, -0.97], pd = 100%, ps = 100%
#> 29:                   b acertotal etapa climaterio.Q:edad        $\beta$ = 0.48, CI~95%~[0.06, 0.88], pd = 98.8%, ps = 96.4%
#> 30:               b acertotal edad diagnositco menop:edad      $\beta$ = -0.05, CI~95%~[-0.09, -0.01], pd = 99.3%, ps = 0.7%
#> 31:      b acertotal etapa climaterio.L:nivel educativo.L      $\beta$ = -0.02, CI~95%~[-0.16, 0.11], pd = 63.5%, ps = 13.2%
#> 32:      b acertotal etapa climaterio.Q:nivel educativo.L             $\beta$ = 0, CI~95%~[-0.11, 0.12], pd = 51.7%, ps = 5%
#> 33:      b acertotal etapa climaterio.L:nivel educativo.Q         $\beta$ = 0.09, CI~95%~[-0.05, 0.23], pd = 89%, ps = 42.3%
#> 34:      b acertotal etapa climaterio.Q:nivel educativo.Q             $\beta$ = 0, CI~95%~[-0.12, 0.11], pd = 48.5%, ps = 4%
#> 35:  b acertotal edad diagnositco menop:nivel educativo.L       $\beta$ = -0.05, CI~95%~[-0.12, 0.03], pd = 88.1%, ps = 9.2%
#> 36:  b acertotal edad diagnositco menop:nivel educativo.Q       $\beta$ = -0.04, CI~95%~[-0.12, 0.04], pd = 82.4%, ps = 6.2%
#> 37:                                       sigma sdmtscore          $\beta$ = 0.69, CI~95%~[0.64, 0.74], pd = 100%, ps = 100%
#> 38:                                       sigma acertotal           $\beta$ = 0.37, CI~95%~[0.34, 0.4], pd = 100%, ps = 100%
#> 39:                                   Intercept sdmtscore           $\beta$ = 0, CI~95%~[-0.07, 0.07], pd = 49.6%, ps = 0.4%
#> 40:                                   Intercept acertotal             $\beta$ = 0, CI~95%~[-0.04, 0.04], pd = 49.9%, ps = 0%
#> 41:                          rescor  sdmtscore  acertotal        $\beta$ = 0.02, CI~95%~[-0.09, 0.12], pd = 62.8%, ps = 6.8%

effects <- conditional_effects(fit)

effect_plots <- plot(effects, ask = FALSE, theme = theme_classic(), plot = FALSE)

effect_plots[[1]] <- effect_plots[[1]] +
  labs(x = "Climateric stage", y = "SDMT score") +
  scale_x_discrete(labels = c("Early", "Intermediate", "Advanced"))

effect_plots[[2]] <- effect_plots[[2]] +
  labs(x = "Climateric stage", y = "ACE-R score") +
  scale_x_discrete(labels = c("Early", "Intermediate", "Advanced"))

effect_plots[[3]] <- effect_plots[[3]] +
  labs(x = "Age at diagnostic", y = "SDMT score")

effect_plots[[4]] <- effect_plots[[4]] +
  labs(x = "Age at diagnostic", y = "ACE-R score")

effect_plots[[5]] <- effect_plots[[5]] +
  labs(x = "Age", y = "SDMT score")

effect_plots[[6]] <- effect_plots[[6]] +
  labs(x = "Age", y = "ACE-R score")

effect_plots[[7]] <- effect_plots[[7]] +
  labs(x = "Educational level", y = "SDMT score") +
  scale_x_discrete(labels = c("Primary", "Secondary", "Higher"))

effect_plots[[8]] <- effect_plots[[8]] +
  labs(x = "Educational level", y = "ACE-R score") +
  scale_x_discrete(labels = c("Primary", "Secondary", "Higher"))

effect_plots[[9]] <- effect_plots[[9]] +
  labs(x = "Age at diagnostic", y = "SDMT score",
       fill = "Climateric stage", color = "Climateric stage") +
  scale_color_brewer(aesthetics = c("fill", "colour"), type = "qual",
                     palette = 6, direction = -1,
                     labels = c("Early", "Intermediate", "Advanced"))

effect_plots[[10]] <- effect_plots[[10]] +
  labs(x = "Age at diagnostic", y = "ACE-R score",
       fill = "Climateric stage", color = "Climateric stage") +
  scale_color_brewer(aesthetics = c("fill", "colour"), type = "qual",
                     palette = 6, direction = -1,
                     labels = c("Early", "Intermediate", "Advanced"))

effect_plots[[11]] <- effect_plots[[11]] +
  labs(x = "Age", y = "SDMT score",
       fill = "Climateric stage", color = "Climateric stage") +
  scale_color_brewer(aesthetics = c("fill", "colour"), type = "qual",
                     palette = 6, direction = -1,
                     labels = c("Early", "Intermediate", "Advanced"))

effect_plots[[12]] <- effect_plots[[12]] +
  labs(x = "Age", y = "ACE-R score",
       fill = "Climateric stage", color = "Climateric stage") +
  scale_color_brewer(aesthetics = c("fill", "colour"), type = "qual",
                     palette = 6, direction = -1,
                     labels = c("Early", "Intermediate", "Advanced"))

fig <- cowplot::plot_grid(plotlist = effect_plots[1:12],
                  ncol = 3, nrow = 4, align = "hv", axis = "lb",
                  byrow = F, rel_widths = c(2,2,3))

ggsave(filename = "figures/figure_1.png", plot = fig, device = "png",
       width = 570, height = 360, units = "px", dpi = 400, scale = 7)

