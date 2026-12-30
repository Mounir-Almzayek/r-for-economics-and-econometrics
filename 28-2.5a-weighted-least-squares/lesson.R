# ---- 2.5a Weighted least squares ----
# Educational example: synthetic unless the lesson explicitly cites a data source.
set.seed(7)

# @scene 1
d <- data.frame(size=runif(150,1,10))
d$sales <- 1+2*d$size+rnorm(nrow(d),sd=.5*d$size)
ols <- lm(sales~size,data=d)
w <- 1/d$size^2
wls <- lm(sales~size,data=d,weights=w)
print(rbind(OLS=coef(ols),WLS=coef(wls)))
stopifnot(all(w>0),all(is.finite(coef(wls))))
plot(d$size,d$sales,pch=19,col="#9BAEC3",xlab="Size",ylab="Sales")
 abline(ols,col="#176FBA")
 abline(wls,col="#14816C",lwd=2)

# @scene 2
manual <- lm.wfit(model.matrix(wls),d$sales,w)$coefficients
print(manual)
 stopifnot(max(abs(manual-coef(wls)))<1e-8)
print(summary(wls)$sigma)
