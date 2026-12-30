# Verify the same project startup and source behavior used by VS Code Run Source.
# Run this test from the project root using Rscript --vanilla.
root <- normalizePath(getwd(), winslash = "/", mustWork = TRUE)
stopifnot(file.exists(file.path(root, ".Rprofile")))
old <- Sys.getenv(c("R_LIBS_USER", "R_PROFILE_USER", "R_ECON_AUTO_SETUP"),
                  unset = NA_character_)
Sys.unsetenv(c("R_LIBS_USER", "R_PROFILE_USER"))
Sys.setenv(R_ECON_AUTO_SETUP = "0")
on.exit({
  for (name in names(old)) {
    if (is.na(old[[name]])) Sys.unsetenv(name)
    else do.call(Sys.setenv, setNames(list(old[[name]]), name))
  }
}, add = TRUE)
expr <- paste(
  'options(warn=2);',
  'stopifnot(normalizePath(.libPaths()[1],winslash="/")==normalizePath(".R-library",winslash="/"));',
  'stopifnot(requireNamespace("dplyr",quietly=TRUE),requireNamespace("tidyr",quietly=TRUE));',
  'source("08-0.8-transform-and-join/lesson.R",encoding="UTF-8");',
  'source("49-7.1-economic-indicators-and-units/lesson.R",encoding="UTF-8");',
  'cat("PROJECT PROFILE PASS\\n")'
)
output <- system2(file.path(R.home("bin"), "Rscript"),
                  c("--no-save", "--no-restore", "-e", shQuote(expr)),
                  stdout = TRUE, stderr = TRUE)
if (!is.null(attr(output, "status")) ||
    !any(grepl("^PROJECT PROFILE PASS", output))) {
  cat(output, sep = "\n")
  stop("Direct project Run Source startup failed")
}
cat("PASS project profile, installed packages, project-relative dataset\n")
