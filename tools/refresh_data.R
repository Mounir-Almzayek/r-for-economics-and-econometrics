# Optional explicit refresh; never called by lessons or HTML.
args <- commandArgs(trailingOnly=TRUE)
if(!identical(args,"--refresh")) stop("Usage: Rscript --vanilla tools/refresh_data.R --refresh")
root <- dirname(dirname(normalizePath(sub("^--file=","",grep("^--file=",commandArgs(),value=TRUE)[1]))))
lib <- file.path(root,".R-library"); if(dir.exists(lib)) .libPaths(c(lib,.libPaths()))
indicators <- c(gdp_real="NY.GDP.MKTP.KD",gdp_growth="NY.GDP.MKTP.KD.ZG",cpi="FP.CPI.TOTL",inflation="FP.CPI.TOTL.ZG",unemployment="SL.UEM.TOTL.ZS",exchange="PA.NUS.FCRF")
df <- WDI::WDI(country=c("CA","JO","TR","SY"),indicator=indicators,start=1985,end=2023,extra=FALSE)
# Preserve missing observations; never interpolate or replace them silently.
df <- df[order(df$iso2c,df$year),c("iso2c","country","year",names(indicators))]
stopifnot(!anyDuplicated(df[c("iso2c","year")]),all(df$year %in% 1985:2023),nrow(df)==4*39)
dir.create(file.path(root,"data"),showWarnings=FALSE)
write.csv(df,file.path(root,"data","wdi-1985-2023.csv"),row.names=FALSE,na="NA")
cat("Rows:",nrow(df),"\n"); print(colSums(is.na(df))); print(head(df))
