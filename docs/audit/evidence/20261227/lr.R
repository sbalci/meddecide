library(meddecide)
cal <- decisioncalculator(TP=18L,FP=6L,FN=2L,TN=34L,ci=TRUE)
p <- cal$epirTable_number$asDF
print(p)
print(cal$epirTable_number$notes$method$note)
e <- 6*exp(c(-1,1)*qnorm(.975)*sqrt(1/18-1/20+1/6-1/40))
print(e)
stopifnot(isTRUE(all.equal(as.numeric(p[1,c("lower","upper")]),e,tolerance=1e-8)))
cat("PASS LR+ approximate log CI\n")
