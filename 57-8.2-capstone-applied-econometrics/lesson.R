# ---- 8.2 Capstone: applied econometrics with official data ----
# Educational example: synthetic unless the lesson explicitly cites a data source.

# @scene 1
raw <- read.csv("data/wdi-1985-2023.csv",na.strings="NA")
vars <- c("iso2c","year","gdp_growth","inflation","unemployment")
d <- raw[complete.cases(raw[vars]),vars]
d <- d[order(d$iso2c,d$year),]
cat("Rows before:",nrow(raw),"after:",nrow(d),"\n")
print(summary(d))
 stopifnot(nrow(d)>50,!anyDuplicated(d[c("iso2c","year")]))
fit <- fixest::feols(unemployment~gdp_growth+inflation|iso2c,data=d,vcov="hetero")
print(fixest::coeftable(fit))

# @scene 2
alternative <- fixest::feols(unemployment~gdp_growth|iso2c,data=d,vcov="hetero")
print(AIC(fit,alternative))
 print(c(observations_full=nobs(fit),observations_small=nobs(alternative)))
stopifnot(nobs(fit)==nobs(alternative))
plot(fitted(fit),d$unemployment,pch=19,col="#176FBA",xlab="Fitted unemployment (%)",ylab="Observed unemployment (%)")
 abline(0,1,lty=2)
