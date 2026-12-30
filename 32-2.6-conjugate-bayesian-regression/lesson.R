# ---- 2.6 Exact conjugate Bayesian regression ----
# Educational example: synthetic unless the lesson explicitly cites a data source.
set.seed(42)

# @scene 1
n <- 80
X <- cbind(1,rnorm(n)); y <- as.vector(X%*%c(2,1.5))+rnorm(n)
m0 <- c(0,0); V0 <- diag(10,2); a0 <- 2; b0 <- 1
V0i <- solve(V0); Vni <- V0i+crossprod(X)
Vn <- solve(Vni); mn <- as.vector(solve(Vni,V0i%*%m0+crossprod(X,y)))
an <- a0+n/2
bn <- b0+.5*(sum(y^2)+sum(m0*(V0i%*%m0))-sum(mn*(Vni%*%mn)))
scale <- sqrt(bn/an*diag(Vn))
ci <- cbind(mean=mn,lower=mn+qt(.025,2*an)*scale,upper=mn+qt(.975,2*an)*scale)
print(ci); print(bn/(an-1))
stopifnot(bn>0,an>1,all(ci[,2]<ci[,1]&ci[,3]>ci[,1]))

# @scene 2
s2 <- MCMCpack::rinvgamma(2000,shape=an,scale=bn)
draw <- t(vapply(s2,function(v) as.vector(mvtnorm::rmvnorm(1,mean=mn,sigma=v*Vn)),numeric(2)))
print(colMeans(draw)); print(mn)
stopifnot(max(abs(colMeans(draw)-mn))<.08)
hist(draw[,2],breaks=30,probability=TRUE,col="#B9D7EF",xlab="Price effect",main="Posterior coefficient"); abline(v=mn[2],col="#176FBA",lwd=2)
