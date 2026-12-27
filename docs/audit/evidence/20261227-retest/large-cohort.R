# Additional public wrapper contrasts covering revised audit paths.
library(meddecide)
cat("Loaded", find.package("meddecide"), "\n")
ns <- asNamespace("meddecide")
obj <- ns$psychopdaROCResults$new(ns$psychopdaROCOptions$new())
cw <- obj$metaAnalysisTable$.__enclos_env__$private$.clearWith
stopifnot("aucInference" %in% unlist(cw))
cat("PASS generated meta-analysis dependency\n")
# Non-symmetric counts, compute MCC from correlation on unexpanded frequencies.
conf <- c(19L,6L,9L,71L)
truth <- cor(rep(c(1,0,1,0),conf),rep(c(1,1,0,0),conf))
for (scale in 10^c(-125,-25,0,40,115,200)) {
  counts <- conf*scale
  calc <- decisioncalculator(TP=counts[1], FP=counts[2], FN=counts[3], TN=counts[4])
  m <- calc$advancedMetricsTable$asDF$mcc
  cat("MCC at scale",scale,"=",m,"manual",truth,"\n")
  stopifnot(is.finite(m),abs(m-truth)<1e-10)
}
cat("PASS asymmetric MCC for six scales\n")
# Large-sample AUC from the small weighted 2x4 table; patient pairs only via bin products.
score <- c(.05,.25,.5,.8)
cases <- c(5200,12400,11600,21800)
controls <- c(14000,18700,17700,2100)
stopifnot(sum(cases)*sum(controls)>.Machine$integer.max)
d <- data.frame(y=factor(rep(c("P","N"),c(sum(cases),sum(controls)))),
 s=rep(score,cases) |> c(rep(score,controls)))
for (dir in c("higher","lower")) {
  delta <- outer(score,score,"-") * if (dir=="higher") 1 else -1
  oracle <- sum(outer(cases/sum(cases),controls/sum(controls)) * ((delta>0)+.5*(delta==0)))
  ans <- do.call(enhancedROC,list(data=d,outcome="y",positiveClass="P",validationNegative="N",
    direction=dir,predictors="s",validationPanel=TRUE,modelVersion="v1",rocCurve=FALSE,
    impactCutoffs="0.5",clinicalImpact=TRUE))
  f <- ans$results$frozenMetrics$asDF
  got <- f$estimate[f$metric=="AUC"]
  cat("frozen",dir,"AUC at n =",nrow(d),"observed",got,"expected",oracle,"\n")
  stopifnot(length(got)==1L,abs(got-oracle)<1e-9)
}
cat("PASS large cohort validation AUC in both directions\n")
