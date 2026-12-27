# Run from the evidence directory with an installed meddecide. Margins A, B vary. Eight frequency cells are
# ++, +-, -+, -- among reference positives, then the same among negatives.
args <- commandArgs(trailingOnly = TRUE)
if (length(args)) .libPaths(c(args[1L], .libPaths()))
suppressPackageStartupMessages(library(meddecide))
set.seed(20261226)
make_data <- function(counts) {
  z <- c("Positive", "Negative")
  df <- data.frame(Ref = factor(rep(z, each=4L), levels=rev(z)),
                   A = factor(rep(z, each=2L, times=2L), levels=z),
                   B = factor(rep(z, times=4L), levels=rev(z)))
  df[rep(1:8, counts), , drop=FALSE] |> `rownames<-`(NULL)
}
d <- make_data(c(11,7,1,1,1,5,1,33))
dc <- make_data(c(108,72,12,8,6,114,34,646))
dec <- function(df=d,g="Ref",t="A",...) {
  do.call(meddecide::decision,list(data=df,gold=g,goldPositive="Positive",goldNegative="Negative",
                      newtest=t,testPositive="Positive",testNegative="Negative",...))
}
compare <- function(df=d,...) {
  meddecide::decisioncompare(data=df,gold="Ref",goldPositive="Positive",goldNegative="Negative",
                             test1="A",test1Positive="Positive",test1Negative="Negative",
                             test2="B",test2Positive="Positive",test2Negative="Negative",
                             test3Positive=NULL,test3Negative=NULL,statComp=TRUE,...)
}
combo <- function(df=d,...) {
  meddecide::decisioncombine(data=df,gold="Ref",goldPositive="Positive",
                             test1="A",test1Positive="Positive",
                             test2="B",test2Positive="Positive",test3Positive=NULL,...)
}
calc <- function(...) meddecide::decisioncalculator(TP=18L,FP=6L,FN=2L,TN=34L,...)
# Independent calculations before first call. A is 18/20 sensitive, 34/40 specific,
# B is 12/20 sensitive, 38/40 specific. Asymmetric code levels. At 10% prevalence
# on 200 individuals A would give TP=18, FP=27, FN=2 and TN=153.
a_truth <- function(prior=FALSE) c(18/20,34/40,52/60,if(prior)18/45 else 18/24,
                                   if(prior)153/155 else 34/36, 6,2/17)
# Relative to B, A is correct on 7 + 1 discordant, B on 1 + 5 discordant.
diff_truth <- c(6/20, -4/40, 2/60)
p_mid <- function(k,n) (2*sum(choose(n,0:(k-1)))+choose(n,k))/2^n
diff_p <- c(p_mid(1,8),p_mid(1,6),p_mid(6,14))
# Serial AND: 11 TP, 1 FP, 9 FN, 39 TN. Parallel OR: 19 TP, 7 FP, 1 FN, 33 TN.
# For independent 1000 cohort at prevalence .20, serial AND finds 108 of 200
# with 6 FP, parallel OR finds 192 of 200 with 154 FP. A sends 300 to confirmation.
seq_truth <- rbind(serial_positive=c(108,6,92,794,300),
                   serial_negative=c(192,154,8,646,700),
                   parallel=c(192,154,8,646,1000))
# In the paired cohort, after standardizing prevalence to 20%, each subject
# with negative reference counts twice as much as a positive one.
co_prob_dep <- c(19/33, 7/17, 1/3, 11/13, 1/67)
co_prob_ind <- c(192/346,72/186,12/46,108/114,8/654)
# Relative tolerance for deterministic comparisons, exact text and indicator checks.
checks <- list()
test <- function(claim, actual, expected, grade="EXEC-IND") {
  actual <- tryCatch(force(actual), error=function(e) paste("ERROR", conditionMessage(e)))
  fmt <- function(x) paste(base::format(x, digits=17, trim=TRUE), collapse=" ")
  num <- is.numeric(actual) && is.numeric(expected) && length(actual)==length(expected) &&
    all(is.finite(actual)) && all(is.finite(expected))
  err <- if (num) max(abs(actual - expected)) else NA_real_
  pass <- if (num) all(abs(actual-expected)<=1e-8*ifelse(expected==0,1,abs(expected))) else
    identical(unname(actual),unname(expected))
  checks[[length(checks)+1L]] <<- data.frame(claim, grade, observed=fmt(actual),
    expected=fmt(expected), max_abs_diff=err, result=if (pass) "PASS" else "FAIL")
}
extract <- function(tb, cols) as.numeric(unlist(tb[,cols,drop=FALSE],use.names=FALSE))
metrics <- c("Sens","Spec","AccurT","PPV","NPV","LRP","LRN")
for (prior in c(FALSE,TRUE)) {
  obs <- dec(ci=TRUE,pp=prior,pprob=.10)
  cal <- calc(ci=TRUE,pp=prior,pprob=.10)
  cmp <- compare(ci=TRUE,pp=prior,pprob=.10)
  label <- if (prior) "target prevalence 10%" else "observed prevalence"
  test(paste("decision rates",label),extract(obs$ratioTable$asDF,metrics),a_truth(prior))
  test(paste("decisioncalculator rates",label),extract(cal$ratioTable$asDF,metrics),a_truth(prior))
  cm <- cmp$comparisonTable$asDF
  test(paste("decisioncompare A",label),extract(cm[cm$test=="A",],metrics),a_truth(prior))
  test(paste("decisioncalculator F1",label),cal$advancedMetricsTable$asDF$f1Score,
       if (prior) 36/65 else 36/44)
  test(paste("decisioncalculator MCC",label),cal$advancedMetricsTable$asDF$mcc,
       cor(as.numeric(d$Ref=="Positive"),as.numeric(d$A=="Positive")))
  test(paste("decisioncalculator disease after negative",label),
       cal$ratioTable$asDF$PostTestProbNeg, if (prior) 2/155 else 2/36)
}
# Equal-tail exact 95% interval by inverting binomial tails on 18 successes out of 20.
limits <- c(uniroot(function(p) pbinom(17,20,p,lower.tail=FALSE)-.025,c(0,1),tol=1e-12)$root,
            uniroot(function(p) pbinom(18,20,p)-.025,c(0,1),tol=1e-12)$root)
for (nm in c("decision","decisioncalculator","decisioncompare")) {
  tb <- switch(nm,decision=obs$epirTable_ratio$asDF,
               decisioncalculator=cal$epirTable_ratio$asDF,decisioncompare=cmp$epirTable1$asDF)
  test(paste(nm,"sensitivity exact CI"),
       extract(tb[tb$statsnames %in% c("Sensitivity", "Test sensitivity"),],c("lower","upper")),limits)
}
ct <- dec(referenceType="method",ci=TRUE)$comparatorMetrics$asDF
test("decision PPA/NPA/OPA and reverse and symmetric agreements",ct$estimate,
     c(18/20,34/40,52/60,18/24,34/36,36/44,68/76))
dt <- cmp$diffTable$asDF
dt <- dt[match(c("Sensitivity","Specificity","Accuracy"),dt$metric),]
test("decisioncompare paired classes and accuracy",dt$diff,diff_truth)
test("decisioncompare paired mid-p, class and accuracy",
     c(dt$p[1:2],cmp$mcnemarTable$asDF$p),diff_p)
asym <- compare(mcnemarMethod="asymptotic")
test("decisioncompare asymptotic uncorrected",asym$mcnemarTable$asDF$p,
     2*pnorm(-abs(8-6)/sqrt(14)))
miss <- d
miss$B[1] <- NA
miss$B <- addNA(miss$B)
paired <- compare(miss)
tbl <- paired$comparisonTable$asDF
test("decisioncompare explicit missing per-test and paired N",
     c(tbl$n[match(c("A","B"),tbl$test)],paired$mcnemarTable$asDF$n),c(60,59,59))
co <- combo(showPairedComparison=TRUE)
ct <- co$combinationTable$asDF
test("decisioncombine AND empirical counts",
     extract(ct[startsWith(ct$pattern,"Serial"),],c("tp","fp","fn","tn")),c(11,1,9,39))
test("decisioncombine OR empirical counts",
     extract(ct[startsWith(ct$pattern,"Parallel"),],c("tp","fp","fn","tn")),c(19,7,1,33))
pt <- co$pairedComparisonTable$asDF
pt <- pt[match(paste0('"',c("parallel_1","parallel_2","serial_1","serial_2"),'"'),
               rownames(pt)),]
test("decisioncombine paired changes",c(pt$sensChange,pt$specChange),c(c(1,7,-7,-1)/20,c(-1,-5,5,1)/40))
test("decisioncombine explicit missing joint N",
     unique(rowSums(combo(miss)$combinationTable$asDF[,c("tp","fp","fn","tn")])),59)
for (ind in c(TRUE,FALSE)) {
  phi <- tapply(seq_len(nrow(d)),d$Ref,function(i)
    cor(as.numeric(d$A[i]=="Positive"),as.numeric(d$B[i]=="Positive")))
  co <- meddecide::cotest(indep=ind,test1_sens=.9,test1_spec=.85,test2_sens=.6,
      test2_spec=.95,prevalence=.2,cond_dep_pos=unname(phi["Positive"]),
      cond_dep_neg=unname(phi["Negative"]))$cotestResultsTable$asDF
  co <- co[match(paste0('"',c("either_pos","test1_pos","test2_pos","both_pos","both_neg"),'"'),
                 rownames(co)),]
  truth <- if (ind) co_prob_ind else co_prob_dep
  test(paste("cotest post-test probabilities, independence",ind),co$postProb,truth)
  test(paste("cotest post-test odds, independence",ind),co$orValue,truth/(1-truth))
}
for (s in rownames(seq_truth)) {
  out <- meddecide::sequentialtests(strategy=s,prevalence=.2,test1_sens=.9,test1_spec=.85,
      test2_sens=.6,test2_spec=.95,population_size=1000,test1_cost=3,test2_cost=9,
      show_cost_analysis=TRUE)
  flow <- out$population_flow_table$asDF
  true <- seq_truth[s,]
  test(paste("sequentialtests final counts",s),
       extract(flow[rownames(flow)=='"after_test2"',], c("true_pos","false_pos","false_neg","true_neg")),
       true[1:4])
  test(paste("sequentialtests total cost",s),
       out$cost_analysis_table$asDF['"total"',"total_cost"],3000+9*true[5])
  test(paste("sequentialtests PPV/NPV",s),
       extract(out$summary_table$asDF,c("combined_ppv","combined_npv")),
       c(true[1]/(true[1]+true[2]),true[4]/(true[3]+true[4])))
}
test("decisioncalculator zero true positives",
     meddecide::decisioncalculator(TP=0,FN=20,FP=1,TN=39)$ratioTable$asDF$LRP,0)
test("decisioncalculator rejects absent reference class",
     inherits(try(meddecide::decisioncalculator(TP=0,FN=0,FP=1,TN=39),silent=TRUE),"try-error"),
     TRUE,"EXEC-PROP")
test("decision unordered rows plus explicit missing levels",
     extract(dec(transform(miss[sample(nrow(miss)),], A=addNA(A)))$ratioTable$asDF,metrics),
     a_truth())
# Renaming a column must not change the 2x2, the case labels, or comparator results.
for (g in c("testVariable2","classification_group","row_id")) {
  df <- d
  names(df)[1] <- g
  fit <- dec(df,g=g,showMisclassified=TRUE)
  test(paste("decision rates with reference",g),extract(fit$ratioTable$asDF,metrics),a_truth())
  test(paste("decision TP FP FN TN with reference",g),
       fit$confusionMatrixSummary$asDF$count,c(18,6,2,34))
  test(paste("decision FP reference labels with reference",g),
       as.character(fit$falsePositiveTable$asDF$gold_value),rep("Negative",6),"EXEC-PROP")
  test(paste("decision comparator with reference",g),
       dec(df,g=g,referenceType="method")$comparatorMetrics$asDF$estimate[1:3],c(.90,.85,52/60))
}
matrix <- do.call(rbind,checks)
write.csv(matrix,"diagnostics-matrix.csv",row.names=FALSE)
print(table(matrix$grade,matrix$result))
print(sessionInfo())
if(any(matrix$result!="PASS")) quit(status=1L)
