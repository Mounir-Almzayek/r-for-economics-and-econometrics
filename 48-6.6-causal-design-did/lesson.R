# ---- 6.6 Difference-in-differences ----
# Educational example: synthetic unless the lesson explicitly cites a data source.
set.seed(42)

# @scene 1
d <- expand.grid(unit=1:80,post=0:1)
d$treated <- as.integer(d$unit>40)
unit_effect <- rnorm(80)
d$y <- 10+unit_effect[d$unit]+2*d$post+3*d$treated*d$post+rnorm(nrow(d),sd=.3)
fit <- fixest::feols(y~treated*post,data=d,vcov=~unit)
print(coef(fit))
 print(fixest::coeftable(fit))
stopifnot(abs(coef(fit)[["treated:post"]]-3)<.3)

# @scene 2
means <- aggregate(y~treated+post,d,mean)
print(means)
plot(0:1,means$y[means$treated==0],type="b",col="#14816C",ylim=range(means$y),xlab="Post",ylab="Outcome",pch=19)
 lines(0:1,means$y[means$treated==1],type="b",col="#176FBA",pch=19)
legend("topleft",c("Control","Treated"),col=c("#14816C","#176FBA"),lty=1,pch=19,bty="n")
