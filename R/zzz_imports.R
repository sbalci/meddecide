# Hand-maintained (the module updater never writes or deletes this file): @importFrom tags to satisfy R CMD check
# 'Namespaces in Imports field not imported from' NOTE for pkg::-used packages.
# library-audit 2026-09-16 meddecide [LOW] DONE: a tag here never stands in for a use; ggraph, igraph and
#   Matrix (and glue, htmlTable) had no caller and left Imports with their tags; tibble followed on
#   2026-10-17 (its rownames_to_column call was gone, and no meddecide analysis, parked ones included, uses it)
# library-audit 2026-09-16 meddecide [LOW] DONE: the five agreement tags below came back with
#   `agreement` (it was briefly menuGroup meddecideT). Removing a tag while an analysis is
#   parked in JamoviTest ships a module whose analysis cannot resolve its own calls.
#   `psych` has no tag on purpose: every psych:: in agreement.b.R is a comment or a
#   user-facing string saying the result agrees with psych::cohen.kappa, not a call.
#' @importFrom DescTools CCC
# fANCOVA (1.1.8): psychopdaROC's LOESS cutpoint methods reach it only through cutpointr (which
#   merely Suggests it) behind requireNamespace(); the tag marks that real runtime use.
#' @importFrom fANCOVA loess.as
#' @importFrom glmnet cv.glmnet
#' @importFrom graphics par
#' @importFrom grDevices colorRampPalette
#' @importFrom grid arrow
#' @importFrom irr kappa2
#' @importFrom irrCAC gwet.ac1.raw
#' @importFrom kappaSize PowerBinary
#' @importFrom lme4 lmer
#' @importFrom lmerTest as_lmerModLmerTest
#' @importFrom poLCA poLCA
#' @importFrom tools toTitleCase
#' @importFrom vcd Kappa
#' @importFrom withr local_seed
NULL
