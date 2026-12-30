# ---- 1.1 Scalars, vectors and matrices ----
# Educational example: synthetic unless the lesson explicitly cites a data source.

# @scene 1
unit_price <- 5
quantities <- c(1,2,3,4)
Q <- matrix(1:6,nrow=2,ncol=3,byrow=TRUE)
print(unit_price); print(quantities); print(Q)
print(dim(Q)); stopifnot(identical(dim(Q),c(2L,3L)), Q[2,3]==6)

# @scene 2
rownames(Q) <- c("Agriculture","Industry")
colnames(Q) <- c("Jan","Feb","Mar")
print(rowSums(Q)); print(colSums(Q))
stopifnot(all(rowSums(Q)==c(6,15)))
barplot(Q,beside=TRUE,col=c("#176FBA","#14816C"),legend.text=TRUE,ylab="Quantity")
