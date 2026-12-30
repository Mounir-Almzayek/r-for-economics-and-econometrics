# ---- 5.1 Supply, demand and market equilibrium ----
# Educational example: synthetic unless the lesson explicitly cites a data source.

# @scene 1
qd <- function(p) 100-2*p
qs <- function(p) 20+2*p
equilibrium <- uniroot(function(p) qd(p)-qs(p),interval=c(0,50))
p_star <- equilibrium$root
 q_star <- qd(p_star)
print(c(price=p_star,quantity=q_star,excess_demand=qd(p_star)-qs(p_star)))
stopifnot(abs(p_star-20)<1e-8,abs(q_star-60)<1e-8)

# @scene 2
p <- seq(0,50,length.out=101)
plot(qd(p),p,type="l",lwd=2,col="#176FBA",xlim=c(0,120),xlab="Quantity",ylab="Price")
lines(qs(p),p,col="#14816C",lwd=2)
 points(q_star,p_star,pch=19,col="#C26C3B")
 abline(h=p_star,v=q_star,lty=3)
legend("topright",c("Demand","Supply","Equilibrium"),col=c("#176FBA","#14816C","#C26C3B"),lty=c(1,1,NA),pch=c(NA,NA,19),bty="n")
scenarios <- data.frame(price=c(10,20,30))
 scenarios$demand <- qd(scenarios$price)
 scenarios$supply <- qs(scenarios$price)
 scenarios$excess <- scenarios$demand-scenarios$supply
print(scenarios)
 stopifnot(all(scenarios$excess==c(40,0,-40)),inherits(try(uniroot(function(p) qd(p)-qs(p),c(0,5)),silent=TRUE),"try-error"))
