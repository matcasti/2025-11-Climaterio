# Data repository

This is the repository for the study titled: *Chronological age differentially modulates cognitive performance according to climacteric stage: evidence from a Bayesian multivariate analysis in Chilean women*.

Authored by:

-   Jonathan Lühr-Henríquez
-   Matías Castillo-Aguilar
-   Rosa Jurado-Barba
-   Cinthya Velásquez Muñoz
-   Cristian Núñez-Espinosa

## Repository structure

The corresponding github repository is arranged in the following manner:

+------------+------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| Directory  | Content                                                                                                                                                                                                                |
+============+========================================================================================================================================================================================================================+
| `data/`    | Contains the processed and anonymized data used for the study, both descriptive statistics and Bayesian models. Data is available in `RData` (convenient for R users) and `csv` (general purpose data type) formats    |
+------------+------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| `R/`       | Contains the R code use for the analysis. The scripts are numbered to reflect the sequential analysis and modeling pipeline along with comments to ensure proper code readability and reproducibility.                 |
|            |                                                                                                                                                                                                                        |
|            | Additionally, there is a `_functions.R` script which implements custom functions to generate summary statistics from the posterior distributions of the models fitted in `3-models.R` and used in `4-report_models.R`. |
+------------+------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| `figures/` | Contains the generated figure for the manuscript. This is generated in the `R/4-report_models.R` script.                                                                                                               |
+------------+------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| `models/`  | Contains the model objects ran in the `R/3-models.R` script.                                                                                                                                                           |
+------------+------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+

: Repository structure.

The `data-raw/` directory is not included in this repository due to sensitive information regarding participants data, only the processed and anonymized available in `data/` directory.

## Packages used

The R packages used for the data analysis pipeline were the following:

+--------------+-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| R Package    | Use                                                                                                                                                                                                                                                                                       |
+==============+===========================================================================================================================================================================================================================================================================================+
| `tidybayes`  | Used for computing highest density intervals from the posterior distributions, using the `tidybayes::hdi()` function.                                                                                                                                                                     |
+--------------+-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| `posterior`  | Used for computing diagnostic statistics of the posterior distributions, using the `posterior::ess_basic()` and `posterior::rhat()` functions.                                                                                                                                            |
+--------------+-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| `rstan`      | Used for computing `stan` model diagnostics, using the `rstan::check_hmc_diagnostics()` function.                                                                                                                                                                                         |
+--------------+-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| `brms`       | Used as the main package for specifying and fitting the Bayesian regression models. Main functions used were `brms::brm()` for model fitting, `brms::set_prior()` to set prior distributions to model parameters, and `brms::conditional_effects()` to display conditional effects plots. |
+--------------+-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| `datawizard` | Used for data standardization for model fitting, using the `datawizard::standardise()` function.                                                                                                                                                                                          |
+--------------+-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| `ggplot2`    | Used for customizing conditional effect plots. Main functions used were `ggplot2::labs()` for specifying axis labels and `ggplot::scale_color_brewer()` for the color pallete.                                                                                                            |
+--------------+-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| `cowplot`    | Used for generating the grid of plots for the main figure, using the `cowplot::plot_grid()` function.                                                                                                                                                                                     |
+--------------+-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+

: R packages used for the research pipeline.

For further inquiries in regards to the data or code, open an issue in the repository.
