# ---- 2.5c Logistic regression and GLM ----
# Educational example: synthetic unless the lesson explicitly cites a data source.
set.seed(42)

# @scene 1
d <- data.frame(price=runif(300,5,20))
prob <- plogis(3-.25*d$price); d$buy <- rbinom(nrow(d),1,prob)
fit <- glm(buy~price,family=binomial(),data=d)
grid <- data.frame(price=seq(5,20,length.out=30))
pred <- predict(fit,newdata=grid,type="response")
print(coef(fit)); print(head(data.frame(grid,probability=pred)))
stopifnot(all(pred>=0&pred<=1),coef(fit)["price"]<0)

# @scene 2
print(exp(coef(fit)))
plot(d$price,jitter(d$buy,amount=.04),pch=16,col="#B9C9D8",xlab="Price",ylab="Purchase probability"); lines(grid$price,pred,col="#176FBA",lwd=3)
stopifnot(isTRUE(fit$converged))
