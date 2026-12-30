script <- grep("^--file=",commandArgs(),value=TRUE)
root <- dirname(normalizePath(sub("^--file=","",script[1])))
source(file.path(root,"tools","lesson_registry.R"))
paths <- discover_lessons(root)
if(!length(paths)) stop("No lessons found")
report <- do.call(rbind,lapply(paths,function(path){
 r <- execute_lesson(path,file.path(root,"results"),file.path(root,"tools","capture_lesson.R"))
 cat(r$number,r$status,r$lesson,"\n")
 r
}))
write.csv(report,file.path(root,"results","verification.csv"),row.names=FALSE)
print(table(report$status))
cat("R version:",R.version.string,"\n")
if(any(report$status=="FAIL")) quit(status=1)
