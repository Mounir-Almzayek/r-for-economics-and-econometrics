# ---- 5.3 Taxes, subsidies and price controls ----
# Educational example: synthetic unless the lesson explicitly cites a data source.

# @scene 1
qd <- function(p) 100-2*p
 qs <- function(p) 20+2*p
p0 <- 20
 q0 <- 60
 tax <- 10
pc <- uniroot(function(p) qd(p)-qs(p-tax),interval=c(tax,50))$root
pp <- pc-tax
 q <- qd(pc)
 dwl <- .5*tax*(q0-q)
print(c(consumer_price=pc,producer_price=pp,quantity=q,tax_revenue=tax*q,deadweight_loss=dwl))
stopifnot(max(abs(c(pc,pp,q,dwl)-c(25,15,50,50)))<1e-8)

# @scene 2
ceiling <- 15
shortage <- max(0,qd(ceiling)-qs(ceiling))
nonbinding <- max(0,qd(25)-qs(25))
subsidy <- 10
p_sub <- uniroot(function(p) qd(p)-qs(p+subsidy),c(0,50))$root
print(c(shortage=shortage,nonbinding_shortage=nonbinding,subsidized_price=p_sub,subsidized_quantity=qd(p_sub)))
stopifnot(shortage==20,nonbinding==0,abs(p_sub-15)<1e-8)
barplot(c(no_tax=q0,tax=q,subsidy=qd(p_sub)),col=c("#A8B6C7","#C26C3B","#14816C"),ylab="Market quantity")
