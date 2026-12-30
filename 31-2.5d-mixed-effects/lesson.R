# ---- 2.5d Mixed-effects models ----
# Educational example: synthetic unless the lesson explicitly cites a data source.
set.seed(42)

# @scene 1
stores <- factor(rep(LETTERS[1:8],each=20))
d <- data.frame(store=stores,price=runif(length(stores),5,15))
shift <- rnorm(nlevels(stores),0,3)
d$sales <- 30-1.2*d$price+shift[as.integer(stores)]+rnorm(nrow(d),sd=1.5)
fit <- nlme::lme(sales~price,random=~1|store,data=d,method="REML")
print(nlme::fixef(fit))
 print(nlme::ranef(fit))
stopifnot(nrow(nlme::ranef(fit))==8,all(is.finite(nlme::fixef(fit))))

# @scene 2
print(nlme::VarCorr(fit))
effects <- nlme::ranef(fit)[,1]
barplot(effects,names.arg=levels(stores),col=ifelse(effects>=0,"#176FBA","#C26C3B"),ylab="Estimated store effect")
 abline(h=0)
