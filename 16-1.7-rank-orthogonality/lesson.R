# ---- 1.7 Rank and orthogonality ----
# Educational example: synthetic unless the lesson explicitly cites a data source.

# @scene 1
v1 <- c(1,0,-1); v2 <- c(0,1,0)
print(crossprod(v1,v2)); print(qr(cbind(v1,v2),LAPACK=FALSE)$rank)
stopifnot(as.numeric(crossprod(v1,v2))==0)

# @scene 2
theta <- pi/6
Q <- matrix(c(cos(theta),sin(theta),-sin(theta),cos(theta)),2)
print(round(crossprod(Q),10))
stopifnot(max(abs(crossprod(Q)-diag(2)))<1e-8)
plot(c(-1,1),c(-1,1),type="n",asp=1,xlab="x",ylab="y"); abline(h=0,v=0,col="grey80")
arrows(0,0,Q[1,1],Q[2,1],length=.1,col="#176FBA",lwd=2)
arrows(0,0,Q[1,2],Q[2,2],length=.1,col="#14816C",lwd=2)
