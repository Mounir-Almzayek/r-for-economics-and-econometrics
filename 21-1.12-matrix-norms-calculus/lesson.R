# ---- 1.12 Matrix norms and calculus ----
# Educational example: synthetic unless the lesson explicitly cites a data source.

# @scene 1
A <- matrix(c(1,2,3,4),2)
norms <- c(Frobenius=norm(A,"F"),spectral=norm(A,"2"),one=norm(A,"1"),infinity=norm(A,"I"))
print(norms)
stopifnot(abs(norms["Frobenius"]-sqrt(30))<1e-8,norms["one"]==7,norms["infinity"]==6)
barplot(norms,col=c("#176FBA","#14816C","#A8B6C7","#58769B"),ylab="Norm")

# @scene 2
f <- function(x) as.numeric(t(x)%*%A%*%x)
x <- c(1,2)
g <- numDeriv::grad(f,x); analytical <- as.vector((A+t(A))%*%x)
H <- numDeriv::hessian(f,x)
print(g); print(H)
stopifnot(max(abs(g-analytical))<1e-5,max(abs(H-(A+t(A))))<1e-4)
