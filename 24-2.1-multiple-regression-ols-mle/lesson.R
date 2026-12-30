# ---- 2.1 Multiple linear regression OLS and MLE ----
# Educational example: synthetic unless the lesson explicitly cites a data source.
set.seed(42)

# @scene 1
n <- 100
d <- data.frame(price=runif(n,5,20),income=runif(n,80,150))
d$demand <- 40-1.6*d$price+0.3*d$income+rnorm(n,sd=2)
fit <- lm(demand~price+income,data=d)
print(coef(fit))
 print(head(model.matrix(fit),4))
stopifnot(max(abs(coef(fit)-lm.fit(model.matrix(fit),d$demand)$coefficients))<1e-8,coef(fit)["price"]<0)
plot(fitted(fit),d$demand,pch=19,col="#176FBA",xlab="Fitted demand",ylab="Observed demand")
 abline(0,1,lty=2)

# @scene 2
rss <- sum(resid(fit)^2)
k <- length(coef(fit))
print(c(variance_MLE=rss/n,variance_unbiased=sigma(fit)^2,log_likelihood=as.numeric(logLik(fit))))
stopifnot(abs(sigma(fit)^2-rss/(n-k))<1e-8)
print(summary(fit))
