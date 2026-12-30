# ---- 1.5 Basis, dimension and transformations ----
# Educational example: synthetic unless the lesson explicitly cites a data source.

# @scene 1
A <- cbind(c(1,2,3),c(2,1,4),c(3,3,7))
dec <- qr(A,LAPACK=FALSE)
r <- dec$rank
Q <- qr.Q(dec)[,seq_len(r),drop=FALSE]
print(Q); print(r)
stopifnot(r==2,max(abs(crossprod(Q)-diag(r)))<1e-8,max(abs(A-Q%*%crossprod(Q,A)))<1e-8)

# @scene 2
T <- matrix(c(2,1,1,3),2,byrow=TRUE)
v <- c(3,4); transformed <- T%*%v
print(transformed); stopifnot(all(transformed==c(10,15)))
barplot(cbind(v,as.vector(transformed)),beside=TRUE,col=c("#176FBA","#14816C"),names.arg=c("Input","Output"),ylab="Units")
