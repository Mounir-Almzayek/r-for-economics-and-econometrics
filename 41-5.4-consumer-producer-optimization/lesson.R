# ---- 5.4 Consumer and producer optimization ----
# Educational example: synthetic unless the lesson explicitly cites a data source.

# @scene 1
income <- 40; prices <- c(2,4)
negU <- function(x) -sum(log(x))
ui <- rbind(c(-2,-4),c(1,0),c(0,1))
ci <- c(-income,1e-8,1e-8)
fit <- constrOptim(c(2,2),negU,NULL,ui=ui,ci=ci)
x <- fit$par
print(c(good1=x[1],good2=x[2],spending=sum(prices*x),utility=-fit$value))
stopifnot(all(x>0),sum(prices*x)<=income+1e-4,max(abs(x-c(10,5)))<.02)

# @scene 2
cost <- function(q) (q-8)^2+30
opt <- optimize(cost,interval=c(0,20))
print(opt); stopifnot(abs(opt$minimum-8)<1e-5)
curve(cost(x),0,20,xlab="Quantity",ylab="Cost",col="#176FBA",lwd=2); points(opt$minimum,opt$objective,pch=19,col="#C26C3B")
