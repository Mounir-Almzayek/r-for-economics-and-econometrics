# ---- 4.3 Bayesian regression, predictive checks and WAIC ----
# Educational example: synthetic unless the lesson explicitly cites a data source.
set.seed(42)

# @scene 1
d <- data.frame(x=rnorm(60),z=rnorm(60))
 d$y <- 2+1.4*d$x+rnorm(nrow(d))
fit_model <- function(formula,seed) MCMCpack::MCMCregress(formula,data=d,b0=0,B0=.25,c0=2,d0=2,burnin=1000,mcmc=2000,seed=seed,verbose=0)
full_chains <- coda::mcmc.list(lapply(1:4,function(i) fit_model(y~x+z,100+i)))
reduced_chains <- coda::mcmc.list(lapply(1:4,function(i) fit_model(y~x,200+i)))
print(coda::gelman.diag(full_chains,autoburnin=FALSE))
full <- as.matrix(full_chains)
 reduced <- as.matrix(reduced_chains)
X <- model.matrix(y~x+z,d)
b <- as.matrix(full)[,colnames(X),drop=FALSE]
 v <- as.matrix(full)[,"sigma2"]
idx <- sample(seq_len(nrow(b)),100)
yrep <- t(vapply(idx,function(i) rnorm(nrow(d),as.vector(X%*%b[i,]),sqrt(v[i])),numeric(nrow(d))))
print(c(observed_mean=mean(d$y),replicated_mean=mean(rowMeans(yrep)),ppc_mean=mean(rowMeans(yrep)>=mean(d$y)),ppc_sd=mean(apply(yrep,1,sd)>=sd(d$y)),ppc_max=mean(apply(yrep,1,max)>=max(d$y))))
stopifnot(all(dim(yrep)==c(100,nrow(d))))
print(bayesplot::ppc_dens_overlay(d$y,yrep[1:20,]))

# @scene 2
pointwise <- function(draws,formula) {
  m <- as.matrix(draws)
   X <- model.matrix(formula,d)
  t(vapply(seq_len(nrow(m)),function(i) dnorm(d$y,as.vector(X%*%m[i,colnames(X)]),sqrt(m[i,"sigma2"]),log=TRUE),numeric(nrow(d))))
}
ll_full <- pointwise(full,y~x+z)
 ll_small <- pointwise(reduced,y~x)
stopifnot(ncol(ll_full)==nrow(d),identical(dim(ll_full),dim(ll_small)))
print(loo::waic(ll_full))
 print(loo::waic(ll_small))
chain_id <- rep(1:4,each=nrow(ll_full)/4)
loo_full <- loo::loo(ll_full,r_eff=loo::relative_eff(exp(ll_full),chain_id=chain_id))
loo_small <- loo::loo(ll_small,r_eff=loo::relative_eff(exp(ll_small),chain_id=chain_id))
print(loo::loo_compare(loo_full,loo_small))
