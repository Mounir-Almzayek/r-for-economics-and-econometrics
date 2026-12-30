# ---- 1.8 Inner products and orthogonal projections ----
# Educational example: synthetic unless the lesson explicitly cites a data source.

# @scene 1
x <- c(1,2,3); y <- c(4,5,6)
inner <- as.numeric(crossprod(x,y))
nx <- sqrt(sum(x^2)); ny <- sqrt(sum(y^2))
stopifnot(nx>0,ny>0)
angle <- acos(max(-1,min(1,inner/(nx*ny))))*180/pi
print(c(inner=inner,norm_x=nx,angle_degrees=angle))
stopifnot(inner==32,abs(nx-sqrt(14))<1e-8,abs(angle-12.93315)<1e-4)

# @scene 2
A <- matrix(c(1,0,1,1),2); b <- c(2,3)
stopifnot(max(abs(qr.fitted(qr(A),b)-b))<1e-8)
A3 <- matrix(c(1,0,1,0,1,1),ncol=2); b3 <- c(1,2,4)
dec <- qr(A3)
projection <- qr.fitted(dec,b3); residual <- qr.resid(dec,b3)
P <- qr.fitted(dec,diag(3))
print(projection); print(residual); print(round(crossprod(A3,residual),10))
stopifnot(max(abs(crossprod(A3,residual)))<1e-8,max(abs(P%*%P-P))<1e-8)
barplot(rbind(b3,projection),beside=TRUE,col=c("#A8B6C7","#176FBA"),names.arg=1:3,legend.text=c("Observed","Projection"))
