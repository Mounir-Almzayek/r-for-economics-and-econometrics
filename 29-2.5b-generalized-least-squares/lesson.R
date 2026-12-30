# ---- 2.5b Generalized least squares ----
# Educational example: synthetic unless the lesson explicitly cites a data source.
set.seed(7)

# @scene 1
n <- 100
d <- data.frame(t=1:n,x=rnorm(n))
d$y <- 2+1.5*d$x+as.numeric(arima.sim(list(ar=.65),n=n))
ols <- lm(y~x,data=d)
gls <- nlme::gls(y~x,data=d,correlation=nlme::corAR1(form=~t),method="ML")
print(rbind(OLS=coef(ols),GLS=coef(gls)))
print(coef(gls$modelStruct$corStruct,unconstrained=FALSE))
stopifnot(all(is.finite(coef(gls))),nobs(ols)==nobs(gls))

# @scene 2
par(mfrow=c(1,2)); acf(resid(ols),main="OLS residuals"); acf(resid(gls,type="normalized"),main="GLS normalized"); par(mfrow=c(1,1))
print(c(OLS_lag1=acf(resid(ols),plot=FALSE)$acf[2],GLS_lag1=acf(resid(gls,type="normalized"),plot=FALSE)$acf[2]))
