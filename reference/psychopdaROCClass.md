# Comprehensive ROC Analysis with Advanced Features

Performs sophisticated Receiver Operating Characteristic (ROC) curve
analysis with optimal cutpoint determination, multiple comparison
methods, and advanced statistical features including IDI/NRI
calculations, DeLong test, and comprehensive visualization options.

## Value

A psychopdaROCResults object containing:

- `resultsTable`: Operating characteristics at the selected cutpoint(s)

- `sensSpecTable`: Confusion matrix at the selected cutpoint (if
  requested)

- `plotROC`: ROC curve visualization

- `delongComparisonTable`: Paired DeLong test results (if requested)

- `idiTable`: IDI results with confidence intervals (if requested)

- `nriTable`: NRI results with confidence intervals (if requested)

- Additional plots and tables based on options selected

## Details

This function provides an extensive ROC analysis toolkit that goes
beyond basic ROC curve generation. Key features include:

**Core ROC Analysis:**

- AUC calculation with confidence intervals

- Multiple cutpoint optimization methods (12 different approaches)

- 16 different optimization metrics (Youden, accuracy, F1, etc.)

- Bootstrap confidence intervals

- Manual cutpoint specification

**Advanced Statistical Methods:**

- DeLong test for comparing multiple AUCs

- IDI (Integrated Discrimination Improvement) with bootstrap CI

- NRI (Net Reclassification Index) with bootstrap CI

- Partial AUC calculations

- ROC curve smoothing (multiple methods)

- Classifier performance comparison

**Visualization Options:**

- ROC curves (individual and combined)

- Sensitivity/specificity vs threshold plots

- Predictive value vs prevalence plots

- Precision-recall curves

- Dot plots showing class distributions

- Additional static ROC visualization

- Confidence bands and quantile confidence intervals

**Subgroup Analysis:**

- Stratified analysis by grouping variables

- Cost-benefit optimization with custom cost ratios

- Hospital/site comparisons

Single-AUC inference defaults to a logit transformation of the DeLong
standard error; the legacy untransformed approximation remains
selectable. Patient summaries use one prespecified mean or median per
patient for all calculations. They estimate patient-summary accuracy,
not lesion-level accuracy. Pairwise DeLong output includes raw and
Holm-adjusted p-values. IDI/NRI remain exploratory apparent estimates
with percentile intervals and no significance test. Within-cohort
meta-analysis is unavailable, including legacy overrides.

Computationally intensive options and more than 10000 selected marker
values require the Run selected analyses button. In R, pass
`run = TRUE`. Basic analysis otherwise updates automatically unless
manual mode is enabled.

## Note

This function originally developed by Lucas Friesen in the psychoPDA
module. Enhanced version with additional features added to the
ClinicoPath module.

## References

Kottas, M., Kuss, O., & Zapf, A. (2014). A modified Wald interval for
the area under the ROC curve (AUC) in diagnostic case-control studies.
BMC Medical Research Methodology, 14, 26. doi:10.1186/1471-2288-14-26.

Pepe, M. S., Janes, H., & Li, C. I. (2014). Net risk reclassification P
values: valid or misleading? JNCI, 106(4), dju041.
doi:10.1093/jnci/dju041.

DeLong, E. R., DeLong, D. M., & Clarke-Pearson, D. L. (1988). Comparing
the areas under two or more correlated receiver operating characteristic
curves: a nonparametric approach. Biometrics, 44(3), 837-845.

Pencina, M. J., D'Agostino, R. B., D'Agostino, R. B., & Vasan, R. S.
(2008). Evaluating the added predictive ability of a new marker: from
area under the ROC curve to reclassification and beyond. Statistics in
Medicine, 27(2), 157-172.

Youden, W. J. (1950). Index for rating diagnostic tests. Cancer, 3(1),
32-35.

## See also

[`cutpointr`](https://rdrr.io/pkg/cutpointr/man/cutpointr.html) for
cutpoint optimization methods
[`roc`](https://rdrr.io/pkg/pROC/man/roc.html) for ROC curve analysis

## Super classes

[`jmvcore::Analysis`](https://rdrr.io/pkg/jmvcore/man/Analysis.html) -\>
`psychopdaROCBase` -\> `psychopdaROCClass`

## Methods

### Public methods

- [`psychopdaROCClass$init()`](#method-psychopdaROCClass-init)

- [`psychopdaROCClass$asSource()`](#method-psychopdaROCClass-asSource)

- [`psychopdaROCClass$clone()`](#method-psychopdaROCClass-clone)

Inherited methods

- [`jmvcore::Analysis$.createImage()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-.createImage)
- [`jmvcore::Analysis$.createImages()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-.createImages)
- [`jmvcore::Analysis$.createPlotObject()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-.createPlotObject)
- [`jmvcore::Analysis$.getSessionTemp()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-.getSessionTemp)
- [`jmvcore::Analysis$.load()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-.load)
- [`jmvcore::Analysis$.render()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-.render)
- [`jmvcore::Analysis$.save()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-.save)
- [`jmvcore::Analysis$.savePart()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-.savePart)
- [`jmvcore::Analysis$.setCheckpoint()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-.setCheckpoint)
- [`jmvcore::Analysis$.setParent()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-.setParent)
- [`jmvcore::Analysis$.setReadDatasetHeaderSource()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-.setReadDatasetHeaderSource)
- [`jmvcore::Analysis$.setReadDatasetSource()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-.setReadDatasetSource)
- [`jmvcore::Analysis$.setResourcesPathSource()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-.setResourcesPathSource)
- [`jmvcore::Analysis$.setStatePathSource()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-.setStatePathSource)
- [`jmvcore::Analysis$addAddon()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-addAddon)
- [`jmvcore::Analysis$asProtoBuf()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-asProtoBuf)
- [`jmvcore::Analysis$check()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-check)
- [`jmvcore::Analysis$optionsChangedHandler()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-optionsChangedHandler)
- [`jmvcore::Analysis$postInit()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-postInit)
- [`jmvcore::Analysis$print()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-print)
- [`jmvcore::Analysis$readDataset()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-readDataset)
- [`jmvcore::Analysis$run()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-run)
- [`jmvcore::Analysis$serialize()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-serialize)
- [`jmvcore::Analysis$setError()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-setError)
- [`jmvcore::Analysis$setStatus()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-setStatus)
- [`jmvcore::Analysis$translate()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-translate)
- `psychopdaROCBase$initialize()`

------------------------------------------------------------------------

### `psychopdaROCClass$init()`

Initialize safely when an R caller has not selected any variables.

#### Usage

    psychopdaROCClass$init(noThrow = FALSE)

#### Arguments

- `noThrow`:

  Capture initialization errors in the analysis error state when TRUE.

------------------------------------------------------------------------

### `psychopdaROCClass$asSource()`

Generate R source code for psychopdaROC analysis

#### Usage

    psychopdaROCClass$asSource()

#### Returns

Character string with R syntax for reproducible analysis

------------------------------------------------------------------------

### `psychopdaROCClass$clone()`

The objects of this class are cloneable with this method.

#### Usage

    psychopdaROCClass$clone(deep = FALSE)

#### Arguments

- `deep`:

  Whether to make a deep clone.

## Examples

``` r
# Two synthetic marker scores per patient, with higher scores indicating disease.
set.seed(42)
disease <- rep(c(0, 1), each = 60)
patients <- data.frame(
  id = seq_along(disease),
  status = factor(disease, labels = c("Absent", "Present")),
  marker_a = stats::rnorm(120, mean = disease),
  marker_b = stats::rnorm(120, mean = 0.7 * disease)
)

# Inspect a prespecified cutoff and its confusion matrix.
fixed <- psychopdaROC(
  data = patients, patientID = "id", dependentVars = "marker_a",
  classVar = "status", positiveClass = "Present", negativeClass = "Absent",
  direction = ">=", method = "oc_manual", specifyCutScore = "0.5",
  sensSpecTable = TRUE, run = TRUE
)
fixed$resultsTable[[1]]$asDF
#>              cutpoint sensitivity specificity       ppv       npv youden
#> "cutpoint_1"      0.5   0.7166667   0.6833333 0.6935484 0.7068966    0.4
#>                    AUC metricValue
#> "cutpoint_1" 0.7736111          NA
fixed$sensSpecTable[[1]]$asDF
#>         cutpoint           decision pos neg
#> "1_pos"      0.5 Positive (Present)  43  19
#> "1_neg"      0.5  Negative (Absent)  17  41

# Compare paired AUCs and overlay curves. Youden cutoffs are exploratory.
paired <- psychopdaROC(
  data = patients, patientID = "id", dependentVars = c("marker_a", "marker_b"),
  classVar = "status", positiveClass = "Present", negativeClass = "Absent",
  method = "maximize_metric", metric = "youden", delongTest = TRUE,
  plotROC = TRUE, combinePlots = TRUE, run = TRUE
)
#> Multiple optimal cutpoints found, applying break_ties.
paired$aucSummaryTable$asDF
#>            variable       auc  ci_lower  ci_upper            p
#> "marker_a" marker_a 0.7736111 0.6807902 0.8455640 3.238560e-07
#> "marker_b" marker_b 0.7150000 0.6149400 0.7976161 6.569965e-05
paired$delongComparisonTable$asDF
#>                           comparison   auc_diff    ci_lower  ci_upper         z
#> "pair_1_2" "marker_a" vs. "marker_b" 0.05861111 -0.07275025 0.1899725 0.8745012
#>                    p    p_holm correlation
#> "pair_1_2" 0.3818454 0.3818454  -0.1295173
paired$plotROC[[1]]

```
