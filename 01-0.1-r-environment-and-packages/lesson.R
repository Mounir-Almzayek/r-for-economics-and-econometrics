# ---- 0.1 R environment and packages ----
# Educational example: synthetic unless the lesson explicitly cites a data source.

# @scene 1
cat("R version:", R.version.string, "\n")
cat("Installed Matrix:", requireNamespace("Matrix", quietly = TRUE), "\n")
print(utils::packageVersion("stats"))
stopifnot(is.numeric(base::sum(c(10, 20))))

# @scene 2
print(args(stats::lm))
print(base::sum(c(10, 20, 30))) 
cat("Use help(lm, package = 'stats') for documentation.\n")
stopifnot(sum(c(10, 20, 30)) == 60)
