# Project-scoped startup: VS Code R: Run Source and ordinary R sessions.
local({
  root <- normalizePath(getwd(), winslash = "/", mustWork = TRUE)
  if (file.exists(file.path(root, "docs", "lesson-manifest.json")) &&
      file.exists(file.path(root, "tools", "package_groups.R"))) {
    lib <- file.path(root, ".R-library")
    if (!dir.exists(lib) && interactive()) dir.create(lib, showWarnings = FALSE)
    if (dir.exists(lib)) .libPaths(c(lib, .libPaths()))
    if (interactive()) {
      source(file.path(root, "tools", "package_groups.R"), local = TRUE)
      packages <- unique(unlist(course_package_groups(), use.names = FALSE))
      missing <- packages[!vapply(packages, function(p)
        length(find.package(p, quiet = TRUE)) > 0L, logical(1))]
      if (length(missing)) {
        if (Sys.getenv("R_ECON_AUTO_SETUP", "1") != "0" && dir.exists(lib)) {
          message("R course: installing missing packages in .R-library: ",
                  paste(missing, collapse = ", "))
          tryCatch(
            install.packages(missing, lib = lib,
                             repos = "https://cloud.r-project.org", dependencies = NA),
            error = function(e) message("R course setup: ", conditionMessage(e))
          )
        }
        missing <- packages[!vapply(packages, function(p)
          length(find.package(p, quiet = TRUE)) > 0L, logical(1))]
      }
      if (length(missing)) {
        message("R course: missing ", paste(missing, collapse = ", "),
                ". Run Rscript setup.R --group all from the project root.")
      } else {
        message("R course: project library ready.")
      }
    }
  }
})
