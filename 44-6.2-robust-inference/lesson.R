# ---- 6.2 Robust and HAC inference ----
# Educational example: synthetic unless the lesson explicitly cites a data source.
set.seed(42)

# @scene 1
n <- 200
d <- data.frame(x=runif(n,1,10))
d$y <- 2+3*d$x+rnorm(n,sd=d$x)
fit <- lm(y~x,data=d)
ordinary <- lmtest::coeftest(fit)
hc <- lmtest::coeftest(fit,vcov.=sandwich::vcovHC(fit,type="HC3"))
print(ordinary)
 print(hc)
stopifnot(max(abs(ordinary[,1]-hc[,1]))<1e-8)
barplot(rbind(OLS=ordinary[,2],HC3=hc[,2]),beside=TRUE,col=c("#A8B6C7","#176FBA"),legend.text=TRUE,ylab="Standard error")

# @scene 2
t <- 1:n
y <- 5+.03*t+as.numeric(arima.sim(list(ar=.6),n=n))
fit_t <- lm(y~t)
hac <- lmtest::coeftest(fit_t,vcov.=sandwich::NeweyWest(fit_t,lag=4,prewhite=FALSE))
print(hac)
 stopifnot(all(is.finite(hac)))
acf(resid(fit_t),main="Time-ordered residuals")
