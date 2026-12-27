# LANG=en_US.UTF-8 Rscript --vanilla agreement.R /path/to/installed/R/library
# Synthetic case data. Assesses specific claims from the public wrappers.
args <- commandArgs(trailingOnly = TRUE)
if (length(args)) .libPaths(c(args[1L], .libPaths()))
suppressPackageStartupMessages(library(meddecide))
set.seed(20261226)
options(digits = 15)
out <- list()
check <- function(test, got, want, grade = "EXEC-IND", tol = 1e-8) {
  eq <- if (is.numeric(want)) {
    length(got) == length(want) && all(is.finite(got)) &&
      all(abs(got - want) <= tol * ifelse(want == 0, 1, abs(want)))
  } else identical(unname(got), unname(want))
  fmt <- function(x) paste(base::format(x, digits = 16), collapse = ",")
  out[[length(out) + 1L]] <<- data.frame(
    test, grade, observed = fmt(got), expected = fmt(want),
    diff = if (is.numeric(want) && length(got) == length(want)) max(abs(got - want)) else NA,
    tol, status = if (isTRUE(eq)) "PASS" else "FAIL")
}
prop <- function(test, got, want = TRUE) check(test, got, want, "EXEC-PROP")
refused <- function(x) tryCatch({ force(x); FALSE }, error = function(e) {
  message(conditionMessage(e))
  TRUE
})
# Agreement between two raters in independent complete cases. Missing levels excluded.
# table = 34, 7, 3, 16. Null z from centered binary correlation * sqrt(N).
d <- data.frame(A = addNA(factor(c(rep(0:1, c(41, 19)), NA))),
                B = factor(c(rep(c(0,1,0,1), c(34,7,3,16)), 0), levels = c(1,0)))
po <- 50/60
pe <- (41 * 37 + 19 * 23)/60^2
k <- (po-pe)/(1-pe)
z <- sqrt(60) * (34*16-7*3) / sqrt(41*19*37*23)
a <- agreement(d, vars=c("A", "B"))$irrtable$asDF
check("Cohen N agreement kappa z p", unlist(a[c("subjects","peragree","kappa","z","p")]),
      c(60, 100*po, k, z, 2*pnorm(-abs(z))))
perm <- agreement(d[sample(nrow(d)),], vars=c("B","A"))$irrtable$asDF
prop("Cohen row and rater order", perm$kappa, a$kappa)
a0 <- data.frame(A=factor(rep(1,8)), B=factor(rep(1,8)))
prop("Constant ratings no kappa", is.na(agreement(a0,vars=c("A","B"))$irrtable$asDF$kappa))
# 49/100 matches with balanced margins. A small negative estimate alone cannot
# establish systematic disagreement; H0 z = -0.02 * sqrt(200), CI includes 0.
weak <- data.frame(A=factor(rep(0:1,each=100)),
                   B=factor(rep(c(0,1,0,1),c(49,51,51,49))))
w <- agreement(weak, vars=c("A","B"),showSummary=TRUE)
print(w$irrtable$asDF)
prop("Do not infer systematic disagreement from sign alone",
     !grepl("their disagreements are systematic",w$summary$content,fixed=TRUE))
# Linear weighted kappa is 1 - observed mean absolute grade difference divided
# by the mean over independent draws from each rater's empirical grades.
ord <- function(z) ordered(rep(z,c(40,10,10,20,20)), levels=LETTERS[1:4])
wd <- data.frame(A=ord(c("A","C","D","C","D")), B=ord(c("A","C","D","D","C")))
wk <- function(x,y) 1 - mean(abs(x-y))/mean(abs(outer(x,y,"-")))
full <- wk(as.integer(wd$A),as.integer(wd$B))
collapsed <- wk(as.integer(droplevels(wd$A)),as.integer(droplevels(wd$B)))
weighted <- agreement(wd, vars=c("A","B"), wght="equal",kappaCIMethod="fisherz")$irrtable
check("Observed grade weights", weighted$asDF$kappa, collapsed)
cat("Full ordinal scale =", full, "vs collapsed =",collapsed,"\n")
cat(weighted$notes$weight_scale$note, "\n", weighted$notes$ci_method$note,"\n")
prop("Do not assign misleading direction to scale collapse",
     !grepl("Expect a slightly higher",weighted$notes$weight_scale$note,fixed=TRUE) ||
     collapsed > full)
# Fleiss agreement from independent within-case pair counts and pooled margins.
P <- expand.grid(A=0:1,B=0:1,C=0:1)
n <- c(22,2,3,1,2,3,1,16)
panel <- as.data.frame(lapply(P[rep(1:8,n),],factor))
p <- sum(n * rowSums(P))/(3*sum(n))
obs <- (sum(n[c(1,8)])*3 + sum(n[2:7])) / (3*sum(n))
main <- agreement(panel,vars=c("A","B","C"))$irrtable$asDF
check("Fleiss all ratings and complete unanimity",
      c(main$kappa,main$peragree),c(1-(1-obs)/(2*p*(1-p)),100*sum(n[c(1,8)])/sum(n)))
# 120 complete cases rated 100,010,001, then 480 single negative readings.
# Observed pairwise agreement = 1/3. Mean per-case positive fraction 1/15
# over all cases. The generalized coefficient can fall outside [-1,1] when
# its chance term uses different cases. Any shown interval must be coherent.
rare <- data.frame(A=factor(c(rep(c(1,0,0),40),rep(0,480))),
                   B=factor(c(rep(c(0,1,0),40),rep(NA,480))),
                   C=factor(c(rep(c(0,0,1),40),rep(NA,480))))
bad <- agreement(rare,vars=c("A","B","C"),showSummary=TRUE)
b <- bad$irrtable$asDF
print(b)
cat("Mixed-coverage estimator from marginals =",1-(1-1/3)/(2*(1/15)*(14/15)),"\n")
cat(grep("put that range",strsplit(bad$summary$content,"\n")[[1]],value=TRUE),"\n")
prop("Fleiss mixed coverage coherent interval", all(is.na(c(b$ci_lower,b$ci_upper))) ||
       (b$ci_lower <= b$kappa && b$kappa <= b$ci_upper))
# No gold standard. Each row is an independent case. Generate exact population
# counts of all binary patterns for a 2-class conditionally-independent model.
pi1 <- .4
s <- c(.8,.9,.7)
t <- c(.9,.8,.8)
prob <- function(v) apply(P,1,function(x) prod(ifelse(x==1,v,1-v)))
counts <- 5000*(pi1*prob(s)+(1-pi1)*prob(1-t))
stopifnot(max(abs(counts-round(counts))) < 1e-8)
cases <- P[rep(1:8,round(counts)),]
input <- as.data.frame(lapply(cases, factor))
gold <- function(x,m) nogoldstandard(x, test1="A",test1Positive="1",test2="B",
  test2Positive="1", test3="C",test3Positive="1",test4Positive=NULL,test5Positive=NULL,
  method=m,seed=42)
latent <- gold(input,"latent_class")
lm <- latent$test_metrics$asDF
check("Latent class mass and six response rates",
      c(latent$prevalence$asDF$estimate,lm$sensitivity,lm$specificity),
      c(pi1,s,t),tol=1e-6)
check("Latent predictive values",c(lm$ppv,lm$npv),
      c(pi1*s/colMeans(cases),(1-pi1)*t/(1-colMeans(cases))),tol=1e-6)
for (m in c("composite","any_positive","all_positive")) {
  rule <- rowSums(cases) >= switch(m,composite=2,any_positive=1,all_positive=3)
  g <- gold(input,m)
  check(paste("Rule prevalence",m),g$prevalence$asDF$estimate,mean(rule))
  gm <- g$test_metrics$asDF
  if (m != "all_positive") {
    check(paste("Rule positive rate and NPV",m), c(gm$sensitivity,gm$npv),
          c(colMeans(cases[rule,]),sapply(cases,function(v)mean(!rule[v==0]))))
  } else prop("Suppress circular positive rates", all(is.na(c(gm$sensitivity,gm$npv))))
  if (m != "any_positive") {
    check(paste("Rule negative rate and PPV",m), c(gm$specificity,gm$ppv),
          c(1-colMeans(cases[!rule,]),sapply(cases,function(v)mean(rule[v==1]))))
  } else prop("Suppress circular negative rates", all(is.na(c(gm$specificity,gm$ppv))))
}
prop("No two-test latent class fit", refused(nogoldstandard(input,
  test1="A",test1Positive="1",test2="B",test2Positive="1",
  test3Positive=NULL,test4Positive=NULL,test5Positive=NULL,method="latent_class")))
# For two raters with equally prevalent binary categories, agreement is a
# Bernoulli event of probability (1+k)/2. Pearson divergence reduces to
# (k-r)^2 / (1-r^2) at candidate r. Use this to invert the two CI calculators.
firstnumber <- function(r) {
  line <- gsub(",","",r$text1$content)
  as.numeric(regmatches(line,regexpr("[0-9]+",line)))
}
for (alpha in c(.05,.10)) {
  ka <- .6
  lo <- .4
  hi <- .74
  div <- function(r) (ka-r)^2/(1-r^2)
  for (side in c("one_sided","two_sided")) {
    expected <- if (side == "one_sided") qnorm(1-alpha)^2/div(lo) else
      qnorm(1-alpha/2)^2/min(div(lo),div(hi))
    result <- kappaSizeCI(props="0.5",alpha=alpha,citype=side,kappa0=ka,kappaL=lo,kappaU=hi)
    check(paste("CI N",side,alpha),firstnumber(result),ceiling(expected))
  }
  fixed <- kappaSizeFixedN(props="0.5",alpha=alpha,n=135,kappa0=ka)
  # Solve (ka-r)^2 = c(1-r^2) analytically.
  cc <- qnorm(1-alpha)^2/135
  bound <- (ka-sqrt(cc*(1+cc-ka^2)))/(1+cc)
  shown <- as.numeric(sub(".*kappa of ([0-9.]+)\\..*","\\1",fixed$text1$content))
  check(paste("Fixed N lower limit",alpha),shown,floor(bound*1000)/1000)
  # Power of two-sided displaced standard normal, by integer enumeration.
  zz <- qnorm(1-alpha/2)
  shift <- sqrt((1:1000)*div(lo))
  pw <- pnorm(shift-zz)+pnorm(-zz-shift)
  expected <- which(pw>=.8)[1]
  power <- kappaSizePower(props="0.5",alpha=alpha,kappa0=lo,kappa1=ka,power=.8)
  check(paste("Power N",alpha),firstnumber(power),expected)
}
prop("Reject reversed confidence limits",refused(kappaSizeCI(kappaL=.7,kappa0=.6)))
prop("Reject incoherent margins",refused(kappaSizeFixedN(props="0.3,0.9")))
prop("Reject power below alpha",refused(kappaSizePower(power=.04,alpha=.05)))
df <- do.call(rbind,out)
write.csv(df, "agreement-matrix.csv", row.names = FALSE)
print(df,row.names=FALSE)
print(table(df$grade,df$status))
print(sessionInfo())
if (any(df$status=="FAIL")) quit(status=1L)
