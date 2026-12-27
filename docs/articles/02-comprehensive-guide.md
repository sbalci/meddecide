# meddecide: Medical Decision Making in R

## Overview

This syntax overview illustrates core `meddecide` workflows using two
hypothetical datasets (`cancer_biomarker` and `diagnostic_data`).
Substitute your own data for these two examples. The agreement examples
use the bundled `histopathology` data. For all 15 analyses (including
`enhancedROC`, `decisioncompare`, `decisioncombine`, `cotest`,
`sequentialtests`, `nogoldstandard`, `decisioncurve`, and
`lassologistic`) and runnable code, see [Using meddecide in
R](https://www.serdarbalci.com/meddecide/articles/16-use-in-r.md).

Core areas illustrated below:

- **ROC Analysis**: Receiver Operating Characteristic curve analysis
  with optimal cutpoint determination
- **Diagnostic Test Evaluation**: Sensitivity, specificity, predictive
  values, and likelihood ratios
- **Interrater Reliability**: Cohen’s kappa and Fleiss’ kappa for
  agreement analysis
- **Power Analysis**: Sample size calculations for kappa statistics

------------------------------------------------------------------------

## Vignette 1: ROC Analysis with `psychopdaROC`

### Introduction

ROC (Receiver Operating Characteristic) analysis is fundamental in
evaluating diagnostic tests. The `psychopdaROC` function provides
comprehensive ROC analysis with multiple methods for determining optimal
cutpoints.

### Basic Usage

Use `run = TRUE` to execute the selected analyses, including the
intensive options below. In jamovi, click **Run selected analyses**
after changing those settings. To overlay several curves, enable both
`plotROC` and `combinePlots`.

\
`# cancer_biomarker is a hypothetical data frame; replace it with your own`\
`# Basic ROC analysis`\
`roc_result`` ``<-`` `[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``cancer_biomarker``,`\
`  dependentVars ``=`` ``"PSA"``,           ``# Test variable`\
`  classVar ``=`` ``"cancer_status"``,      ``# Binary outcome (0/1)`\
`  positiveClass ``=`` ``"1"``,             ``# Which level is positive`\
`  negativeClass ``=`` ``"0"``              ``# Which level is negative (both are required)`\
`)`

For the assumptions and interpretation of all 15 analyses, see [Choosing
and interpreting an
analysis](https://www.serdarbalci.com/meddecide/articles/17-methods-and-interpretation.md).
The hypothetical `cancer_biomarker` data below are pseudocode; use the
bundled `roc_example.csv` in the [executable ROC
introduction](https://www.serdarbalci.com/meddecide/articles/03-roc-analysis.md)
for a runnable example.

### Understanding ROC Curves

An ROC curve plots sensitivity (true positive rate) against
1-specificity (false positive rate) across all possible cutpoints. The
area under the curve (AUC) summarizes rank discrimination. The following
labels are informal conventions, not clinical acceptance thresholds:

- AUC = 0.50: No discrimination (diagonal line)
- AUC 0.50 to \< 0.70: Poor discrimination
- AUC 0.70 to \< 0.80: Acceptable discrimination
- AUC 0.80 to \< 0.90: Excellent discrimination
- AUC \>= 0.90: Outstanding discrimination

### Optimal Cutpoint Methods

The package offers several methods to determine optimal cutpoints:

\
`# Method 1: Maximize Youden's Index (default)`\
`roc_youden`` ``<-`` `[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``cancer_biomarker``,`\
`  dependentVars ``=`` ``"PSA"``,`\
`  classVar ``=`` ``"cancer_status"``,`\
`  positiveClass ``=`` ``"1"``,`\
`  negativeClass ``=`` ``"0"``,`\
`  method ``=`` ``"maximize_metric"``,`\
`  metric ``=`` ``"youden"``  ``# Sensitivity + Specificity - 1`\
`)`\
\
`# Method 2: Cost-benefit optimization`\
`roc_cost`` ``<-`` `[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``cancer_biomarker``,`\
`  dependentVars ``=`` ``"PSA"``,`\
`  classVar ``=`` ``"cancer_status"``,`\
`  positiveClass ``=`` ``"1"``,`\
`  negativeClass ``=`` ``"0"``,`\
`  method ``=`` ``"oc_cost_ratio"``,`\
`  costratioFP ``=`` ``2.5``  ``# False positives cost 2.5x more than false negatives`\
`)`\
\
`# Method 3: Equal sensitivity and specificity`\
`roc_equal`` ``<-`` `[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``cancer_biomarker``,`\
`  dependentVars ``=`` ``"PSA"``,`\
`  classVar ``=`` ``"cancer_status"``,`\
`  positiveClass ``=`` ``"1"``,`\
`  negativeClass ``=`` ``"0"``,`\
`  method ``=`` ``"oc_equal_sens_spec"`\
`)`

### Comparing Multiple Tests

\
`# Compare multiple biomarkers`\
`roc_comparison`` ``<-`` `[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``cancer_biomarker``,`\
`  dependentVars ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"PSA"``, ``"CA125"``, ``"CEA"``)``,  ``# Multiple tests`\
`  classVar ``=`` ``"cancer_status"``,`\
`  positiveClass ``=`` ``"1"``,`\
`  negativeClass ``=`` ``"0"``,`\
`  plotROC ``=`` ``TRUE``,`\
`  combinePlots ``=`` ``TRUE``,        ``# Show all curves in one plot`\
`  delongTest ``=`` ``TRUE``           ``# Statistical comparison of AUCs`\
`)`

### Advanced Features

\
`# Bootstrap confidence intervals`\
`roc_bootstrap`` ``<-`` `[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``cancer_biomarker``,`\
`  dependentVars ``=`` ``"PSA"``,`\
`  classVar ``=`` ``"cancer_status"``,`\
`  positiveClass ``=`` ``"1"``,`\
`  negativeClass ``=`` ``"0"``,`\
`  bootstrapCI ``=`` ``TRUE``,`\
`  bootstrapReps ``=`` ``2000`\
`)`\
\
`# Partial AUC (focus on high specificity region)`\
`roc_partial`` ``<-`` `[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``cancer_biomarker``,`\
`  dependentVars ``=`` ``"PSA"``,`\
`  classVar ``=`` ``"cancer_status"``,`\
`  positiveClass ``=`` ``"1"``,`\
`  negativeClass ``=`` ``"0"``,`\
`  partialAUC ``=`` ``TRUE``,`\
`  partialAUCfrom ``=`` ``0.8``,  ``# Specificity range 80-100%`\
`  partialAUCto ``=`` ``1.0`\
`)`\
\
`# Net Reclassification Index (NRI) and IDI`\
`roc_nri`` ``<-`` `[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``cancer_biomarker``,`\
`  dependentVars ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"PSA"``, ``"NewBiomarker"``)``,`\
`  classVar ``=`` ``"cancer_status"``,`\
`  positiveClass ``=`` ``"1"``,`\
`  negativeClass ``=`` ``"0"``,`\
`  calculateIDI ``=`` ``TRUE``,`\
`  calculateNRI ``=`` ``TRUE``,`\
`  refVar ``=`` ``"PSA"``,  ``# Compare NewBiomarker against PSA`\
`  nriThresholds ``=`` ``"0.2,0.5"``  ``# Risk categories: <20%, 20-50%, >50%`\
`)`

### Visualization Options

\
`# Publication-ready plots`\
`roc_publication`` ``<-`` `[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``cancer_biomarker``,`\
`  dependentVars ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"PSA"``, ``"CA125"``)``,`\
`  classVar ``=`` ``"cancer_status"``,`\
`  positiveClass ``=`` ``"1"``,`\
`  negativeClass ``=`` ``"0"``,`\
`  plotROC ``=`` ``TRUE``,`\
`  combinePlots ``=`` ``TRUE``,`\
`  cleanPlot ``=`` ``TRUE``,           ``# Clean plot for publications`\
`  showOptimalPoint ``=`` ``TRUE``,    ``# Mark optimal cutpoint`\
`  legendPosition ``=`` ``"bottom"`\
`)`\
\
`# Additional diagnostic plots`\
`roc_diagnostic`` ``<-`` `[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  run ``=`` ``TRUE``,`\
`  data ``=`` ``cancer_biomarker``,`\
`  dependentVars ``=`` ``"PSA"``,`\
`  classVar ``=`` ``"cancer_status"``,`\
`  positiveClass ``=`` ``"1"``,`\
`  negativeClass ``=`` ``"0"``,`\
`  showCriterionPlot ``=`` ``TRUE``,   ``# Sensitivity/Specificity vs threshold`\
`  showPrevalencePlot ``=`` ``TRUE``,  ``# PPV/NPV vs prevalence`\
`  showDotPlot ``=`` ``TRUE``          ``# Distribution by class`\
`)`

------------------------------------------------------------------------

## Vignette 2: Diagnostic Test Evaluation with `decision`

### Introduction

The `decision` function evaluates diagnostic test performance against a
gold standard, calculating sensitivity, specificity, predictive values,
and likelihood ratios.

### Basic Analysis

\
`# Evaluate a new rapid test against gold standard`\
`decision_result`` ``<-`` `[`decision`](https://www.serdarbalci.com/meddecide/reference/decision.md)`(`\
`  data ``=`` ``diagnostic_data``,`\
`  gold ``=`` ``"pcr_result"``,        ``# Gold standard test`\
`  goldPositive ``=`` ``"positive"``,   ``# Positive level of gold standard`\
`  goldNegative ``=`` ``"negative"``,   ``# Negative level of gold standard`\
`  newtest ``=`` ``"rapid_test"``,      ``# New test to evaluate`\
`  testPositive ``=`` ``"positive"``,   ``# Positive level of new test`\
`  testNegative ``=`` ``"negative"``    ``# Negative level of new test`\
`)`

### Understanding the Output

The function provides:

1.  **Confusion Matrix**: True positives, false positives, true
    negatives, false negatives
2.  **Performance Metrics**:
    - Sensitivity: Proportion of true positives correctly identified
    - Specificity: Proportion of true negatives correctly identified
    - PPV: Probability of disease given positive test
    - NPV: Probability of no disease given negative test
    - Likelihood ratios: How much a test result changes disease
      probability

### Using Prior Probability

When the study population differs from the target population:

\
`# Adjust for population prevalence`\
`decision_adjusted`` ``<-`` `[`decision`](https://www.serdarbalci.com/meddecide/reference/decision.md)`(`\
`  data ``=`` ``diagnostic_data``,`\
`  gold ``=`` ``"pcr_result"``,`\
`  goldPositive ``=`` ``"positive"``,`\
`  goldNegative ``=`` ``"negative"``,`\
`  newtest ``=`` ``"rapid_test"``,`\
`  testPositive ``=`` ``"positive"``,`\
`  testNegative ``=`` ``"negative"``,`\
`  pp ``=`` ``TRUE``,                  ``# Use prior probability`\
`  pprob ``=`` ``0.05``                ``# 5% prevalence in general population`\
`)`

### Confidence Intervals

\
`# Add 95% confidence intervals`\
`decision_ci`` ``<-`` `[`decision`](https://www.serdarbalci.com/meddecide/reference/decision.md)`(`\
`  data ``=`` ``diagnostic_data``,`\
`  gold ``=`` ``"pcr_result"``,`\
`  goldPositive ``=`` ``"positive"``,`\
`  goldNegative ``=`` ``"negative"``,`\
`  newtest ``=`` ``"rapid_test"``,`\
`  testPositive ``=`` ``"positive"``,`\
`  testNegative ``=`` ``"negative"``,`\
`  ci ``=`` ``TRUE``                   ``# Calculate confidence intervals`\
`)`

### Fagan Nomogram

Visualize how test results change disease probability:

\
`# Create Fagan nomogram`\
`decision_fagan`` ``<-`` `[`decision`](https://www.serdarbalci.com/meddecide/reference/decision.md)`(`\
`  data ``=`` ``diagnostic_data``,`\
`  gold ``=`` ``"pcr_result"``,`\
`  goldPositive ``=`` ``"positive"``,`\
`  goldNegative ``=`` ``"negative"``,`\
`  newtest ``=`` ``"rapid_test"``,`\
`  testPositive ``=`` ``"positive"``,`\
`  testNegative ``=`` ``"negative"``,`\
`  fagan ``=`` ``TRUE``                ``# Generate Fagan nomogram`\
`)`

------------------------------------------------------------------------

## Vignette 3: Decision Calculator with `decisioncalculator`

### Introduction

When you have summary statistics instead of raw data, use
`decisioncalculator`.

### Basic Usage

\
`# From a published 2x2 table`\
`calc_result`` ``<-`` `[`decisioncalculator`](https://www.serdarbalci.com/meddecide/reference/decisioncalculator.md)`(`\
`  TP ``=`` ``85``,    ``# True positives`\
`  FP ``=`` ``15``,    ``# False positives  `\
`  FN ``=`` ``10``,    ``# False negatives`\
`  TN ``=`` ``90``     ``# True negatives`\
`)`

### Adjusting for Prevalence

\
`# Adjust for different population prevalence`\
`calc_adjusted`` ``<-`` `[`decisioncalculator`](https://www.serdarbalci.com/meddecide/reference/decisioncalculator.md)`(`\
`  TP ``=`` ``85``,`\
`  FP ``=`` ``15``,`\
`  FN ``=`` ``10``,`\
`  TN ``=`` ``90``,`\
`  pp ``=`` ``TRUE``,`\
`  pprob ``=`` ``0.02``  ``# 2% prevalence in screening population`\
`)`

### Interpreting Results

The calculator provides: - **Accuracy**: Overall correct classification
rate - **Prevalence**: Disease frequency in the study - **Post-test
probabilities**: Updated disease probability after testing -
**Likelihood ratios**: Diagnostic test strength

------------------------------------------------------------------------

## Vignette 4: Interrater Reliability with `agreement`

### Introduction

The `agreement` function assesses how well multiple raters agree when
classifying the same subjects. Run this section in order. The first
comparison uses the three ordered levels in `Rater A` and `Rater B` for
all 250 cases.

\
[`library`](https://rdrr.io/r/base/library.html)`(`[`meddecide`](https://github.com/sbalci/ClinicoPathJamoviModule/)`)`\
[`data`](https://rdrr.io/r/utils/data.html)`(``"histopathology"``, package ``=`` ``"meddecide"``)`\
`pathology_data`` ``<-`` ``histopathology``[`[`c`](https://rdrr.io/r/base/c.html)`(``"Rater A"``, ``"Rater B"``)``]`\
`pathology_data``[``]`` ``<-`` `[`lapply`](https://rdrr.io/r/base/lapply.html)`(``pathology_data``, ``ordered``, levels ``=`` ``1``:``3``)`

### Two Raters (Cohen’s Kappa)

\
`kappa_result`` ``<-`` `[`agreement`](https://www.serdarbalci.com/meddecide/reference/agreement.md)`(`\
`  data ``=`` ``pathology_data``,`\
`  vars ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Rater A"``, ``"Rater B"``)`\
`)`\
`kappa_result``$``irrtable``$``asDF`

### Descriptive bands adapted from Landis and Koch

Use a prespecified protocol to judge clinical acceptability.

- κ \< 0.00: Poor agreement
- 0.00 to \< 0.20: Slight agreement
- 0.20 to \< 0.40: Fair agreement
- 0.40 to \< 0.60: Moderate agreement
- 0.60 to \< 0.80: Substantial agreement
- 0.80 to 1.00: Almost perfect agreement

### Weighted Kappa for Ordinal Data

\
`# Give adjacent categories more credit than disagreements two levels apart.`\
`weighted_kappa`` ``<-`` `[`agreement`](https://www.serdarbalci.com/meddecide/reference/agreement.md)`(`\
`  data ``=`` ``pathology_data``,`\
`  vars ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Rater A"``, ``"Rater B"``)``,`\
`  wght ``=`` ``"squared"`\
`)`\
`weighted_kappa``$``irrtable``$``asDF`

The same 58.8% of cases have identical grades in both analyses. Kappa
changes from 0.384 to 0.401 because the weighted calculation gives
partial credit for adjacent grades.

### Multiple Raters (Fleiss’ Kappa)

The three binary raters use a different scale. One rating is missing.
Keep the same 249 complete cases for both panel coefficients.

\
`panel`` ``<-`` ``histopathology``[`[`c`](https://rdrr.io/r/base/c.html)`(``"Rater 1"``, ``"Rater 2"``, ``"Rater 3"``)``]`\
`panel`` ``<-`` ``panel``[`[`complete.cases`](https://rdrr.io/r/stats/complete.cases.html)`(``panel``)``, ``]`\
`fleiss_kappa`` ``<-`` `[`agreement`](https://www.serdarbalci.com/meddecide/reference/agreement.md)`(`\
`  data ``=`` ``panel``,`\
`  vars ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Rater 1"``, ``"Rater 2"``, ``"Rater 3"``)`\
`)`\
`fleiss_kappa``$``irrtable``$``asDF`

### Conger’s kappa

With three or more raters, `exct = TRUE` uses each rater’s category
frequencies to estimate chance agreement. This option selects [Conger’s
coefficient](https://doi.org/10.1037/0033-2909.88.2.322). It does not
provide an exact small-sample test.

\
`conger_kappa`` ``<-`` `[`agreement`](https://www.serdarbalci.com/meddecide/reference/agreement.md)`(`\
`  data ``=`` ``panel``,`\
`  vars ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Rater 1"``, ``"Rater 2"``, ``"Rater 3"``)``,`\
`  exct ``=`` ``TRUE`\
`)`\
`conger_kappa``$``irrtable``$``asDF`

All three raters agree on 76.3% of the complete cases. Fleiss’ kappa is
0.658 and Conger’s kappa is 0.659. The difference reflects how each
coefficient estimates chance agreement.

------------------------------------------------------------------------

## Vignette 5: Power Analysis for Kappa with `kappaSizePower`

### Introduction

Plan sample sizes for interrater reliability studies.

### Basic Sample Size Calculation

\
`# Sample size for binary outcome`\
`sample_size`` ``<-`` `[`kappaSizePower`](https://www.serdarbalci.com/meddecide/reference/kappaSizePower.md)`(`\
`  outcome ``=`` ``"2"``,           ``# Binary outcome`\
`  kappa0 ``=`` ``0.4``,           ``# Null hypothesis: fair agreement`\
`  kappa1 ``=`` ``0.6``,           ``# Alternative: moderate agreement`\
`  props ``=`` ``"0.3, 0.7"``,     ``# 30% positive, 70% negative`\
`  raters ``=`` ``"2"``,           ``# Two raters`\
`  alpha ``=`` ``0.05``,           ``# Type I error rate`\
`  power ``=`` ``0.80``            ``# Statistical power`\
`)`

### Multiple Categories

\
`# Sample size for 3-category outcome`\
`sample_size_3cat`` ``<-`` `[`kappaSizePower`](https://www.serdarbalci.com/meddecide/reference/kappaSizePower.md)`(`\
`  outcome ``=`` ``"3"``,`\
`  kappa0 ``=`` ``0.4``,`\
`  kappa1 ``=`` ``0.6``,`\
`  props ``=`` ``"0.2, 0.5, 0.3"``,  ``# Category proportions`\
`  raters ``=`` ``"2"``,`\
`  alpha ``=`` ``0.05``,`\
`  power ``=`` ``0.80`\
`)`

### Multiple Raters

\
`# Sample size for 3 raters`\
`sample_size_3raters`` ``<-`` `[`kappaSizePower`](https://www.serdarbalci.com/meddecide/reference/kappaSizePower.md)`(`\
`  outcome ``=`` ``"2"``,`\
`  kappa0 ``=`` ``0.4``,`\
`  kappa1 ``=`` ``0.6``,`\
`  props ``=`` ``"0.4, 0.6"``,`\
`  raters ``=`` ``"3"``,             ``# Three raters`\
`  alpha ``=`` ``0.05``,`\
`  power ``=`` ``0.80`\
`)`

------------------------------------------------------------------------

## Vignette 6: Confidence Interval Approach with `kappaSizeCI`

### Introduction

Calculate sample size based on desired confidence interval width.

### Basic Usage

\
`# Sample size for precise kappa estimation`\
`ci_sample_size`` ``<-`` `[`kappaSizeCI`](https://www.serdarbalci.com/meddecide/reference/kappaSizeCI.md)`(`\
`  outcome ``=`` ``"2"``,`\
`  kappa0 ``=`` ``0.6``,      ``# Expected kappa`\
`  kappaL ``=`` ``0.4``,      ``# Lower CI bound`\
`  kappaU ``=`` ``0.8``,      ``# Upper CI bound`\
`  props ``=`` ``"0.2, 0.8"``,`\
`  raters ``=`` ``"2"``,`\
`  alpha ``=`` ``0.05`\
`)`

### Planning for Publication

\
`# Narrow CI for publication standards`\
`publication_size`` ``<-`` `[`kappaSizeCI`](https://www.serdarbalci.com/meddecide/reference/kappaSizeCI.md)`(`\
`  outcome ``=`` ``"2"``,`\
`  kappa0 ``=`` ``0.7``,      ``# Expected substantial agreement`\
`  kappaL ``=`` ``0.6``,      ``# Lower bound still substantial`\
`  kappaU ``=`` ``0.8``,      ``# Upper bound`\
`  props ``=`` ``"0.3, 0.7"``,`\
`  raters ``=`` ``"2"``,`\
`  alpha ``=`` ``0.05`\
`)`

------------------------------------------------------------------------

## Vignette 7: Fixed Sample Size Analysis with `kappaSizeFixedN`

### Introduction

When sample size is predetermined, calculate the expected one-sided
lower goodness-of-fit confidence bound around the anticipated kappa.
This does not calculate power or guarantee the lower limit of a future
study interval.

### Usage

\
`# What kappa precision with 100 subjects?`\
`fixed_n_result`` ``<-`` `[`kappaSizeFixedN`](https://www.serdarbalci.com/meddecide/reference/kappaSizeFixedN.md)`(`\
`  outcome ``=`` ``"2"``,`\
`  kappa0 ``=`` ``0.5``,       ``# Expected kappa`\
`  props ``=`` ``"0.4, 0.6"``,`\
`  raters ``=`` ``"2"``,`\
`  alpha ``=`` ``0.05``,`\
`  n ``=`` ``100``             ``# Fixed sample size`\
`)`

### Feasibility Assessment

\
`# Check if available sample provides adequate precision`\
`feasibility`` ``<-`` `[`kappaSizeFixedN`](https://www.serdarbalci.com/meddecide/reference/kappaSizeFixedN.md)`(`\
`  outcome ``=`` ``"3"``,`\
`  kappa0 ``=`` ``0.6``,`\
`  props ``=`` ``"0.3, 0.4, 0.3"``,`\
`  raters ``=`` ``"2"``,`\
`  alpha ``=`` ``0.05``,`\
`  n ``=`` ``50``              ``# Available subjects`\
`)`

------------------------------------------------------------------------

## Best Practices

### 1. ROC Analysis

- Always verify positive class specification
- Consider clinical costs when choosing cutpoints
- Use bootstrap CIs for small samples
- Report both sensitivity and specificity at chosen cutpoint

### 2. Diagnostic Test Evaluation

- Account for spectrum bias in study design
- Adjust for target population prevalence
- Report confidence intervals
- Consider clinical context for interpretation

### 3. Interrater Reliability

- Use appropriate kappa variant (weighted for ordinal data)
- Ensure raters are properly trained
- Consider prevalence effects on kappa
- Report percentage agreement alongside kappa

### 4. Power Analysis

- Be realistic about expected agreement levels
- Consider dropout rates
- Account for category imbalance
- Plan for pilot studies when parameters uncertain

------------------------------------------------------------------------

## References

1.  DeLong ER, DeLong DM, Clarke-Pearson DL (1988). Comparing the areas
    under two or more correlated receiver operating characteristic
    curves: a nonparametric approach. Biometrics 44:837-845.

2.  Cohen J (1960). A coefficient of agreement for nominal scales.
    Educational and Psychological Measurement 20:37-46.

3.  Fleiss JL (1971). Measuring nominal scale agreement among many
    raters. Psychological Bulletin 76:378-382.

4.  Pencina MJ, D’Agostino RB Sr, D’Agostino RB Jr, Vasan RS (2008).
    Evaluating the added predictive ability of a new marker: from area
    under the ROC curve to reclassification and beyond. Statistics in
    Medicine 27:157-172.

5.  Fagan TJ (1975). Nomogram for Bayes theorem. New England Journal of
    Medicine 293:257.
