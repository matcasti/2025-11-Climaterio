
# Prepare workspace -------------------------------------------------------

## Import libraries
library(data.table)
library(correlation)

## Import data
load("data/climaterio.RData")


# Correlation -------------------------------------------------------------

correlation(climaterio,
            method = "spearman",
            p_adjust = "none")
