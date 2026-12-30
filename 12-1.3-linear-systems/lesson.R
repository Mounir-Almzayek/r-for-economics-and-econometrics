# ---- 1.3 Systems of linear equations ----
# Educational example: synthetic unless the lesson explicitly cites a data source.

# @scene 1
A <- matrix(c(2,1,1,3),2,byrow=TRUE)
b <- c(10,15)
x <- solve(A,b)
print(x); print(A %*% x)
stopifnot(max(abs(A%*%x-b))<1e-8)

# @scene 2
bad <- matrix(c(1,2,2,4),2,byrow=TRUE)
print(rcond(A)); print(rcond(bad))
stopifnot(inherits(try(solve(bad,c(1,2)),silent=TRUE),"try-error"))
plot(0:6,(10-2*(0:6)),type="l",ylim=c(0,8),xlab="x1",ylab="x2",col="#176FBA")
lines(0:6,(15-(0:6))/3,col="#14816C"); points(x[1],x[2],pch=19)
