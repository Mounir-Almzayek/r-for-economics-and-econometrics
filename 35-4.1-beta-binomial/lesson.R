# ---- 4.1 Conjugate Beta-Binomial ----
# Educational example: synthetic unless the lesson explicitly cites a data source.
set.seed(42)

# @scene 1
a <- 2; b <- 2; n <- 20; x <- 14
post_a <- a+x; post_b <- b+n-x
print(c(prior_mean=a/(a+b),posterior_mean=post_a/(post_a+post_b)))
print(qbeta(c(.025,.975),post_a,post_b))
stopifnot(post_a==16,post_b==8,post_a/(post_a+post_b)>a/(a+b))

# @scene 2
p <- seq(0,1,length.out=200)
plot(p,dbeta(p,post_a,post_b),type="l",col="#176FBA",lwd=2,xlab="Purchase probability",ylab="Density")
lines(p,dbeta(p,a,b),col="#14816C",lty=2); legend("topleft",c("Posterior","Prior"),col=c("#176FBA","#14816C"),lty=c(1,2),bty="n")
print(mean(rbeta(2000,post_a,post_b)))
