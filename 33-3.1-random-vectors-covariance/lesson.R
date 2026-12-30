# ---- 3.1 Random vectors, covariance and Mahalanobis distance ----
# Educational example: synthetic unless the lesson explicitly cites a data source.
set.seed(42)

# @scene 1
Sigma <- matrix(c(4,2,2,3),2)
z <- mvtnorm::rmvnorm(300,mean=c(5,10),sigma=Sigma)
colnames(z) <- c("Growth","Inflation")
print(colMeans(z)); print(cov(z)); print(cor(z))
stopifnot(isSymmetric(cov(z)),all(eigen(cov(z),symmetric=TRUE)$values>0))
plot(z,pch=19,col="#176FBA",xlab="Growth",ylab="Inflation")

# @scene 2
d2 <- mahalanobis(z,colMeans(z),cov(z))
print(summary(d2)); stopifnot(all(d2>=0))
plot(z,pch=19,col=ifelse(d2>qchisq(.95,df=2),"#C26C3B","#176FBA"),xlab="Growth",ylab="Inflation"); legend("topleft",c("Above 95% chi-square","Other"),pch=19,col=c("#C26C3B","#176FBA"),bty="n")
