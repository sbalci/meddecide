# LANG=en_US.UTF-8 Rscript --vanilla prediction.R /path/to/installed/R/library
# Reproducible checks of meddecide public wrappers. Only synthetic independent rows.
args <- commandArgs(trailingOnly = TRUE)
if (length(args)) .libPaths(c(args[1L], .libPaths()))
suppressPackageStartupMessages(library(meddecide))
options(digits = 17)
set.seed(17612)
out <- list()
check <- function(test, got, expected, grade = "EXEC-IND", tol = 1e-8) {
  num <- is.numeric(expected)
  ok <- if (num) length(got) == length(expected) && all(is.finite(got)) &&
    all(abs(got - expected) <= tol * ifelse(expected == 0, 1, abs(expected))) else
    identical(unname(got), unname(expected))
  fmt <- function(x) paste(base::format(x, digits = 17), collapse = ",")
  out[[length(out) + 1L]] <<- data.frame(test, grade, observed = fmt(got),
    expected = fmt(expected), diff = if (num && length(got) == length(expected))
      max(abs(got - expected)) else NA, tol = if (num) tol else NA,
    status = if (isTRUE(ok)) "PASS" else "FAIL")
}
prop <- function(test, got, expected = TRUE) check(test, got, expected, "EXEC-PROP")
guard <- function(expr, pattern) {
  tryCatch({force(expr); FALSE}, error = function(e) {
    message(conditionMessage(e))
    grepl(pattern, conditionMessage(e), ignore.case = TRUE)
  })
}
# Pair counting with half-credit ties, Vickers et al. 2019 DOI 10.1186/s41512-019-0064-7.
auc <- function(x, y) {
  delta <- outer(x[y], x[!y], "-")
  mean((delta > 0) + .5 * (delta == 0))
}
x <- sample(1:9, 180, replace = TRUE) / 10
z <- rnorm(180)
event <- runif(180) < plogis(-2.1 + 3 * x + z)
y <- factor(ifelse(event, "P", "N"), levels = c("P", "N"))
d <- data.frame(y, x, z, id = seq_along(y))
a <- auc(x, event)
cuts <- c(.2, .4, .7)
at <- function(t) {
  flag <- x >= t
  c(tp = sum(event & flag), fp = sum(!event & flag),
    tn = sum(!event & !flag), fn = sum(event & !flag))
}
counts <- t(vapply(cuts, at, at(.2)))
nb <- function(t) {
  chosen <- x >= t
  mean(ifelse(chosen, ifelse(event, 1, -t / (1 - t)), 0))
}
net <- vapply(cuts, nb, numeric(1))
all_nb <- (mean(event) - cuts) / (1 - cuts)
# psychopdaROC and enhancedROC both describe the same direction-specific empirical estimand.
psych <- function(dat, dir = ">=", ...) meddecide::psychopdaROC(data = dat, classVar = "y",
  positiveClass = "P", negativeClass = "N", dependentVars = "x", run = TRUE, direction = dir, ...)
enh <- function(dat, dir = "higher", ...) meddecide::enhancedROC(data = dat, outcome = "y",
  positiveClass = "P", predictors = "x", validationNegative = "N", direction = dir, ...)$results
p <- psych(d)
check("Advanced ROC tied AUC", p$aucSummaryTable$asDF$auc, a)
check("Advanced ROC inverse AUC", psych(d, "<=")$aucSummaryTable$asDF$auc, 1 - a)
e <- enh(d, predictionScale = "probability", calibrationAnalysis = TRUE, brierScore = TRUE,
  calibrationMetrics = TRUE, hosmerLemeshow = TRUE, clinicalImpact = TRUE,
  decisionImpactTable = TRUE, impactCutoffs = ".2,.4,.7", utilityThreshold = .2,
  clinicalUtilityCurve = TRUE)
check("Clinical ROC tied AUC", e$aucSummary$asDF$auc, a)
check("Clinical ROC inverse AUC", enh(d, "lower")$aucSummary$asDF$auc, 1 - a)
check("Clinical ROC Brier", e$calibrationSummary$asDF$brier_score, mean((x - event)^2))
citl <- uniroot(function(b) mean(plogis(qlogis(x) + b)) - mean(event),
  c(-20, 20), tol = 1e-11)$root
check("Calibration in large", e$calibrationSummary$asDF$calibration_in_large, citl, tol = 1e-6)
grid <- e$clinicalUtilityPlot$state$curves$grid
check("Clinical ROC DCA plot", grid$NetBenefit[match(cuts, grid$Threshold)], net)
w <- e$screeningWorkload$asDF
for (v in colnames(counts)) check(paste("Workload", v), w[[v]], counts[, v])
check("Fixed utility vs score cutoff", w$net_benefit,
      (counts[,"tp"] - counts[,"fp"] / 4) / nrow(d))
pred <- enh(d, validationPanel = TRUE, predictionScale = "probability",
            modelVersion = "1", patientID = "id")$frozenMetrics$asDF
check("Frozen AUC", pred$estimate[pred$metric == "AUC"], a)
check("Frozen Brier", pred$estimate[pred$metric == "Brier score"], mean((x - event)^2))
# Standalone DCA uses the threshold as both risk cutoff and threshold odds parameter.
dca <- function(dat, ...) meddecide::decisioncurve(data = dat, outcome = "y",
  outcomePositive = "P", models = "x", selectedThresholds = ".2,.4,.7", ...)
b <- dca(d, decisionRulePositive = NULL, calculateClinicalImpact = TRUE,
         showDecisionConsequences = TRUE, populationSize = 2000)
check("DCA all", b$resultsTable$asDF$treat_all, all_nb)
check("DCA none", b$resultsTable$asDF$treat_none, rep(0, 3))
check("DCA model", b$resultsTable$asDF$model_x, net)
check("DCA projection", b$clinicalImpactTable$asDF$true_positives_per_100,
      2000 * counts[, "tp"] / nrow(d))
check("DCA net interventions avoided", b$clinicalImpactTable$asDF$interventions_avoided,
      2000 * (net - all_nb) * (1 - cuts) / cuts)
check("DCA exact thresholds", b$decisionConsequencesTable$asDF$false_positive, counts[, "fp"])
bad <- d
bad$x[3] <- 1.1
prop("DCA invalid probability", guard(dca(bad, decisionRulePositive = NULL), "probab|0 and 1"))
# LASSO on a filtered sheet with a missing predictor. Check saved predictions against
# coefficients, then recompute discrimination and squared loss using complete rows only.
lf <- d[-c(1, 7, 11, 16), ]
lf$x[10] <- NA
lasso <- function(dat, lam) meddecide::lassologistic(data = dat, outcome = "y", outcomeLevel = "P",
  explanatory = c("x", "z"), lambda = lam, showModelComparison = TRUE, patientID = "id")
for (lam in c("lambda.min", "lambda.1se")) {
  ll <- lasso(lf, lam)
  cf <- ll$coefficients$asDF
  beta <- setNames(cf$coefficient, cf$variable)
  mat <- cbind("(Intercept)" = 1, x = lf$x, z = lf$z)
  fit <- drop(plogis(mat[, names(beta), drop = FALSE] %*% beta))
  keep <- complete.cases(lf)
  y0 <- lf$y[keep] == "P"
  pr <- ll$predictions$.__enclos_env__$private
  mm <- ll$modelComparison$asDF
  pen <- grepl("penalized", mm$model_type, fixed = TRUE)
  prop(paste(lam, "row IDs"), pr$.rowNums, as.integer(rownames(lf)))
  prop(paste(lam, "excluded rows"), is.na(pr$.values[[1]]), !keep)
  prop(paste(lam, "probabilities"), max(abs(pr$.values[[1]][keep] - fit[keep])), 0)
  check(paste(lam, "Brier"), mm$brier[pen], mean((fit[keep] - y0)^2))
  check(paste(lam, "AUC"), mm$auc[pen], auc(fit[keep], y0))
  check(paste(lam, "plot AUC"), ll$roc_plot$state$auc, auc(fit[keep], y0))
}
lf$id[2] <- lf$id[1]
prop("LASSO duplicated patient", guard(lasso(lf, "lambda.min"), "repeated patient"))
# Competing defaults. Symmetric event locations give zero score slope, hence all 41
# estimated risks exceed 5%. Identical actions must tie, regardless of roundoff.
dt <- data.frame(y = factor(ifelse(1:41 %in% round(seq(1, 41, length.out = 14)), "P", "N")),
                 x = 1:41)
stopifnot(mean(dt$x[dt$y == "P"]) == mean(dt$x), 14/41 > .05)
u <- psych(dt, clinicalUtilityAnalysis = TRUE, treatmentThresholdMin = .05,
           treatmentThresholdMax = .05)
ut <- u$clinicalUtilityTable$asDF
dc <- u$decisionCurveTable$asDF
print(ut)
print(dc)
check("Advanced ROC all treated NB", ut$net_benefit, (14 - 27/19) / 41)
check("Advanced ROC treat all NB", ut$treat_all_benefit, (14 - 27/19) / 41)
prop("Advanced ROC no superiority summary", !grepl("exceeds both", ut$clinical_utility))
prop("Advanced ROC no superiority grid", !startsWith(dc$clinical_value, "Beneficial"))
# R API adverse cases. Identical source columns must not be accepted as independent scores.
leak <- data.frame(y = as.integer(event), x)
prop("DCA refuses outcome as rule", guard({
  r <- meddecide::decisioncurve(data = leak, outcome = "y", outcomePositive = "1", models = "x",
    clinicalDecisionRule = TRUE, decisionRuleVar = "y", decisionRulePositive = "1")
  print(r$resultsTable$asDF)
}, "outcome|reference"))
prop("Frozen ROC refuses outcome as predictor", guard({
  r <- meddecide::enhancedROC(data = leak, outcome = "y", positiveClass = "1",
    predictors = "y", validationNegative = "0", predictionScale = "probability",
    validationPanel = TRUE, modelVersion = "v1")
  print(r$results$frozenMetrics$asDF)
}, "outcome|reference"))
results <- do.call(rbind, out)
write.csv(results, "prediction-matrix.csv", row.names = FALSE)
print(results[c("test", "grade", "diff", "status")], row.names = FALSE)
print(table(results$grade, results$status))
print(sessionInfo())
if (any(results$status == "FAIL")) quit(status = 1)
