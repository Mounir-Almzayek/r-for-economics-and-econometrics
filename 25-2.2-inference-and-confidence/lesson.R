# ---- 2.2 Confidence intervals and hypothesis tests ----
# Educational example: synthetic unless the lesson explicitly cites a data source.
set.seed(42)

# @scene 1
n <- 80
d <- data.frame(price=runif(n,5,20),income=runif(n,80,150))
d$sales <- 30-1.2*d$price+.2*d$income+rnorm(n,sd=4)
fit <- lm(sales~price+income,data=d)
print(summary(fit)$coefficients)
 intervals <- confint(fit)
 print(intervals)
stopifnot(all(intervals[,1]<=coef(fit)),all(intervals[,2]>=coef(fit)))
plot(coef(fit)[-1],1:2,xlim=range(intervals[-1,]),yaxt="n",xlab="Coefficient",ylab="",pch=19)
 axis(2,1:2,names(coef(fit))[-1],las=1)
 segments(intervals[-1,1],1:2,intervals[-1,2],1:2)
 abline(v=0,lty=2)

# @scene 2
s <- summary(fit)$fstatistic
p <- pf(s[1],s[2],s[3],lower.tail=FALSE)
print(c(F=s[[1]],p=p))
 print(anova(fit))
 print(anova(lm(sales~income+price,data=d)))
stopifnot(p>=0,p<=1,abs(p-anova(lm(sales~1,data=d),fit)$"Pr(>F)"[2])<1e-10)
