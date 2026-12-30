# ---- 5.5 Leontief input-output and economic growth ----
# Educational example: synthetic unless the lesson explicitly cites a data source.

# @scene 1
A <- matrix(c(.2,.1,.15,.25),2,byrow=TRUE)
d <- c(100,80)
rho <- max(Mod(eigen(A)$values))
stopifnot(rho<1)
x <- solve(diag(2)-A,d); print(x); print(rho)
stopifnot(all(x>=0),max(abs(x-(A%*%x+d)))<1e-8)

# @scene 2
x_new <- solve(diag(2)-A,d+c(20,0)); print(x_new-x)
nominal <- c(100,120); price_index <- c(100,110)
real <- 100*nominal/price_index
print(c(nominal_growth=100*(nominal[2]/nominal[1]-1),real_growth=100*(real[2]/real[1]-1)))
stopifnot(all(x_new>=x))
barplot(rbind(x,x_new),beside=TRUE,names.arg=c("Sector A","Sector B"),col=c("#A8B6C7","#176FBA"),legend.text=c("Baseline","Demand shock"))
