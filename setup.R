# Explicitly install packages into a local project library; never run from a lesson.
args <- commandArgs(trailingOnly=TRUE)
script <- grep("^--file=",commandArgs(),value=TRUE)
root <- dirname(normalizePath(sub("^--file=","",script[1])))
groups <- list(core=character(), data=c("readr","dplyr","tidyr","ggplot2"),
 math=c("Matrix","numDeriv"), statistics=c("car","nlme","lmtest","broom","mvtnorm"),
 bayesian=c("MCMCpack","coda","bayesplot","loo","mvtnorm"),
 econometrics=c("sandwich","plm","fixest","lmtest","broom"),
 forecasting=c("WDI","urca","forecast","vars"), build="jsonlite")
idx <- match("--group",args)
group <- if(!is.na(idx) && idx < length(args)) args[idx+1L] else "core"
if(!group %in% c(names(groups),"all")) stop("Unknown group; choose core/data/math/statistics/bayesian/econometrics/forecasting/build/all")
lib <- file.path(root,".R-library")
if(dir.exists(lib)) .libPaths(c(lib,.libPaths()))
packages <- if(group=="all") unique(unlist(groups)) else unique(groups[[group]])
missing <- packages[!vapply(packages,requireNamespace,logical(1),quietly=TRUE)]
if(length(missing) && !"--check" %in% args) {
 dir.create(lib,showWarnings=FALSE)
 .libPaths(c(lib,.libPaths()))
 install.packages(missing,lib=lib,repos="https://cloud.r-project.org",dependencies=NA)
}
ok <- vapply(packages,requireNamespace,logical(1),quietly=TRUE)
print(ok)
if(any(!ok)) { cat("Missing:",paste(packages[!ok],collapse=", "),"\n"); quit(status=1) }
cat("PASS package group:",group,"\n")
