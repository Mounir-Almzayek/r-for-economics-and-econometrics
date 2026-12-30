# ---- 1.10 Positive definite matrices ----
# Educational example: synthetic unless the lesson explicitly cites a data source.

# @scene 1
A <- matrix(c(2,-1,-1,2),2)
stopifnot(isSymmetric(A))
values <- eigen(A,symmetric=TRUE)$values
R <- chol(A)
print(values)
 print(R)
stopifnot(all(values>0),max(abs(crossprod(R)-A))<1e-8)

# @scene 2
B <- matrix(c(1,2,2,1),2)
bad_values <- eigen(B,symmetric=TRUE)$values
print(bad_values)
 stopifnot(any(bad_values<0),inherits(try(chol(B),silent=TRUE),"try-error"))
barplot(rbind(values,bad_values),beside=TRUE,col=c("#14816C","#C26C3B"),legend.text=c("Positive definite","Not PD"),ylab="Eigenvalue")
abline(h=0)
