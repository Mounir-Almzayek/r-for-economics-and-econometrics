# ---- 1.2 Matrix operations ----
# Educational example: synthetic unless the lesson explicitly cites a data source.

# @scene 1
A <- matrix(c(1,2,3,4),2,byrow=TRUE)
B <- matrix(c(2,0,1,3),2,byrow=TRUE)
print(A+B); print(A*B); print(t(A)); print(A %*% B)
stopifnot(all(A+B==matrix(c(3,2,4,7),2,byrow=TRUE)), all(A%*%B==matrix(c(4,6,10,12),2,byrow=TRUE)))

# @scene 2
Q <- matrix(c(10,20,15,12),nrow=2,byrow=TRUE)
prices <- c(5,8)
revenue <- as.vector(Q %*% prices)
print(revenue); stopifnot(all(revenue==c(210,171)))
barplot(revenue,names.arg=c("Store A","Store B"),col="#176FBA",ylab="Revenue")
