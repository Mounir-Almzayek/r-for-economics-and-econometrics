# Build the static HTML from recorded R outputs; Python is a build-only dependency.
script <- grep("^--file=",commandArgs(),value=TRUE)
root <- dirname(dirname(normalizePath(sub("^--file=","",script[1]))))
py <- Sys.which("python3")
if(!nzchar(py)) py <- Sys.which("python")
if(!nzchar(py)) stop("Install Python 3 for the HTML builder; student lessons do not need it.")
status <- system2(py,shQuote(file.path(root,"tools","build_lab.py")))
if(status!=0L) quit(status=status)
