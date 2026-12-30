# ---- 2.3 Regression diagnostics and VIF ----
# Educational example: synthetic unless the lesson explicitly cites a data source.
set.seed(42)

# @scene 1
x <- rnorm(100)
d <- data.frame(income=x,income_proxy=x+rnorm(100,sd=.08))
d$sales <- 10+2*x+rnorm(100,sd=1+abs(x))
fit <- lm(sales~income+income_proxy,data=d)
vif <- car::vif(fit)
print(vif)
 stopifnot(all(vif>1))
barplot(vif,col="#176FBA",ylab="VIF")

# @scene 2
print(lmtest::bptest(fit))
 print(head(influence.measures(fit)$infmat,3))
plot(fitted(fit),resid(fit),pch=19,col="#176FBA",xlab="Fitted",ylab="Residual")
 abline(h=0,lty=2)
stopifnot(abs(sum(resid(fit)))<1e-8)
