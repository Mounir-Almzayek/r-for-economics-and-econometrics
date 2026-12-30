# ---- 2.4 AIC, BIC and forward model selection ----
# Educational example: synthetic unless the lesson explicitly cites a data source.
set.seed(42)

# @scene 1
d <- data.frame(x1=rnorm(120),x2=rnorm(120),noise=rnorm(120))
d$y <- 5+2*d$x1+.7*d$x2+rnorm(120)
train <- d[1:90,]; holdout <- d[91:120,]
small <- lm(y~1,data=train); full <- lm(y~x1+x2+noise,data=train)
sel_a <- step(small,scope=list(lower=formula(small),upper=formula(full)),direction="forward",k=2,trace=0)
sel_b <- step(small,scope=list(lower=formula(small),upper=formula(full)),direction="forward",k=log(nrow(train)),trace=0)
print(formula(sel_a)); print(formula(sel_b)); print(AIC(small,full,sel_a)); print(BIC(small,full,sel_b))
stopifnot(nobs(small)==nobs(full),AIC(sel_a)<=AIC(small)+1e-8,BIC(sel_b)<=BIC(small)+1e-8)

# @scene 2
rmse <- function(model) sqrt(mean((holdout$y-predict(model,newdata=holdout))^2))
scores <- c(intercept=rmse(small),AIC=rmse(sel_a),BIC=rmse(sel_b))
print(scores); print(c(AIC=AIC(sel_a),extractAIC=extractAIC(sel_a)[2]))
stopifnot(all(is.finite(scores)))
barplot(scores,col=c("#A8B6C7","#176FBA","#14816C"),ylab="Holdout RMSE")
