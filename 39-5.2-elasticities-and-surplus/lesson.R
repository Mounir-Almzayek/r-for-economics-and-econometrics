# ---- 5.2 Elasticities and economic surplus ----
# Educational example: synthetic unless the lesson explicitly cites a data source.

# @scene 1
qd <- function(p) 100-2*p
 qs <- function(p) 20+2*p
p <- uniroot(function(p) qd(p)-qs(p),c(0,50))$root
q <- qd(p)
elasticity <- numDeriv::grad(qd,p)*p/q
print(c(price=p,quantity=q,elasticity=elasticity))
stopifnot(abs(elasticity+2/3)<1e-6)

# @scene 2
pd <- function(q) (100-q)/2
 ps <- function(q) (q-20)/2
# The linear supply curve crosses the price axis at -10; this is an explicit stylized model.
CS <- integrate(function(x) pd(x)-p,0,q)$value
PS <- integrate(function(x) p-ps(x),0,q)$value
print(c(consumer_surplus=CS,producer_surplus=PS))
stopifnot(abs(CS-900)<1e-8,abs(PS-900)<1e-8)
x <- seq(0,100,length.out=101)
 plot(x,pd(x),type="l",ylim=c(-12,50),col="#176FBA",xlab="Quantity",ylab="Price")
 lines(x,ps(x),col="#14816C")
 abline(h=p)
 polygon(c(0,q,0),c(p,p,pd(0)),col=adjustcolor("#176FBA",.3),border=NA)
 polygon(c(0,q,0),c(p,p,ps(0)),col=adjustcolor("#14816C",.3),border=NA)
