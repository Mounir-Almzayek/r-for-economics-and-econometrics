# ---- 1.13 Kronecker and Hadamard products ----
# Educational example: synthetic unless the lesson explicitly cites a data source.

# @scene 1
A <- matrix(1:4,2)
B <- matrix(c(0,5,6,0),2)
had <- A*B
 kron <- kronecker(A,B)
print(had)
 print(kron)
stopifnot(identical(dim(had),c(2L,2L)),identical(dim(kron),c(4L,4L)),all(had==A*B))

# @scene 2
block <- kronecker(diag(2),A)
print(block)
 stopifnot(all(block[1:2,3:4]==0),all(block[3:4,3:4]==A))
image(t(block[nrow(block):1,]),col=hcl.colors(12,"Blues 3"),axes=FALSE,main="Two-period block structure")
