# ---- 8.1 Capstone: market equilibrium and policy ----
# Educational example: synthetic unless the lesson explicitly cites a data source.

# @scene 1
qd <- function(p) 100-2*p; qs <- function(p) 20+2*p
policies <- data.frame(tax=c(-10,0,10,20))
policies$pc <- vapply(policies$tax,function(t) uniroot(function(p) qd(p)-qs(p-t),c(0,50))$root,numeric(1))
policies$pp <- policies$pc-policies$tax
policies$quantity <- qd(policies$pc)
policies$government <- policies$tax*policies$quantity
print(policies)
stopifnot(max(abs(policies$pc-policies$pp-policies$tax))<1e-8,all(policies$quantity>=0))

# @scene 2
policies$CS <- .5*(50-policies$pc)*policies$quantity
policies$PS <- .5*(policies$pp+10)*policies$quantity
policies$total <- policies$CS+policies$PS+policies$government
print(policies)
stopifnot(which.max(policies$total)==2)
barplot(policies$total,names.arg=policies$tax,col="#176FBA",xlab="Tax (negative = subsidy)",ylab="Stylized total surplus")
