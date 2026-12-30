# ---- 7.3 Stationarity and unit-root tests ----
# Educational example: synthetic unless the lesson explicitly cites a data source.
set.seed(42)

# @scene 1
x <- ts(cumsum(rnorm(160)),start=2000,frequency=4)
dx <- diff(x)
adf <- urca::ur.df(x,type="drift",selectlags="AIC",lags=4)
kpss <- urca::ur.kpss(x,type="mu",lags="short")
print(summary(adf)); print(summary(kpss))
par(mfrow=c(2,1)); plot(x,col="#176FBA",main="Random walk"); plot(dx,col="#14816C",main="First difference"); par(mfrow=c(1,1))

# @scene 2
print(summary(urca::ur.df(dx,type="drift",selectlags="AIC",lags=4)))
print(summary(urca::ur.kpss(dx,type="mu",lags="short")))
stopifnot(length(dx)==length(x)-1)
par(mfrow=c(1,2)); acf(x,main="Level"); acf(dx,main="Difference"); par(mfrow=c(1,1))
