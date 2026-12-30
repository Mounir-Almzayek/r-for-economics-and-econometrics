# Discover numeric lesson folders at the repository root only.
discover_lessons <- function(root) {
 folders <- sort(list.dirs(root,recursive=FALSE,full.names=TRUE))
 folders <- folders[grepl("^[0-9]{2}-",basename(folders))]
 paths <- file.path(folders,"lesson.R")
 paths <- paths[file.exists(paths)]
 ids <- substr(basename(dirname(paths)),1,2)
 if(anyDuplicated(ids)) stop("Duplicate lesson number")
 stats::setNames(paths,ids)
}
select_lesson <- function(paths,id) {
 if(length(id)!=1L || !grepl("^[0-9]{1,2}$",id)) stop("Usage: Rscript --vanilla run_lesson.R 01")
 key <- sprintf("%02d",as.integer(id))
 if(!key %in% names(paths)) stop("Unknown lesson: ",key)
 unname(paths[[key]])
}
execute_lesson <- function(path,out_root,capture_script) {
 capture_script <- normalizePath(capture_script,mustWork=TRUE)
 path <- normalizePath(path,mustWork=TRUE)
 number <- substr(basename(dirname(path)),1,2)
 dest <- file.path(out_root,number)
 dir.create(dest,recursive=TRUE,showWarnings=FALSE)
 dest <- normalizePath(dest,mustWork=TRUE)
 # Clear only prior runner-generated files for this lesson, not other user files.
 stale <- list.files(dest,pattern="^(scene-[0-9]+[.](txt|svg|png)|stdout[.]txt|stderr[.]txt|warnings[.]txt|error[.]txt|session[.]txt|source[.]md5)$",full.names=TRUE)
 if(length(stale)) unlink(stale)
 stdout <- file.path(dest,"stdout.txt")
 stderr <- file.path(dest,"stderr.txt")
 started <- proc.time()[3]
 # A new interpreter isolates packages, variables and failures.
 root <- dirname(dirname(path))
 old_wd <- getwd()
 on.exit(setwd(old_wd))
 setwd(root)
 lib <- file.path(root,".R-library")
 old_lib <- Sys.getenv("R_LIBS_USER",unset="")
 on.exit(Sys.setenv(R_LIBS_USER=old_lib),add=TRUE)
 if(dir.exists(lib)) Sys.setenv(R_LIBS_USER=lib)
 result <- system2(file.path(R.home("bin"),"Rscript"),c("--vanilla",shQuote(capture_script),shQuote(path),shQuote(dest)),
                   stdout=stdout,stderr=stderr)
 status <- if(result != 0L) "FAIL" else if(file.exists(file.path(dest,"warnings.txt")) && file.info(file.path(dest,"warnings.txt"))$size > 0) "WARN" else "PASS"
 data.frame(number=number,lesson=basename(dirname(path)),status=status,seconds=round(proc.time()[3]-started,3),exit_code=result)
}
