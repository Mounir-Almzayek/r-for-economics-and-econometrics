# ---- 1.4 Vector spaces, subspaces and rank ----
# Educational example: synthetic unless the lesson explicitly cites a data source.

# @scene 1
A <- cbind(c(1,2,3),c(3,1,4))
A <- cbind(A,A[,1]+A[,2])
decomp <- qr(A,LAPACK=FALSE,tol=1e-9)
print(A)
 print(decomp$rank)
stopifnot(decomp$rank==2, as.integer(Matrix::rankMatrix(A))==2)

# @scene 2
s <- svd(A)$d
print(s)
 stopifnot(min(s)<1e-8)
barplot(s,col=c("#176FBA","#14816C","#C8D1D8"),ylab="Singular values")
