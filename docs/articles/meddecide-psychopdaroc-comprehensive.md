# Advanced ROC Analysis (psychopdaROC) - Comprehensive Guide

## Advanced ROC Analysis (psychopdaROC)

### Overview

The **psychopdaROC** module provides advanced Receiver Operating
Characteristic (ROC) curve analysis with optimal cutpoint determination
using the `cutpointr` framework. It supports alternative cutpoint
methods and metrics, subgroup analysis, pooling AUC across independent
cohorts (fixed-effect and DerSimonian–Laird random-effects models with
heterogeneity statistics and forest plots), DeLong’s test for comparing
ROC curves, IDI/NRI reclassification indices, effect size and power
analysis, bootstrap ROC with prior weighting, clinical utility analysis,
and fixed sensitivity/specificity analysis.

### Start with the bundled example

In jamovi, choose **meddecide \> ROC \> Advanced ROC Analysis**. Select
a numeric marker, a binary reference outcome and both class labels. Keep
the outcome out of the test variables. Set the direction from the
meaning of the marker. Click **Run selected analyses** after changing
options. Intensive analyses and selections above 10,000 marker values
require this step even if `manualRun` is off.

In R, pass column names as strings and use `run = TRUE`. Start with the
20-row CSV installed with meddecide. Suppose the rule was specified
before seeing the data and classifies a score of 0.40 or higher as
positive.

\
[`library`](https://rdrr.io/r/base/library.html)`(`[`meddecide`](https://github.com/sbalci/ClinicoPathJamoviModule/)`)`\
`example_data`` ``<-`` `[`read.csv`](https://rdrr.io/r/utils/read.table.html)`(`[`system.file`](https://rdrr.io/r/base/system.file.html)`(``"extdata"``, ``"roc_example.csv"``, package ``=`` ``"meddecide"``)``)`\
\
`manual`` ``<-`` `[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  data ``=`` ``example_data``,`\
`  dependentVars ``=`` ``"value"``,`\
`  classVar ``=`` ``"class"``,`\
`  positiveClass ``=`` ``"pos"``,`\
`  negativeClass ``=`` ``"neg"``,`\
`  direction ``=`` ``">="``,`\
`  method ``=`` ``"oc_manual"``,`\
`  specifyCutScore ``=`` ``"0.4"``,`\
`  sensSpecTable ``=`` ``TRUE``,`\
`  run ``=`` ``TRUE`\
`)`\
`manual``$``resultsTable``[[``1``]``]``$``asDF`\
`#>              cutpoint sensitivity specificity ppv npv youden  AUC metricValue`\
`#> "cutpoint_1"      0.4         0.8         0.8 0.8 0.8    0.6 0.88          NA`\
`manual``$``sensSpecTable``[[``1``]``]``$``asDF`\
`#>         cutpoint       decision pos neg`\
`#> "1_pos"      0.4 Positive (pos)   8   2`\
`#> "1_neg"      0.4 Negative (neg)   2   8`

The rule detects 8 of 10 positives and correctly classifies 8 of 10
negatives. The [short ROC
tutorial](https://www.serdarbalci.com/meddecide/articles/03-roc-analysis.md)
uses the same data to compare Youden’s index and a sensitivity target.
The sample AUC stays at 0.88 while the numbers of false positives and
false negatives change.

#### Independent observations and repeated measurements

With the default `analysisUnit = "rows"`, each row must be independent.
Supply `patientID` to check for repeated IDs. For repeated readings,
choose `"patientMean"` or `"patientMedian"` in advance if the patient
summary is the intended test. Each patient must have a consistent
outcome and group. The analysis summarizes available scores per marker
and excludes patients with no score for that marker. The accuracy
estimate then applies to that summary. Individual lesion or visit
accuracy requires a design that handles clustering.

#### Compare two saved jamovi analyses

Open **Cardiac Biomarker ROC** under **File \> Open \> Data Library \>
meddecide** for a saved comparison. In the two Advanced ROC analyses,
inspect **Cutpoint Optimization \> Cutpoint method**. Maximizing the
empirical Youden index uses the observed sensitivity and specificity at
candidate cuts. The LOESS method smooths the objective before choosing a
cutoff. Compare the selected cutoffs and their operating
characteristics. The empirical ROC AUC describes the marker’s ranking
over all cutoffs and does not depend on this choice. The selected
cutoffs and their apparent performance come from the teaching data. For
troponin, the saved cutoffs are 2.14 and 1.95, respectively. Both
analyses give an AUC of about 0.896. Both detect 39 of 55 positives. The
empirical cutoff yields 11 false positives among 125 negatives, compared
with 19 for the LOESS cutoff. These synthetic results illustrate the
choice of method. They do not establish a diagnostic threshold.

------------------------------------------------------------------------

### Datasets Used in This Guide

The first example and the hospital pooling example in Section 15 run
with the installed package alone. The optional exercises use synthetic
CSV files from [ClinicoPath’s data-raw/non-rda
folder](https://github.com/sbalci/ClinicoPathJamoviModule/tree/master/data-raw/non-rda).
To run them interactively, set `data_path` to your local copy of that
folder and run the chunks in order. Later exercises reuse data frames
loaded earlier.

\
`data_path`` ``<-`` `[`file.path`](https://rdrr.io/r/base/file.path.html)`(``"path"``, ``"to"``, ``"ClinicoPathJamoviModule"``, ``"data-raw"``, ``"non-rda"``)`

To render the optional exercises, set the environment variable
`MEDDECIDE_VIGNETTE_DATA` to that folder’s absolute path before
knitting. Otherwise those exercises show code only. Small resampling
counts keep the examples quick. Increase them and check stability for
research. Check warnings and procedure notes before interpreting
estimates.

The counts below describe the supplied files before marker-specific
exclusions. The sample fractions need not match the intended population.

| Dataset | Rows | Negative / positive | Positive / known outcomes | Key Features | Primary Use |
|----|----|----|----|----|----|
| `psychopdaROC_test` | 200 | `Healthy` / `Disease` | 71 / 200 | 1 biomarker, age, sex | Basic single-marker testing |
| `psychopdaROC_screening` | 250 | `No_Cancer` / `Cancer` | 33 / 250 | PSA, CA125 | Cancer screening |
| `psychopdaROC_cardiac` | 180 | `No_MI` / `MI` | 55 / 180 | Troponin, creatinine, BNP | Cardiac biomarkers |
| `psychopdaROC_multibiomarker` | 220 | `Negative` / `Positive` | 73 / 220 | 3 markers + combined score | Multi-marker comparison |
| `psychopdaROC_subgroup` | 200 | `Healthy` / `Disease` | 57 / 200 | test_score, age_group, sex | Subgroup analysis |
| `psychopdaROC_perfect` | 100 | `Negative` / `Positive` | 44 / 100 | Perfect separation | AUC=1.0 edge case |
| `psychopdaROC_poor` | 150 | `Control` / `Case` | 65 / 150 | No discrimination | AUC about 0.5 edge case |
| `psychopdaROC_overlap` | 190 | `Non_Diseased` / `Diseased` | 74 / 190 | Moderate overlap | AUC about 0.60 |
| `psychopdaROC_rare` | 300 | `No_Disease` / `Disease` | 13 / 300 | Single biomarker | Rare disease |
| `psychopdaROC_costbenefit` | 160 | `No_Event` / `Event` | 42 / 160 | Risk score, cost columns | Cost-benefit optimization |
| `psychopdaROC_spectrum` | 170 | `Negative` / `Positive` | 115 / 170 | Continuous marker | Disease spectrum |
| `psychopdaROC_timedep` | 140 | `No_Event` / `Event` | 39 / 140 | Baseline + follow-up | Two measurements, one outcome |
| `psychopdaROC_small` | 30 | `Negative` / `Positive` | 21 / 30 | Single marker | Small sample edge case |
| `psychopdaROC_imbalanced` | 200 | `No_Event` / `Event` | 4 / 200 | Single predictor | Extreme imbalance |
| `psychopdaROC_missing` | 150 | `Healthy` / `Disease` | 72 / 142 | 2 tests + covariate, NAs | Missing data handling |
| `psychopdaROC_constant` | 80 | `Negative` / `Positive` | 49 / 80 | Constant marker (all=50) | Zero variance edge case |
| `psychopdaROC_large` | 500 | `No_Disease` / `Disease` | 164 / 500 | 2 biomarkers, site | Large sample / subgroups |

------------------------------------------------------------------------

### 1. Basic ROC Analysis (Default Cutpoint)

The default analysis maximizes Youden’s index (`maximize_metric` with
`youden`). The default `aucInference = "logit"` uses DeLong’s standard
error with a logit transformation. The legacy `"delong"` option uses the
untransformed normal approximation. Both are large-sample methods for a
single AUC. Paired tests use ordinary paired DeLong.

#### Default single-marker ROC

\
`test_data`` ``<-`` `[`read.csv`](https://rdrr.io/r/utils/read.table.html)`(`[`file.path`](https://rdrr.io/r/base/file.path.html)`(``data_path``, ``"psychopdaROC_test.csv"``)``)`\
\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  analysisUnit ``=`` ``"rows"``,`\
`  patientID ``=`` ``"patient_id"``,`\
`  aucInference ``=`` ``"logit"``,`\
`  data ``=`` ``test_data``,`\
`  classVar ``=`` ``"disease_status"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"Healthy"``,`\
`  dependentVars ``=`` ``"biomarker"``,`\
`  refVar ``=`` ``NULL`\
`)`

#### With confusion matrix and threshold table

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  manualRun ``=`` ``TRUE``,`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``test_data``,`\
`  classVar ``=`` ``"disease_status"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"Healthy"``,`\
`  dependentVars ``=`` ``"biomarker"``,`\
`  sensSpecTable ``=`` ``TRUE``,`\
`  showThresholdTable ``=`` ``TRUE``,`\
`  maxThresholds ``=`` ``20``,`\
`  refVar ``=`` ``NULL`\
`)`

#### Lower values indicate positive class

The first example has AUC 0.900. Reversing the direction on this same
marker gives 0.100. This deliberate reversal shows why a direction needs
to be prespecified. Check coding and units if your result is unexpected.

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``test_data``,`\
`  classVar ``=`` ``"disease_status"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"Healthy"``,`\
`  dependentVars ``=`` ``"biomarker"``,`\
`  direction ``=`` ``"<="``,`\
`  refVar ``=`` ``NULL`\
`)`

------------------------------------------------------------------------

### 2. Cutpoint Optimization Methods

#### Key optimization metrics

Youden’s J gives sensitivity and specificity equal weight. Accuracy
weights them by the sample class fractions. F1 combines precision and
sensitivity, ignoring true negatives. Cohen’s kappa measures agreement
beyond that expected from the observed marginal proportions. Choose the
objective before looking at the results and validate a selected cutoff
using independent observations.

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``test_data``,`\
`  classVar ``=`` ``"disease_status"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"Healthy"``,`\
`  dependentVars ``=`` ``"biomarker"``,`\
`  method ``=`` ``"maximize_metric"``,`\
`  metric ``=`` ``"youden"``,`\
`  refVar ``=`` ``NULL`\
`)`

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``test_data``,`\
`  classVar ``=`` ``"disease_status"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"Healthy"``,`\
`  dependentVars ``=`` ``"biomarker"``,`\
`  method ``=`` ``"maximize_metric"``,`\
`  metric ``=`` ``"accuracy"``,`\
`  refVar ``=`` ``NULL`\
`)`

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``test_data``,`\
`  classVar ``=`` ``"disease_status"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"Healthy"``,`\
`  dependentVars ``=`` ``"biomarker"``,`\
`  method ``=`` ``"maximize_metric"``,`\
`  metric ``=`` ``"F1_score"``,`\
`  refVar ``=`` ``NULL`\
`)`

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``test_data``,`\
`  classVar ``=`` ``"disease_status"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"Healthy"``,`\
`  dependentVars ``=`` ``"biomarker"``,`\
`  method ``=`` ``"maximize_metric"``,`\
`  metric ``=`` ``"cohens_kappa"``,`\
`  refVar ``=`` ``NULL`\
`)`

#### Minimize misclassification cost

Here false positives and false negatives each cost one unit. This
objective therefore selects for accuracy. Use the cost-ratio method
below to assign different costs.

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``test_data``,`\
`  classVar ``=`` ``"disease_status"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"Healthy"``,`\
`  dependentVars ``=`` ``"biomarker"``,`\
`  method ``=`` ``"minimize_metric"``,`\
`  metric ``=`` ``"misclassification_cost"``,`\
`  refVar ``=`` ``NULL`\
`)`

#### LOESS-smoothed Youden

The LOESS methods smooth the metric over the candidate cutpoints before
taking its maximum. The fit uses `fANCOVA`. Compare the result with the
empirical troponin cutoff in the saved jamovi example. Inspect the
observed rates at the chosen threshold.

\
`cardiac_data`` ``<-`` `[`read.csv`](https://rdrr.io/r/utils/read.table.html)`(`[`file.path`](https://rdrr.io/r/base/file.path.html)`(``data_path``, ``"psychopdaROC_cardiac.csv"``)``)`\
\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``cardiac_data``,`\
`  classVar ``=`` ``"mi_status"``,`\
`  positiveClass ``=`` ``"MI"``,`\
`  negativeClass ``=`` ``"No_MI"``,`\
`  dependentVars ``=`` ``"troponin"``,`\
`  method ``=`` ``"maximize_loess_metric"``,`\
`  metric ``=`` ``"youden"``,`\
`  refVar ``=`` ``NULL`\
`)`

#### Bootstrap-optimized cutpoint

`boot_runs` is the number of bootstrap resamples the cutpoint is
averaged over (0 uses cutpointr’s default of 50). Fix `seed` to make the
cutpoint reproducible.

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``test_data``,`\
`  classVar ``=`` ``"disease_status"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"Healthy"``,`\
`  dependentVars ``=`` ``"biomarker"``,`\
`  method ``=`` ``"maximize_boot_metric"``,`\
`  boot_runs ``=`` ``100``,`\
`  seed ``=`` ``123``,`\
`  refVar ``=`` ``NULL`\
`)`

#### Kernel-smoothed Youden

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``test_data``,`\
`  classVar ``=`` ``"disease_status"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"Healthy"``,`\
`  dependentVars ``=`` ``"biomarker"``,`\
`  method ``=`` ``"oc_youden_kernel"``,`\
`  refVar ``=`` ``NULL`\
`)`

#### Parametric normal Youden

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``test_data``,`\
`  classVar ``=`` ``"disease_status"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"Healthy"``,`\
`  dependentVars ``=`` ``"biomarker"``,`\
`  method ``=`` ``"oc_youden_normal"``,`\
`  refVar ``=`` ``NULL`\
`)`

#### Manual cutpoint

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``test_data``,`\
`  classVar ``=`` ``"disease_status"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"Healthy"``,`\
`  dependentVars ``=`` ``"biomarker"``,`\
`  method ``=`` ``"oc_manual"``,`\
`  specifyCutScore ``=`` ``"55"``,`\
`  refVar ``=`` ``NULL`\
`)`

#### Cost-benefit optimized cutpoint

Here a false positive costs one tenth as much as a false negative. The
search weights errors by prevalence and the specified ratio. The CSV’s
extra cost columns have no effect on this argument.

\
`costbenefit_data`` ``<-`` `[`read.csv`](https://rdrr.io/r/utils/read.table.html)`(`[`file.path`](https://rdrr.io/r/base/file.path.html)`(``data_path``, ``"psychopdaROC_costbenefit.csv"``)``)`\
\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``costbenefit_data``,`\
`  classVar ``=`` ``"outcome"``,`\
`  positiveClass ``=`` ``"Event"``,`\
`  negativeClass ``=`` ``"No_Event"``,`\
`  dependentVars ``=`` ``"risk_score"``,`\
`  method ``=`` ``"oc_cost_ratio"``,`\
`  costratioFP ``=`` ``0.1``,`\
`  refVar ``=`` ``NULL`\
`)`

#### Equal sensitivity and specificity

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``test_data``,`\
`  classVar ``=`` ``"disease_status"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"Healthy"``,`\
`  dependentVars ``=`` ``"biomarker"``,`\
`  method ``=`` ``"oc_equal_sens_spec"``,`\
`  refVar ``=`` ``NULL`\
`)`

#### Closest to perfect classifier (0,1)

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``test_data``,`\
`  classVar ``=`` ``"disease_status"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"Healthy"``,`\
`  dependentVars ``=`` ``"biomarker"``,`\
`  method ``=`` ``"oc_closest_01"``,`\
`  refVar ``=`` ``NULL`\
`)`

------------------------------------------------------------------------

### 3. Cutpoint Fine-Tuning

#### Metric tolerance

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``test_data``,`\
`  classVar ``=`` ``"disease_status"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"Healthy"``,`\
`  dependentVars ``=`` ``"biomarker"``,`\
`  tol_metric ``=`` ``0.01``,`\
`  refVar ``=`` ``NULL`\
`)`

#### Tie-breaking methods

The mean or median of tied cutoffs may yield a different classification
and a lower objective value. Inspect all tied cutoffs to see the
alternatives.

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``test_data``,`\
`  classVar ``=`` ``"disease_status"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"Healthy"``,`\
`  dependentVars ``=`` ``"biomarker"``,`\
`  break_ties ``=`` ``"mean"``,`\
`  refVar ``=`` ``NULL`\
`)`

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``test_data``,`\
`  classVar ``=`` ``"disease_status"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"Healthy"``,`\
`  dependentVars ``=`` ``"biomarker"``,`\
`  break_ties ``=`` ``"median"``,`\
`  refVar ``=`` ``NULL`\
`)`

#### All observed cutpoints

`allObserved` expands the main results. The separate threshold table is
limited by `maxThresholds`.

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``test_data``,`\
`  classVar ``=`` ``"disease_status"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"Healthy"``,`\
`  dependentVars ``=`` ``"biomarker"``,`\
`  allObserved ``=`` ``TRUE``,`\
`  showThresholdTable ``=`` ``TRUE``,`\
`  refVar ``=`` ``NULL`\
`)`

------------------------------------------------------------------------

### 4. Multiple Test Variables (Comparative)

#### Multi-marker ROC overlay

\
`multi_data`` ``<-`` `[`read.csv`](https://rdrr.io/r/utils/read.table.html)`(`[`file.path`](https://rdrr.io/r/base/file.path.html)`(``data_path``, ``"psychopdaROC_multibiomarker.csv"``)``)`\
\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``multi_data``,`\
`  classVar ``=`` ``"diagnosis"``,`\
`  positiveClass ``=`` ``"Positive"``,`\
`  negativeClass ``=`` ``"Negative"``,`\
`  dependentVars ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"marker1"``, ``"marker2"``, ``"marker3"``, ``"combined_score"``)``,`\
`  plotROC ``=`` ``TRUE``,`\
`  combinePlots ``=`` ``TRUE``,`\
`  refVar ``=`` ``NULL`\
`)`

#### DeLong test for AUC comparison

The paired comparison uses cases with an observed outcome and all
compared test values. When a subgroup is selected, the paired
comparisons and Holm adjustment are performed within each subgroup. The
AUCs shown in the paired comparison can differ from the single-marker
AUCs when the markers have different missing values.

For example, two markers may each have four cases and two controls but
share no controls. The program checks the intersection before fitting
the paired comparison. It needs at least two shared observations of each
class within the comparison group. That minimum only permits variance
estimation. Small samples still warrant caution. A failure to estimate
an interval is reported separately from the point estimate.

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``multi_data``,`\
`  classVar ``=`` ``"diagnosis"``,`\
`  positiveClass ``=`` ``"Positive"``,`\
`  negativeClass ``=`` ``"Negative"``,`\
`  dependentVars ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"marker1"``, ``"marker2"``, ``"marker3"``)``,`\
`  delongTest ``=`` ``TRUE``,`\
`  refVar ``=`` ``NULL`\
`)`

#### Cardiac biomarker comparison

\
`cardiac_data`` ``<-`` `[`read.csv`](https://rdrr.io/r/utils/read.table.html)`(`[`file.path`](https://rdrr.io/r/base/file.path.html)`(``data_path``, ``"psychopdaROC_cardiac.csv"``)``)`\
\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  plotROC ``=`` ``TRUE``,`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``cardiac_data``,`\
`  classVar ``=`` ``"mi_status"``,`\
`  positiveClass ``=`` ``"MI"``,`\
`  negativeClass ``=`` ``"No_MI"``,`\
`  dependentVars ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"troponin"``, ``"creatinine"``, ``"bnp"``)``,`\
`  combinePlots ``=`` ``TRUE``,`\
`  delongTest ``=`` ``TRUE``,`\
`  refVar ``=`` ``NULL`\
`)`

------------------------------------------------------------------------

### 5. ROC Visualization Options

#### Optimal point and confidence bands

The Wilson intervals are pointwise. They do not provide simultaneous
coverage for the entire curve or account for selecting a cutoff. The
legacy name `interactiveROC` requests an additional static jamovi plot.

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``test_data``,`\
`  classVar ``=`` ``"disease_status"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"Healthy"``,`\
`  dependentVars ``=`` ``"biomarker"``,`\
`  plotROC ``=`` ``TRUE``,`\
`  interactiveROC ``=`` ``TRUE``,`\
`  showOptimalPoint ``=`` ``TRUE``,`\
`  showConfidenceBands ``=`` ``TRUE``,`\
`  refVar ``=`` ``NULL`\
`)`

#### Smoothed ROC with standard error

Here LOESS smooths the displayed curve. Its uncertainty band belongs to
the fitted smooth. The empirical AUC and selected cutoff are unchanged.

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  plotROC ``=`` ``TRUE``,`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``test_data``,`\
`  classVar ``=`` ``"disease_status"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"Healthy"``,`\
`  dependentVars ``=`` ``"biomarker"``,`\
`  smoothing ``=`` ``TRUE``,`\
`  displaySE ``=`` ``TRUE``,`\
`  refVar ``=`` ``NULL`\
`)`

#### Clean plot without annotations

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  plotROC ``=`` ``TRUE``,`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``test_data``,`\
`  classVar ``=`` ``"disease_status"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"Healthy"``,`\
`  dependentVars ``=`` ``"biomarker"``,`\
`  cleanPlot ``=`` ``TRUE``,`\
`  refVar ``=`` ``NULL`\
`)`

#### Legend positions

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  plotROC ``=`` ``TRUE``,`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``multi_data``,`\
`  classVar ``=`` ``"diagnosis"``,`\
`  positiveClass ``=`` ``"Positive"``,`\
`  negativeClass ``=`` ``"Negative"``,`\
`  dependentVars ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"marker1"``, ``"marker2"``, ``"marker3"``)``,`\
`  combinePlots ``=`` ``TRUE``,`\
`  legendPosition ``=`` ``"bottom"``,`\
`  refVar ``=`` ``NULL`\
`)`

#### Direct curve labels

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  plotROC ``=`` ``TRUE``,`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``multi_data``,`\
`  classVar ``=`` ``"diagnosis"``,`\
`  positiveClass ``=`` ``"Positive"``,`\
`  negativeClass ``=`` ``"Negative"``,`\
`  dependentVars ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"marker1"``, ``"marker2"``, ``"marker3"``)``,`\
`  combinePlots ``=`` ``TRUE``,`\
`  directLabel ``=`` ``TRUE``,`\
`  refVar ``=`` ``NULL`\
`)`

------------------------------------------------------------------------

### 6. Diagnostic Plots

#### Sensitivity/Specificity vs Threshold

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``test_data``,`\
`  classVar ``=`` ``"disease_status"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"Healthy"``,`\
`  dependentVars ``=`` ``"biomarker"``,`\
`  showCriterionPlot ``=`` ``TRUE``,`\
`  refVar ``=`` ``NULL`\
`)`

#### Predictive values vs Prevalence

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``test_data``,`\
`  classVar ``=`` ``"disease_status"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"Healthy"``,`\
`  dependentVars ``=`` ``"biomarker"``,`\
`  showPrevalencePlot ``=`` ``TRUE``,`\
`  refVar ``=`` ``NULL`\
`)`

#### Test value distribution by class

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``test_data``,`\
`  classVar ``=`` ``"disease_status"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"Healthy"``,`\
`  dependentVars ``=`` ``"biomarker"``,`\
`  showDotPlot ``=`` ``TRUE``,`\
`  refVar ``=`` ``NULL`\
`)`

#### Precision-Recall curve

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``test_data``,`\
`  classVar ``=`` ``"disease_status"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"Healthy"``,`\
`  dependentVars ``=`` ``"biomarker"``,`\
`  precisionRecallCurve ``=`` ``TRUE``,`\
`  refVar ``=`` ``NULL`\
`)`

------------------------------------------------------------------------

### 7. Prevalence & Prior Settings

#### Prior prevalence adjustment for rare disease

The sample has 13 positives among 300 observations. Compare predictive
values under a hypothetical 1% prevalence and the observed sample
fraction. Transporting these values assumes that sensitivity and
specificity at this cutoff apply in the target population. Adjusting
prevalence can also affect the cost-ratio search.

\
`rare_data`` ``<-`` `[`read.csv`](https://rdrr.io/r/utils/read.table.html)`(`[`file.path`](https://rdrr.io/r/base/file.path.html)`(``data_path``, ``"psychopdaROC_rare.csv"``)``)`\
\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``rare_data``,`\
`  classVar ``=`` ``"rare_disease"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"No_Disease"``,`\
`  dependentVars ``=`` ``"biomarker"``,`\
`  usePriorPrev ``=`` ``TRUE``,`\
`  priorPrev ``=`` ``0.01``,`\
`  refVar ``=`` ``NULL`\
`)`

#### Sample prevalence (default)

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``rare_data``,`\
`  classVar ``=`` ``"rare_disease"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"No_Disease"``,`\
`  dependentVars ``=`` ``"biomarker"``,`\
`  usePriorPrev ``=`` ``FALSE``,`\
`  refVar ``=`` ``NULL`\
`)`

------------------------------------------------------------------------

### 8. Subgroup Analysis

#### By age group

Inspect both class counts in each group. Different estimates alone do
not demonstrate different discrimination between groups.

\
`subgroup_data`` ``<-`` `[`read.csv`](https://rdrr.io/r/utils/read.table.html)`(`[`file.path`](https://rdrr.io/r/base/file.path.html)`(``data_path``, ``"psychopdaROC_subgroup.csv"``)``)`\
\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``subgroup_data``,`\
`  classVar ``=`` ``"disease"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"Healthy"``,`\
`  dependentVars ``=`` ``"test_score"``,`\
`  subGroup ``=`` ``"age_group"``,`\
`  refVar ``=`` ``NULL`\
`)`

#### By sex

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``subgroup_data``,`\
`  classVar ``=`` ``"disease"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"Healthy"``,`\
`  dependentVars ``=`` ``"test_score"``,`\
`  subGroup ``=`` ``"sex"``,`\
`  refVar ``=`` ``NULL`\
`)`

#### Large dataset with site subgroups

\
`large_data`` ``<-`` `[`read.csv`](https://rdrr.io/r/utils/read.table.html)`(`[`file.path`](https://rdrr.io/r/base/file.path.html)`(``data_path``, ``"psychopdaROC_large.csv"``)``)`\
\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``large_data``,`\
`  classVar ``=`` ``"disease_status"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"No_Disease"``,`\
`  dependentVars ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"biomarker1"``, ``"biomarker2"``)``,`\
`  subGroup ``=`` ``"site"``,`\
`  refVar ``=`` ``NULL`\
`)`

------------------------------------------------------------------------

### 9. Advanced ROC Analysis

#### Partial AUC (high specificity region)

Compare the area over specificity 0.80–1.00 with that over 0.90–1.00.
The raw areas have different possible maxima. With `bootstrapCI = TRUE`,
the partial-AUC interval applies to the raw area. A normalized area may
be unavailable if the empirical curve falls below chance in that region.

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``test_data``,`\
`  classVar ``=`` ``"disease_status"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"Healthy"``,`\
`  dependentVars ``=`` ``"biomarker"``,`\
`  partialAUC ``=`` ``TRUE``,`\
`  bootstrapCI ``=`` ``TRUE``,`\
`  bootstrapReps ``=`` ``100``,`\
`  partialAUCfrom ``=`` ``0.8``,`\
`  partialAUCto ``=`` ``1.0``,`\
`  refVar ``=`` ``NULL`\
`)`

#### Partial AUC (very high specificity)

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``test_data``,`\
`  classVar ``=`` ``"disease_status"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"Healthy"``,`\
`  dependentVars ``=`` ``"biomarker"``,`\
`  partialAUC ``=`` ``TRUE``,`\
`  bootstrapCI ``=`` ``TRUE``,`\
`  bootstrapReps ``=`` ``100``,`\
`  partialAUCfrom ``=`` ``0.9``,`\
`  partialAUCto ``=`` ``1.0``,`\
`  refVar ``=`` ``NULL`\
`)`

#### Binormal smoothing

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  plotROC ``=`` ``TRUE``,`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``test_data``,`\
`  classVar ``=`` ``"disease_status"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"Healthy"``,`\
`  dependentVars ``=`` ``"biomarker"``,`\
`  rocSmoothingMethod ``=`` ``"binormal"``,`\
`  refVar ``=`` ``NULL`\
`)`

#### Bootstrap confidence intervals

Stratified resampling estimates uncertainty for full AUC and for a
separate Youden reference cutoff and its sensitivity and specificity.
Tied Youden optima use seeded random selection. The reference cutoff is
independent of the main cutpoint method. These intervals do not correct
for optimism.

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``test_data``,`\
`  classVar ``=`` ``"disease_status"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"Healthy"``,`\
`  dependentVars ``=`` ``"biomarker"``,`\
`  bootstrapCI ``=`` ``TRUE``,`\
`  bootstrapReps ``=`` ``100``,`\
`  refVar ``=`` ``NULL`\
`)`

#### Quantile-based CIs

The plot marks cutoffs at the listed marker quantiles with pointwise
Wilson intervals for their operating characteristics. Leave `cleanPlot`
off.

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  plotROC ``=`` ``TRUE``,`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``test_data``,`\
`  classVar ``=`` ``"disease_status"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"Healthy"``,`\
`  dependentVars ``=`` ``"biomarker"``,`\
`  quantileCIs ``=`` ``TRUE``,`\
`  quantiles ``=`` ``"0.1,0.25,0.5,0.75,0.9"``,`\
`  refVar ``=`` ``NULL`\
`)`

------------------------------------------------------------------------

### 10. Fixed Sensitivity / Specificity Analysis

The targets are illustrative. With 33 positives, sensitivity changes in
steps of at least 1/33. For a target of 95%, stepwise selection gives a
cutoff of 4.43, detects 32 of 33 positives (97.0%) and classifies 120 of
217 negatives correctly (55.3%). At a 90% specificity target, the cutoff
is 11.44, specificity 90.8% and sensitivity 63.6%.

#### Fixed sensitivity for screening (95%)

\
`screening_data`` ``<-`` `[`read.csv`](https://rdrr.io/r/utils/read.table.html)`(`[`file.path`](https://rdrr.io/r/base/file.path.html)`(``data_path``, ``"psychopdaROC_screening.csv"``)``)`\
\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``screening_data``,`\
`  classVar ``=`` ``"cancer"``,`\
`  positiveClass ``=`` ``"Cancer"``,`\
`  negativeClass ``=`` ``"No_Cancer"``,`\
`  dependentVars ``=`` ``"psa_level"``,`\
`  fixedSensSpecAnalysis ``=`` ``TRUE``,`\
`  fixedAnalysisType ``=`` ``"sensitivity"``,`\
`  fixedSensitivityValue ``=`` ``0.95``,`\
`  fixedInterpolation ``=`` ``"stepwise"``,`\
`  refVar ``=`` ``NULL`\
`)`

#### Fixed specificity for confirmation (90%)

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``screening_data``,`\
`  classVar ``=`` ``"cancer"``,`\
`  positiveClass ``=`` ``"Cancer"``,`\
`  negativeClass ``=`` ``"No_Cancer"``,`\
`  dependentVars ``=`` ``"psa_level"``,`\
`  fixedSensSpecAnalysis ``=`` ``TRUE``,`\
`  fixedAnalysisType ``=`` ``"specificity"``,`\
`  fixedSpecificityValue ``=`` ``0.90``,`\
`  fixedInterpolation ``=`` ``"stepwise"``,`\
`  refVar ``=`` ``NULL`\
`)`

#### Interpolation methods

Linear interpolation gives a cutoff of 4.7485 in these data. Applying it
to the observed scores detects only 31 of 33 positives (93.9%). Compare
achieved rates with the requested target, including for the nearest
method. Even a cutoff meeting a target here can miss it in a new sample.

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``screening_data``,`\
`  classVar ``=`` ``"cancer"``,`\
`  positiveClass ``=`` ``"Cancer"``,`\
`  negativeClass ``=`` ``"No_Cancer"``,`\
`  dependentVars ``=`` ``"psa_level"``,`\
`  fixedSensSpecAnalysis ``=`` ``TRUE``,`\
`  fixedAnalysisType ``=`` ``"sensitivity"``,`\
`  fixedSensitivityValue ``=`` ``0.95``,`\
`  fixedInterpolation ``=`` ``"linear"``,`\
`  refVar ``=`` ``NULL`\
`)`

#### Fixed ROC plot with explanation

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``screening_data``,`\
`  classVar ``=`` ``"cancer"``,`\
`  positiveClass ``=`` ``"Cancer"``,`\
`  negativeClass ``=`` ``"No_Cancer"``,`\
`  dependentVars ``=`` ``"psa_level"``,`\
`  fixedSensSpecAnalysis ``=`` ``TRUE``,`\
`  fixedAnalysisType ``=`` ``"sensitivity"``,`\
`  fixedSensitivityValue ``=`` ``0.95``,`\
`  showFixedROC ``=`` ``TRUE``,`\
`  showFixedExplanation ``=`` ``TRUE``,`\
`  refVar ``=`` ``NULL`\
`)`

------------------------------------------------------------------------

### 11. Model Comparison (IDI / NRI)

The analysis fits separate one-marker logistic models and evaluates them
on the same observations. With `refVar = NULL`, the first marker is the
reference. IDI compares the difference in mean predicted risk between
positives and negatives. NRI summarizes upward and downward changes for
each class. The example category boundaries are illustrative. Continuous
NRI counts even tiny changes in risk above a numerical tie tolerance of
approximately 0.000000015.

Both models are refitted in bootstrap samples. These exploratory
estimates and percentile intervals provide no test of added clinical
value or external calibration. They compare separate scores, without
fitting a joint model.

#### Integrated Discrimination Improvement (IDI)

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``multi_data``,`\
`  classVar ``=`` ``"diagnosis"``,`\
`  positiveClass ``=`` ``"Positive"``,`\
`  negativeClass ``=`` ``"Negative"``,`\
`  dependentVars ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"marker1"``, ``"marker2"``, ``"marker3"``)``,`\
`  calculateIDI ``=`` ``TRUE``,`\
`  refVar ``=`` ``NULL``,`\
`  idiNriBootRuns ``=`` ``100`\
`)`

#### Category-based Net Reclassification Index (NRI)

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``multi_data``,`\
`  classVar ``=`` ``"diagnosis"``,`\
`  positiveClass ``=`` ``"Positive"``,`\
`  negativeClass ``=`` ``"Negative"``,`\
`  dependentVars ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"marker1"``, ``"marker2"``, ``"marker3"``)``,`\
`  calculateNRI ``=`` ``TRUE``,`\
`  idiNriBootRuns ``=`` ``100``,`\
`  refVar ``=`` ``NULL``,`\
`  nriThresholds ``=`` ``"0.3,0.7"`\
`)`

#### Continuous NRI (no thresholds)

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``multi_data``,`\
`  classVar ``=`` ``"diagnosis"``,`\
`  positiveClass ``=`` ``"Positive"``,`\
`  negativeClass ``=`` ``"Negative"``,`\
`  dependentVars ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"marker1"``, ``"marker2"``, ``"marker3"``)``,`\
`  calculateNRI ``=`` ``TRUE``,`\
`  idiNriBootRuns ``=`` ``100``,`\
`  refVar ``=`` ``NULL``,`\
`  nriThresholds ``=`` ``""`\
`)`

#### Comprehensive classifier comparison

Accuracy and F1 use a separate Youden cutoff, prioritizing sensitivity
in ties. Interpret a Brier score only if the input really represents the
positive-class probability. Scaling an assay to \[0, 1\] is
insufficient.

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``multi_data``,`\
`  classVar ``=`` ``"diagnosis"``,`\
`  positiveClass ``=`` ``"Positive"``,`\
`  negativeClass ``=`` ``"Negative"``,`\
`  dependentVars ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"marker1"``, ``"marker2"``, ``"marker3"``)``,`\
`  compareClassifiers ``=`` ``TRUE``,`\
`  refVar ``=`` ``NULL`\
`)`

------------------------------------------------------------------------

### 12. Effect Size & Power Analysis

The effect-size comparison needs two markers. Power calculations address
each marker’s AUC against 0.5. In the prospective example, an expected
difference of 0.10 corresponds to an AUC of 0.60. Planning a paired
comparison between two markers requires a separate calculation. Post-hoc
power adds no independent evidence to the observed results. Older files
may contain a `correlationROCs` setting, which the analysis ignores.

#### Effect size analysis

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``multi_data``,`\
`  classVar ``=`` ``"diagnosis"``,`\
`  positiveClass ``=`` ``"Positive"``,`\
`  negativeClass ``=`` ``"Negative"``,`\
`  dependentVars ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"marker1"``, ``"marker2"``)``,`\
`  effectSizeAnalysis ``=`` ``TRUE``,`\
`  refVar ``=`` ``NULL`\
`)`

#### Post-hoc power analysis

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``test_data``,`\
`  classVar ``=`` ``"disease_status"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"Healthy"``,`\
`  dependentVars ``=`` ``"biomarker"``,`\
`  powerAnalysis ``=`` ``TRUE``,`\
`  powerAnalysisType ``=`` ``"post_hoc"``,`\
`  significanceLevel ``=`` ``0.05``,`\
`  targetPower ``=`` ``0.80``,`\
`  refVar ``=`` ``NULL`\
`)`

#### Prospective power analysis

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``test_data``,`\
`  classVar ``=`` ``"disease_status"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"Healthy"``,`\
`  dependentVars ``=`` ``"biomarker"``,`\
`  powerAnalysis ``=`` ``TRUE``,`\
`  powerAnalysisType ``=`` ``"prospective"``,`\
`  expectedAUCDifference ``=`` ``0.10``,`\
`  refVar ``=`` ``NULL`\
`)`

#### Sample size estimation

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``test_data``,`\
`  classVar ``=`` ``"disease_status"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"Healthy"``,`\
`  dependentVars ``=`` ``"biomarker"``,`\
`  powerAnalysis ``=`` ``TRUE``,`\
`  powerAnalysisType ``=`` ``"sample_size"``,`\
`  refVar ``=`` ``NULL`\
`)`

------------------------------------------------------------------------

### 13. Bootstrap ROC with Prior Weighting

The legacy option `bayesianAnalysis` pulls the bootstrap AUCs toward a
specified value. Higher `priorPrecision` gives that value more weight.
The reported distribution is a weighted bootstrap. It has no Bayesian
posterior interpretation.

#### Default prior (AUC=0.7, precision=10)

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``test_data``,`\
`  classVar ``=`` ``"disease_status"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"Healthy"``,`\
`  dependentVars ``=`` ``"biomarker"``,`\
`  bayesianAnalysis ``=`` ``TRUE``,`\
`  bootstrapReps ``=`` ``500``,`\
`  priorAUC ``=`` ``0.7``,`\
`  priorPrecision ``=`` ``10``,`\
`  refVar ``=`` ``NULL`\
`)`

#### Strong prior belief (AUC=0.9, high precision)

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``test_data``,`\
`  classVar ``=`` ``"disease_status"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"Healthy"``,`\
`  dependentVars ``=`` ``"biomarker"``,`\
`  bayesianAnalysis ``=`` ``TRUE``,`\
`  bootstrapReps ``=`` ``500``,`\
`  priorAUC ``=`` ``0.9``,`\
`  priorPrecision ``=`` ``50``,`\
`  refVar ``=`` ``NULL`\
`)`

------------------------------------------------------------------------

### 14. Clinical Utility Analysis

#### Decision curve analysis

A separate logistic model fits each marker to predict the positive-class
risk using these same observations. At a threshold probability $`t`$,
the model strategy intervenes if fitted risk is at least $`t`$. Its net
benefit is $`TP/N - (FP/N) t/(1-t)`$. Compare it with both treating
everyone and treating nobody at each plausible threshold. The summary
evaluates the median of the threshold grid. Apparent benefit can be
optimistic. To assess existing predicted risks without this refit, use
[`decisioncurve()`](https://www.serdarbalci.com/meddecide/reference/decisioncurve.md).

Here `harmBenefitRatio = 0.25` marks the reference threshold
$`0.25/(1+0.25) = 0.20`$ inside the plotted range. The reference line
does not change the net benefit calculations.

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``test_data``,`\
`  classVar ``=`` ``"disease_status"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"Healthy"``,`\
`  dependentVars ``=`` ``"biomarker"``,`\
`  clinicalUtilityAnalysis ``=`` ``TRUE``,`\
`  treatmentThresholdMin ``=`` ``0.05``,`\
`  treatmentThresholdMax ``=`` ``0.5``,`\
`  treatmentThresholdStep ``=`` ``0.05``,`\
`  harmBenefitRatio ``=`` ``0.25``,`\
`  refVar ``=`` ``NULL`\
`)`

#### Net interventions avoided per 100

The legacy argument `interventionCost = TRUE` changes the plot scale.
Relative to treating everyone, the net interventions avoided per 100 are
$`100 (NB_{model} - NB_{all}) (1-t)/t`$. This quantity accounts for
missed positives through their relative harm. It is neither a simple
count of withheld interventions nor a monetary cost estimate.

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``test_data``,`\
`  classVar ``=`` ``"disease_status"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"Healthy"``,`\
`  dependentVars ``=`` ``"biomarker"``,`\
`  clinicalUtilityAnalysis ``=`` ``TRUE``,`\
`  interventionCost ``=`` ``TRUE``,`\
`  harmBenefitRatio ``=`` ``0.25``,`\
`  refVar ``=`` ``NULL`\
`)`

------------------------------------------------------------------------

### 15. Pooling AUC Across Independent Cohorts

Pooling multiple markers measured on the **same patients** as if they
were independent studies is statistically invalid because the AUCs are
correlated. When no Group Variable (`subGroup`) is supplied,
`metaAnalysis = TRUE` refuses to pool and raises a strong warning notice
explaining why. Use `delongTest = TRUE` (Section 4) or
`compareClassifiers = TRUE` (Section 11) to compare multiple markers on
the same cohort.

When the data hold several **independent cohorts** (sites, studies, or
validation sets) identified by the Group Variable (`subGroup`),
`metaAnalysis = TRUE` pools the AUC of each test variable separately
across those cohorts.

- **Scale and weights:** Cohort AUCs are transformed to the logit scale
  and combined with inverse-variance weights from each cohort’s DeLong
  standard error (or Hanley–McNeil fallback if DeLong fails), then
  back-transformed to `[0, 1]`.
- **Models (`metaAnalysisMethod`):** Choose `"fixed"`, `"random"`
  (DerSimonian–Laird between-cohort variance $`\tau^2`$ on the logit
  scale), or `"both"` (default). The table reports the number of pooled
  cohorts (`k`), pooled AUC, 95% confidence limits, Cochran’s $`Q`$,
  $`Q`$ p-value, $`I^2`$, and $`\tau^2`$.
- **Independence check:** Supply `patientID` so the analysis verifies
  that no patient contributes to more than one cohort.
- **Excluded cohorts and small $`k`$:** Any cohort with AUC exactly 0 or
  1 or no usable standard error is left out and named in a table note
  (leaving out AUC = 1 cohorts can bias the pooled estimate downward).
  At least two usable cohorts are needed. With fewer than five, a
  caution explains that $`\tau^2`$ and $`I^2`$ are imprecise and a
  non-significant $`Q`$ does not demonstrate agreement across cohorts.
- **Every cohort needs both classes:** The analysis stops, and names the
  cohort, when one has too few cases of either class. Check coding and
  prespecify eligibility. Report any exclusions and consider how they
  could affect the estimate.
- **Forest plot (`forestPlot = TRUE`):** Draws each included cohort
  (with logit-scale 95% limits matching the pooling scale) alongside the
  pooled estimate(s).
- **Legacy compatibility:** Only `heterogeneityTest` and
  `overrideMetaAnalysisWarning` remain as hidden legacy pooling options
  in saved `.omv` files. `overrideMetaAnalysisWarning` never overrides
  the refusal for within-cohort marker pooling.

This example uses 800 simulated patients in the bundled `dca_test_data`.
There are 34, 36 and 39 positives in the three hospitals. The small
number of cohorts limits what can be learned about heterogeneity.

\
[`data`](https://rdrr.io/r/utils/data.html)`(``"dca_test_data"``, package ``=`` ``"meddecide"``)`\
`dca_test_data``$``cardiac_event`` ``<-`` `[`factor`](https://rdrr.io/r/base/factor.html)`(``dca_test_data``$``cardiac_event``)`\
\
`pooled`` ``<-`` `[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``dca_test_data``,`\
`  dependentVars ``=`` ``"troponin"``,`\
`  classVar ``=`` ``"cardiac_event"``,`\
`  positiveClass ``=`` ``"Yes"``,`\
`  negativeClass ``=`` ``"No"``,`\
`  subGroup ``=`` ``"hospital"``,`\
`  patientID ``=`` ``"patient_id"``,`\
`  metaAnalysis ``=`` ``TRUE``,`\
`  metaAnalysisMethod ``=`` ``"both"``,`\
`  forestPlot ``=`` ``TRUE`\
`)`\
`pooled``$``metaAnalysisTable``$``asDF`\
`#>                         marker     model_type k pooled_auc  ci_lower  ci_upper`\
`#> "troponin ::: fixed"  troponin  Fixed Effects 3  0.5342923 0.4768076 0.5908804`\
`#> "troponin ::: random" troponin Random Effects 3  0.5342923 0.4768076 0.5908804`\
`#>                       heterogeneity_i2 tau_squared cochran_q q_p_value`\
`#> "troponin ::: fixed"                 0          NA 0.6387244 0.7266123`\
`#> "troponin ::: random"                0           0 0.6387244 0.7266123`

------------------------------------------------------------------------

### 16. Guidance Level (`clinicalMode`)

`clinicalMode` only changes which explanatory notes appear in the
procedure notes panel. The estimates stay the same. Enable
`showExplanations = TRUE` (*Interpretation and procedure notes*) for
`clinicalMode` to display guidance. To tailor the cut-point to a
clinical goal, choose the `method` and `metric` (sections above), or
report performance at a fixed sensitivity or specificity
(`fixedSensSpecAnalysis`).

#### Basic (default)

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``test_data``,`\
`  classVar ``=`` ``"disease_status"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"Healthy"``,`\
`  dependentVars ``=`` ``"biomarker"``,`\
`  showExplanations ``=`` ``TRUE``,`\
`  clinicalMode ``=`` ``"basic"``,`\
`  refVar ``=`` ``NULL`\
`)`

#### Advanced mode

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``test_data``,`\
`  classVar ``=`` ``"disease_status"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"Healthy"``,`\
`  dependentVars ``=`` ``"biomarker"``,`\
`  showExplanations ``=`` ``TRUE``,`\
`  clinicalMode ``=`` ``"advanced"``,`\
`  refVar ``=`` ``NULL`\
`)`

#### Comprehensive mode

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``test_data``,`\
`  classVar ``=`` ``"disease_status"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"Healthy"``,`\
`  dependentVars ``=`` ``"biomarker"``,`\
`  showExplanations ``=`` ``TRUE``,`\
`  clinicalMode ``=`` ``"comprehensive"``,`\
`  refVar ``=`` ``NULL`\
`)`

------------------------------------------------------------------------

### 17. Edge Cases

#### Perfect separation (AUC=1.0)

Check for outcome-derived predictors and overfitting. With zero
empirical variance, the AUC summary withholds the interval and p-value.
Validate performance elsewhere.

\
`perfect_data`` ``<-`` `[`read.csv`](https://rdrr.io/r/utils/read.table.html)`(`[`file.path`](https://rdrr.io/r/base/file.path.html)`(``data_path``, ``"psychopdaROC_perfect.csv"``)``)`\
\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``perfect_data``,`\
`  classVar ``=`` ``"condition"``,`\
`  positiveClass ``=`` ``"Positive"``,`\
`  negativeClass ``=`` ``"Negative"``,`\
`  dependentVars ``=`` ``"perfect_test"``,`\
`  refVar ``=`` ``NULL`\
`)`

#### Weak discrimination (AUC about 0.48)

\
`poor_data`` ``<-`` `[`read.csv`](https://rdrr.io/r/utils/read.table.html)`(`[`file.path`](https://rdrr.io/r/base/file.path.html)`(``data_path``, ``"psychopdaROC_poor.csv"``)``)`\
\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``poor_data``,`\
`  classVar ``=`` ``"status"``,`\
`  positiveClass ``=`` ``"Case"``,`\
`  negativeClass ``=`` ``"Control"``,`\
`  dependentVars ``=`` ``"poor_marker"``,`\
`  refVar ``=`` ``NULL`\
`)`

#### Moderate overlap (AUC about 0.60)

\
`overlap_data`` ``<-`` `[`read.csv`](https://rdrr.io/r/utils/read.table.html)`(`[`file.path`](https://rdrr.io/r/base/file.path.html)`(``data_path``, ``"psychopdaROC_overlap.csv"``)``)`\
\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``overlap_data``,`\
`  classVar ``=`` ``"diagnosis"``,`\
`  positiveClass ``=`` ``"Diseased"``,`\
`  negativeClass ``=`` ``"Non_Diseased"``,`\
`  dependentVars ``=`` ``"test_value"``,`\
`  refVar ``=`` ``NULL`\
`)`

#### Small sample (n=30)

\
`small_data`` ``<-`` `[`read.csv`](https://rdrr.io/r/utils/read.table.html)`(`[`file.path`](https://rdrr.io/r/base/file.path.html)`(``data_path``, ``"psychopdaROC_small.csv"``)``)`\
\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``small_data``,`\
`  classVar ``=`` ``"class"``,`\
`  positiveClass ``=`` ``"Positive"``,`\
`  negativeClass ``=`` ``"Negative"``,`\
`  dependentVars ``=`` ``"marker"``,`\
`  refVar ``=`` ``NULL`\
`)`

#### Extreme imbalance (2% event rate)

There are only four positive observations. One missed positive changes
sensitivity by 25 percentage points, even though the AUC looks high.

\
`imbalanced_data`` ``<-`` `[`read.csv`](https://rdrr.io/r/utils/read.table.html)`(`[`file.path`](https://rdrr.io/r/base/file.path.html)`(``data_path``, ``"psychopdaROC_imbalanced.csv"``)``)`\
\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``imbalanced_data``,`\
`  classVar ``=`` ``"rare_outcome"``,`\
`  positiveClass ``=`` ``"Event"``,`\
`  negativeClass ``=`` ``"No_Event"``,`\
`  dependentVars ``=`` ``"predictor"``,`\
`  refVar ``=`` ``NULL`\
`)`

#### Constant predictor (zero variance)

The AUC is 0.5 because all pairs tie. There is no useful cutoff and the
main cutpoint table has no rows.

\
`constant_data`` ``<-`` `[`read.csv`](https://rdrr.io/r/utils/read.table.html)`(`[`file.path`](https://rdrr.io/r/base/file.path.html)`(``data_path``, ``"psychopdaROC_constant.csv"``)``)`\
\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``constant_data``,`\
`  classVar ``=`` ``"outcome"``,`\
`  positiveClass ``=`` ``"Positive"``,`\
`  negativeClass ``=`` ``"Negative"``,`\
`  dependentVars ``=`` ``"constant_marker"``,`\
`  refVar ``=`` ``NULL`\
`)`

#### Missing data

Eight of the 150 rows lack an outcome. Marker-specific missing values
further reduce the sample. Check the denominator for each estimate.

\
`missing_data`` ``<-`` `[`read.csv`](https://rdrr.io/r/utils/read.table.html)`(`[`file.path`](https://rdrr.io/r/base/file.path.html)`(``data_path``, ``"psychopdaROC_missing.csv"``)``)`\
\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``missing_data``,`\
`  classVar ``=`` ``"diagnosis"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"Healthy"``,`\
`  dependentVars ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"test_a"``, ``"test_b"``)``,`\
`  refVar ``=`` ``NULL`\
`)`

#### Rare disease (13 positives in 300 observations)

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``rare_data``,`\
`  classVar ``=`` ``"rare_disease"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"No_Disease"``,`\
`  dependentVars ``=`` ``"biomarker"``,`\
`  refVar ``=`` ``NULL`\
`)`

#### Large dataset (n=500)

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``large_data``,`\
`  classVar ``=`` ``"disease_status"``,`\
`  positiveClass ``=`` ``"Disease"``,`\
`  negativeClass ``=`` ``"No_Disease"``,`\
`  dependentVars ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"biomarker1"``, ``"biomarker2"``)``,`\
`  refVar ``=`` ``NULL`\
`)`

------------------------------------------------------------------------

### 18. Repeated Measurements and Disease Spectrum

#### Compare baseline vs follow-up markers

Both scores are compared against a common binary outcome. The analysis
does not handle censoring or estimate a time-dependent ROC curve. A
follow-up measurement cannot be used for a decision made at baseline.

\
`timedep_data`` ``<-`` `[`read.csv`](https://rdrr.io/r/utils/read.table.html)`(`[`file.path`](https://rdrr.io/r/base/file.path.html)`(``data_path``, ``"psychopdaROC_timedep.csv"``)``)`\
\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  plotROC ``=`` ``TRUE``,`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``timedep_data``,`\
`  classVar ``=`` ``"outcome"``,`\
`  positiveClass ``=`` ``"Event"``,`\
`  negativeClass ``=`` ``"No_Event"``,`\
`  dependentVars ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"baseline_marker"``, ``"followup_marker"``)``,`\
`  delongTest ``=`` ``TRUE``,`\
`  combinePlots ``=`` ``TRUE``,`\
`  refVar ``=`` ``NULL`\
`)`

#### Disease spectrum data

The binary outcome combines disease severities. A different case mix can
change the estimated discrimination.

\
`spectrum_data`` ``<-`` `[`read.csv`](https://rdrr.io/r/utils/read.table.html)`(`[`file.path`](https://rdrr.io/r/base/file.path.html)`(``data_path``, ``"psychopdaROC_spectrum.csv"``)``)`\
\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``spectrum_data``,`\
`  classVar ``=`` ``"binary_status"``,`\
`  positiveClass ``=`` ``"Positive"``,`\
`  negativeClass ``=`` ``"Negative"``,`\
`  dependentVars ``=`` ``"continuous_marker"``,`\
`  refVar ``=`` ``NULL`\
`)`

------------------------------------------------------------------------

### 19. Combined Analysis for Exploration

The combined example uses the supplied score as a fourth marker. Check
how that score was constructed and whether its inputs would be available
at prediction time. Validate scores and selected thresholds in an
independent sample before drawing conclusions about performance.

\
[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``multi_data``,`\
`  classVar ``=`` ``"diagnosis"``,`\
`  positiveClass ``=`` ``"Positive"``,`\
`  negativeClass ``=`` ``"Negative"``,`\
`  dependentVars ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"marker1"``, ``"marker2"``, ``"marker3"``, ``"combined_score"``)``,`\
`  clinicalMode ``=`` ``"comprehensive"``,`\
`  showExplanations ``=`` ``TRUE``,`\
`  method ``=`` ``"maximize_metric"``,`\
`  metric ``=`` ``"youden"``,`\
`  delongTest ``=`` ``TRUE``,`\
`  calculateIDI ``=`` ``TRUE``,`\
`  calculateNRI ``=`` ``TRUE``,`\
`  idiNriBootRuns ``=`` ``100``,`\
`  refVar ``=`` ``NULL``,`\
`  bootstrapCI ``=`` ``TRUE``,`\
`  bootstrapReps ``=`` ``100``,`\
`  clinicalUtilityAnalysis ``=`` ``TRUE``,`\
`  plotROC ``=`` ``TRUE``,`\
`  combinePlots ``=`` ``TRUE``,`\
`  cleanPlot ``=`` ``TRUE``,`\
`  sensSpecTable ``=`` ``TRUE`\
`)`

------------------------------------------------------------------------

### References

- Youden WJ (1950). Index for rating diagnostic tests. *Cancer*, 3(1),
  32-35.
- DeLong ER, DeLong DM, Clarke-Pearson DL (1988). Comparing the areas
  under two or more correlated receiver operating characteristic curves:
  a nonparametric approach. *Biometrics*, 44(3), 837-845.
- Pencina MJ, D’Agostino RB, D’Agostino RB Jr, Vasan RS (2008).
  Evaluating the added predictive ability of a new marker: from area
  under the ROC curve to reclassification and beyond. *Statistics in
  Medicine*, 27(2), 157-172.
- Thiele C, Hirschfeld G (2021). cutpointr: Improved estimation and
  validation of optimal cutpoints in R. *Journal of Statistical
  Software*, 98(11), 1-27.
- Robin X, Turck N, Hainard A, et al. (2011). pROC: an open-source
  package for R and S+ to analyze and compare ROC curves. *BMC
  Bioinformatics*, 12, 77.
- Vickers AJ, Elkin EB (2006). Decision curve analysis: a novel method
  for evaluating prediction models. *Medical Decision Making*, 26(6),
  565-574.
