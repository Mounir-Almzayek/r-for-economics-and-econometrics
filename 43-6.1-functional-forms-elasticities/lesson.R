# ---- 6.1 Functional forms and elasticities ----
# Educational example: synthetic unless the lesson explicitly cites a data source.
set.seed(42)

# @scene 1
n <- 180
d <- data.frame(price=runif(n,5,30),income=runif(n,50,150))
d$demand <- exp(4-.8*log(d$price)+.5*log(d$income)+rnorm(n,sd=.08))
stopifnot(all(d$price>0&d$income>0&d$demand>0))
fit <- lm(log(demand)~log(price)+log(income),data=d)
print(broom::tidy(fit))
 stopifnot(abs(coef(fit)["log(price)"]+.8)<.15)

# @scene 2
grid <- data.frame(price=seq(5,30,length.out=40),income=median(d$income))
pred <- exp(predict(fit,newdata=grid))
plot(grid$price,pred,type="l",col="#176FBA",lwd=2,xlab="Price",ylab="Predicted demand (median)")
print(head(data.frame(grid,pred)))
 stopifnot(all(diff(pred)<0))
