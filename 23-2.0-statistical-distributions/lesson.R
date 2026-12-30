# ---- 2.0 Statistical distributions and helpers ----
# Educational example: synthetic unless the lesson explicitly cites a data source.
set.seed(42)

# @scene 1
print(c(gamma=gamma(5),log_gamma=lgamma(5),beta=beta(2,3),log_beta=lbeta(2,3)))
probs <- c(.025,.5,.975)
print(qnorm(probs)); print(pnorm(qnorm(probs)))
print(qt(probs,df=10)); print(pt(qt(probs,10),10))
print(pf(3,3,20,lower.tail=FALSE))
stopifnot(max(abs(pnorm(qnorm(probs))-probs))<1e-10,abs(gamma(5)-24)<1e-10)
z <- seq(-4,4,length.out=200)
plot(z,dnorm(z),type="l",col="#176FBA",xlab="Standardized growth",ylab="Density")
lines(z,dt(z,df=5),col="#14816C",lty=2); legend("topright",c("Normal","t, df=5"),col=c("#176FBA","#14816C"),lty=c(1,2),bty="n")

# @scene 2
x <- rnorm(100,5,1.5)
print(quantile(x,probs,type=7)); print(qnorm(probs,5,1.5))
print(dnorm(5,5,1.5,log=TRUE))
print(qbeta(probs,2,3)); print(qgamma(probs,shape=2,rate=1))
print(c(beta_mean=mean(rbeta(1000,2,3)),gamma_mean=mean(rgamma(1000,shape=2,rate=1))))
stopifnot(max(abs(pbeta(qbeta(probs,2,3),2,3)-probs))<1e-8)
hist(x,breaks=12,probability=TRUE,col="#B9D7EF",main="Simulated growth",xlab="Growth (%)"); curve(dnorm(x,5,1.5),add=TRUE,col="#176FBA",lwd=2)
