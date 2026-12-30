# ---- 1.6 Determinant and inverse ----
# Educational example: synthetic unless the lesson explicitly cites a data source.

# @scene 1
A <- matrix(c(4,1,2,3),2,byrow=TRUE)
d <- det(A); inv <- solve(A)
print(d); print(inv); print(A%*%inv)
stopifnot(abs(d-10)<1e-8,max(abs(A%*%inv-diag(2)))<1e-8)

# @scene 2
B <- matrix(c(1,2,2,4),2)
print(det(B)); print(rcond(B))
stopifnot(abs(det(B))<1e-8, inherits(try(solve(B),silent=TRUE),"try-error"))
