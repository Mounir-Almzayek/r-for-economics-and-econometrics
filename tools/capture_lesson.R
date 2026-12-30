# Execute the actual lesson's scene blocks in one fresh R process, recording outputs and graphs.
args <- commandArgs(trailingOnly=TRUE)
if(length(args)!=2L) stop("Usage: capture_lesson.R lesson.R output_dir")
script <- args[1]; dest <- args[2]
lines <- readLines(script,encoding="UTF-8",warn=FALSE)
marks <- grep("^# @scene [0-9]+$",lines)
if(!length(marks)) stop("No scene markers")
env <- new.env(parent=globalenv())
warnings <- character()
run_code <- function(code) {
 if(!length(code)) return(invisible(NULL))
 expressions <- parse(text=code,keep.source=TRUE)
 for(e in expressions) {
  result <- withVisible(eval(e,envir=env))
  if(result$visible) print(result$value)
 }
}
record <- function(code,number) {
 pngpath <- file.path(dest,sprintf("scene-%02d.png",number))
 svgpath <- file.path(dest,sprintf("scene-%02d.svg",number))
 # SVG records real R plots without needing a visible graphics device.
 if(capabilities("cairo")) grDevices::svg(svgpath,width=7,height=5,bg="white")
 else grDevices::png(pngpath,width=900,height=640,res=120)
 output <- tryCatch(capture.output(withCallingHandlers(run_code(code),warning=function(w) {
   warnings <<- c(warnings,paste("Scene",number,conditionMessage(w)))
   invokeRestart("muffleWarning")
 })),finally=grDevices::dev.off())
 writeLines(output,file.path(dest,sprintf("scene-%02d.txt",number)),useBytes=TRUE)
 if(file.exists(svgpath)) {
  svgtext <- paste(readLines(svgpath,warn=FALSE),collapse="")
  if(!grepl("<(path|rect|line|polygon|polyline|circle|text|image)\\b",svgtext,perl=TRUE)) unlink(svgpath)
 }
 if(file.exists(pngpath) && file.info(pngpath)$size < 1000) unlink(pngpath)
 cat("Scene",number,"\n",paste(output,collapse="\n"),"\n")
}
tryCatch({
 if(marks[1]>1L) run_code(lines[seq_len(marks[1]-1L)])
 ends <- c(marks[-1]-1L,length(lines))
 for(i in seq_along(marks)) record(lines[seq.int(marks[i]+1L,ends[i])],i)
 writeLines(warnings,file.path(dest,"warnings.txt"),useBytes=TRUE)
 writeLines(capture.output(sessionInfo()),file.path(dest,"session.txt"),useBytes=TRUE)
 writeLines(unname(tools::md5sum(script)),file.path(dest,"source.md5"))
 cat("PASS lesson",basename(dirname(script)),"\n")
},error=function(e) {
 writeLines(conditionMessage(e),file.path(dest,"error.txt"),useBytes=TRUE)
 stop(conditionMessage(e),call.=FALSE)
})
