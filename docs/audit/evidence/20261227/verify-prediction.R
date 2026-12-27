# Run in an English R session with the candidate meddecide first on .libPaths().
library(meddecide)
cat(R.version.string, " meddecide", as.character(packageVersion("meddecide")), "\n")
set.seed(2712)
x <- sample(1:9, 300, TRUE) / 10
z <- rnorm(300)
f <- sample(LETTERS[1:3], 300, TRUE)
event <- runif(300) < plogis(-2 + 2*x + 1.2*z + .9*(f == "B") - .9*(f == "C"))
d <- data.frame(x, z, y = factor(ifelse(event, "P", "N"), levels = c("P", "N")),
                site = factor(rep(letters[1:3], 100)))
rejects <- function(expr, msg) {
  error <- tryCatch({force(expr); ""}, error = conditionMessage)
  stopifnot(grepl(msg, error, fixed = TRUE))
}
# Paired DeLong from case/control placement differences, with half weight for ties.
paired_p <- function(a) {
  ranks <- function(v) {
    gap <- outer(v[a$y == "P"], v[a$y == "N"], "-")
    (gap > 0) + .5 * (gap == 0)
  }
  delta <- ranks(a$x) - ranks(a$z)
  se <- sqrt(var(rowMeans(delta))/nrow(delta) + var(colMeans(delta))/ncol(delta))
  2 * pnorm(-abs(mean(delta))/se)
}
roc <- function(a, vars, group = NULL) {
  suppressMessages(do.call(psychopdaROC, list(data = a, dependentVars = vars, classVar = "y",
    positiveClass = "P", negativeClass = "N", subGroup = group, direction = ">=",
    delongTest = TRUE, plotROC = TRUE, run = TRUE)))
}
for (n in c(120, 200, 300)) {
  a <- head(d, n)
  p <- paired_p(a)
  tab <- roc(a, c("x", "z"))$delongComparisonTable$asDF
  stopifnot(nrow(tab) == 1, abs(tab$p - p) < 1e-9, abs(tab$p_holm - p) < 1e-9)
  rejects(roc(a, c("x", "x", "z")), "Select each test variable only once")
  cat("PASS paired DeLong, Holm and duplicate rejection, n =", n, " p =", p, "\n")
}
r <- roc(d, c("x", "z"), "site")
tab <- r$delongComparisonTable$asDF
p <- vapply(split(d, d$site), paired_p, numeric(1))
stopifnot(nrow(tab) == 3, max(abs(tab$p - p), abs(tab$p_holm - p)) < 1e-9)
opt <- r$analysis$options$option("dependentVars")
opt$value <- c("x", "z", "x")
r$analysis$run(noThrow = TRUE)
stopifnot(r$analysis$errored, !nrow(r$delongComparisonTable$asDF), !nzchar(r$delongTest$content),
          !length(r$resultsTable$items), !length(r$plotROC$items))
opt$value <- c("x", "z")
suppressMessages(r$analysis$run())
stopifnot(r$analysis$complete, identical(tab, r$delongComparisonTable$asDF))
cat("PASS subgroup DeLong, clearing and recovery for three strata\n")

fit <- function(vars, pen) do.call(lassologistic, list(data = d, outcome = "y",
  outcomeLevel = "P", explanatory = vars, penalty = pen))
for (pen in c("lasso", "ridge", "elasticnet"))
  rejects(fit(c("z", "x", "z"), pen), "Select each explanatory variable only once")
rejects(fit(c("x", "x"), "lasso"), "Select each explanatory variable only once")
m <- fit(c("x", "z"), "ridge")
risk <- function() m$predictions$.__enclos_env__$private$.values[[1]]
b <- m$coefficients$asDF
manual <- plogis(drop(model.matrix(~ x + z, d)[, b$variable] %*% b$coefficient))
stopifnot(length(risk()) == nrow(d), max(abs(risk() - manual)) < 1e-9)
opt <- m$analysis$options$option("explanatory")
opt$value <- c("x", "x", "z")
m$analysis$run(noThrow = TRUE)
stopifnot(m$analysis$errored, all(is.na(risk())), !nrow(m$coefficients$asDF),
          is.null(m$cv_plot$state), !length(m$performance$notes))
opt$value <- c("x", "z")
m$analysis$run()
stopifnot(m$analysis$complete, max(abs(risk() - manual)) < 1e-9)
cat("PASS all three penalties reject duplicates, 300 ridge risks, clearing and recovery\n")

a <- data.frame(x = 1:180, y = factor(rep(letters[1:3], c(20, 50, 110))))
for (method in c("macro", "weighted")) {
  r <- enhancedROC(data = a, predictors = "x", outcome = "y", positiveClass = NULL,
    validationNegative = NULL, direction = "lower", multiClassROC = TRUE,
    multiClassStrategy = "ovr", multiClassAveraging = method)
  tab <- r$results$multiClassAverage$asDF
  # A beats everyone, B beats C only, C beats no one.
  auc <- c(1, 110/130, 0)
  stopifnot(tab$averaging_method == "x: One-vs-rest averages",
            abs(tab$macro_auc - mean(auc)) < 1e-9,
            abs(tab$weighted_auc - weighted.mean(auc, c(20, 50, 110))) < 1e-9)
}
cat("PASS one-vs-rest label and both averages under both selections\n")
