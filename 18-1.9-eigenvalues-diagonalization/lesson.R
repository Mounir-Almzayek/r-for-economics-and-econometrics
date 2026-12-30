# ---- 1.9 Eigenvalues and diagonalization ----
# Educational example: synthetic unless the lesson explicitly cites a data source.

# @scene 1
A <- matrix(c(2,1,1,2),2)
e <- eigen(A,symmetric=TRUE)
print(e$values); print(e$vectors)
stopifnot(max(abs(A%*%e$vectors-e$vectors%*%diag(e$values)))<1e-8)

# @scene 2
reconstructed <- e$vectors%*%diag(e$values)%*%t(e$vectors)
print(reconstructed); stopifnot(max(abs(A-reconstructed))<1e-8)
barplot(e$values,names.arg=c("lambda 1","lambda 2"),col=c("#176FBA","#14816C"),ylab="Eigenvalue")
