# Shared package groups for manual setup and interactive R project startup.
course_package_groups <- function() list(
  core = character(),
  data = c("readr", "dplyr", "tidyr", "ggplot2"),
  math = c("Matrix", "numDeriv"),
  statistics = c("car", "nlme", "lmtest", "broom", "mvtnorm"),
  bayesian = c("MCMCpack", "coda", "bayesplot", "loo", "mvtnorm"),
  econometrics = c("sandwich", "plm", "fixest", "lmtest", "broom"),
  forecasting = c("WDI", "urca", "forecast", "vars"),
  build = "jsonlite"
)
