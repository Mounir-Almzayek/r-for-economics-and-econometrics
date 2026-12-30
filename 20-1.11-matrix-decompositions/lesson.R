# ---- 1.11 Matrix decompositions ----
# Educational example: synthetic unless the lesson explicitly cites a data source.

# @scene 1
A <- matrix(c(4,1,1,3),2)
R <- chol(A)
q <- qr(A); Q <- qr.Q(q); Rq <- qr.R(q)
print(R); print(Q); print(Rq)
stopifnot(max(abs(crossprod(R)-A))<1e-8,max(abs(Q%*%Rq-A[,q$pivot]))<1e-8)
lu_parts <- Matrix::expand(Matrix::lu(Matrix::Matrix(A,sparse=FALSE)))
print(lu_parts)
stopifnot(max(abs(as.matrix(lu_parts$P%*%lu_parts$L%*%lu_parts$U)-A))<1e-8)

# @scene 2
s <- svd(A)
print(s$d)
stopifnot(max(abs(s$u%*%diag(s$d)%*%t(s$v)-A))<1e-8)
barplot(s$d,col="#176FBA",names.arg=seq_along(s$d),ylab="Singular value")
