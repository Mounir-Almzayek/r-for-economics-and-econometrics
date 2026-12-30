# ---- 3.2 Wishart, Multinomial and Dirichlet ----
# Educational example: synthetic unless the lesson explicitly cites a data source.
set.seed(42)

# @scene 1
S <- matrix(c(2,.5,.5,1),2)
W <- rWishart(1000,df=8,Sigma=S)
print(W[,,1]); print(apply(W,c(1,2),mean)); print(8*S)
stopifnot(identical(dim(W),c(2L,2L,1000L)),max(abs(apply(W,c(1,2),mean)-8*S))<1.6)

# @scene 2
counts <- rmultinom(10,size=100,prob=c(.5,.3,.2))
shares <- MCMCpack::rdirichlet(200,c(5,3,2))
print(counts[,1]); print(head(shares,4))
stopifnot(all(colSums(counts)==100),max(abs(rowSums(shares)-1))<1e-8)
barplot(colMeans(shares),names.arg=c("Food","Housing","Other"),col=c("#176FBA","#14816C","#A8B6C7"),ylab="Mean share")
