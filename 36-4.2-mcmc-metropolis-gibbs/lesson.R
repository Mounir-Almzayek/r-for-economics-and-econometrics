# ---- 4.2 MCMC Metropolis and Gibbs ----
# Educational example: synthetic unless the lesson explicitly cites a data source.
set.seed(42)

# @scene 1
y <- rnorm(50,5,1)
logpost <- function(mu) sum(dnorm(y,mean=mu[1],sd=1,log=TRUE))+dnorm(mu[1],0,10,log=TRUE)
mh <- lapply(1:4,function(i) MCMCpack::MCMCmetrop1R(logpost,theta.init=c(i),burnin=1000,mcmc=4000,thin=1,seed=100+i,verbose=0))
chains <- coda::mcmc.list(mh)
draws <- unlist(lapply(mh,as.numeric))
exact <- (sum(y))/(length(y)+1/100)
print(c(MH=mean(draws),analytic=exact)); print(coda::effectiveSize(chains)); print(coda::gelman.diag(chains,autoburnin=FALSE,multivariate=FALSE))
stopifnot(abs(mean(draws)-exact)<.15)
plot(mh[[1]],main="Metropolis mean draws")

# @scene 2
gibbs <- lapply(1:4,function(i) MCMCpack::MCMCregress(y~1,b0=0,B0=.01,c0=4,d0=2,burnin=1000,mcmc=3000,seed=200+i,verbose=0))
gchains <- coda::mcmc.list(gibbs)
print(summary(gchains)$statistics); print(coda::gelman.diag(gchains,autoburnin=FALSE))
stopifnot(all(is.finite(as.matrix(gibbs[[1]]))),all(coda::effectiveSize(gchains)>20))
plot(gibbs[[1]],main="Gibbs posterior draws")
