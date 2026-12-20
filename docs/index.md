# meddecide

**Medical Decision Analysis, Diagnostic Evaluation, and Reliability
Assessment for jamovi and R**

[![R-CMD-check](https://github.com/sbalci/meddecide/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/sbalci/meddecide/actions/workflows/R-CMD-check.yaml)
[![License: GPL (\>=
2)](https://img.shields.io/badge/License-GPL%20(%3E=%202)-blue.svg)](https://www.gnu.org/licenses/gpl-2.0)
[![jamovi
Module](https://img.shields.io/badge/jamovi-module-brightgreen.svg?logo=jamovi)](https://www.jamovi.org/)
[![Documentation](https://img.shields.io/badge/docs-pkgdown-blue.svg)](https://www.serdarbalci.com/meddecide/)

## Abstract

`meddecide` is a comprehensive R package and jamovi module bridging
statistical methodology and practical clinical decision-making. As the
diagnostic analytics and decision science engine of the **ClinicoPath**
ecosystem, it equips clinicians, pathologists, and biomedical
researchers with advanced tools for diagnostic test accuracy evaluation,
Decision Curve Analysis (DCA), ROC curve modeling, inter-rater
reliability assessment, regularized prediction modeling (LASSO
Logistic), and precision/power sample size planning—all accessible
through an intuitive graphical interface and reproducible R code.

------------------------------------------------------------------------

## 🎯 Analyses (15)

In jamovi, twelve analyses are under the **meddecide** menu and the
three kappa planners under **Power → Power Analysis by meddecide**. Menu
titles are given as they appear in jamovi.

| Menu (subgroup) | Analysis | R function | What it does |
|:---|:---|:---|:---|
| meddecide (Decision) | **Medical Decision** | `decision` | One test against a reference standard: sensitivity, specificity, predictive values (observed or at a prevalence you supply), likelihood ratios, diagnostic odds ratio and Youden’s index with 95% confidence intervals; a Fagan nomogram. A zero cell is handled by an explicit rule (a ratio with an empty numerator is exactly 0). |
| meddecide (Decision Calculators) | **Medical Decision Calculator** | `decisioncalculator` | The same measures from four 2 × 2 counts, with post-test probabilities and a Fagan nomogram. |
| meddecide (Decision Calculators) | **Co-Testing Analysis** | `cotest` | Two tests used together (for example HPV and cytology): joint sensitivity and specificity, under conditional independence or with a dependence you specify, and post-test probabilities. |
| meddecide (Decision Calculators) | **Sequential Testing Analysis** | `sequentialtests` | Two tests in sequence (serial, confirming positives or negatives) or in parallel: combined accuracy, predictive values and the number of people tested at each stage. |
| meddecide (Decision) | **Combine Medical Decision Tests** | `decisioncombine` | All result patterns and the AND/OR (serial/parallel) rules for two or three tests against a reference standard. |
| meddecide (Decision) | **Compare Medical Decision Tests** | `decisioncompare` | Two or three tests on the same patients: paired McNemar tests, paired differences in sensitivity and specificity (Newcombe), Cochran’s Q. |
| meddecide (Decision) | **Analysis Without Gold Standard** | `nogoldstandard` | Two-class latent model or fixed-prior penalized EM (at least three tests); reference rules describe agreement. Dependence diagnostics cannot establish conditional independence. |
| meddecide (Decision Curve Analysis) | **Decision Curve Analysis** | `decisioncurve` | Net benefit of risk models and clinical rules across threshold probabilities against treat all and treat none, interventions avoided, bootstrap intervals (pointwise or simultaneous). |
| meddecide (ROC) | **Clinical ROC Analysis** | `enhancedROC` | ROC curves, AUC with DeLong intervals, cut-points (Youden’s index, closest to top left, clinical presets), calibration and Brier score, frozen-model validation. |
| meddecide (ROC) | **Advanced ROC Analysis** | `psychopdaROC` | Cut-point methods from `cutpointr`, threshold tables, confusion matrices, partial AUC, pooling AUC across independent cohorts (fixed/DerSimonian–Laird random effects and forest plots), DeLong comparison of markers, NRI and IDI, bootstrap intervals. |
| meddecide (Agreement) | **Interrater Reliability** | `agreement` | Cohen’s, weighted and Fleiss’ kappa, Krippendorff’s alpha, Gwet’s AC1/AC2, ICC, Lin’s CCC, Bland–Altman, specific (positive/negative) agreement, rater clustering and more. |
| meddecide (Prediction Models) | **LASSO Logistic** | `lassologistic` | Penalized logistic regression (LASSO, ridge or elastic net) with cross-validated λ and a data-suitability check. |
| Power (Power Analysis by meddecide) | **Confidence Interval Approach for the Number of Subjects Required** | `kappaSizeCI` | Subjects needed so that the expected kappa confidence interval stays within the lower and upper limits you set. |
| Power (Power Analysis by meddecide) | **Power Approach for the Number of Subjects Required** | `kappaSizePower` | Subjects needed for a two-sided goodness-of-fit test of a null kappa, with power evaluated at the specified alternative. |
| Power (Power Analysis by meddecide) | **Lowest Expected Kappa for a Fixed Sample Size** | `kappaSizeFixedN` | Expected one-sided lower confidence bound around an anticipated kappa for a fixed number of subjects; this does not calculate power. |

Release checks distinguish regression tests, independent numerical
comparisons, native jamovi behavior, and clinical validation. A passing
comparison supports the methods and cases checked; it does not establish
correctness of every option or clinical validity in a new population.
See the [1.2.0 release
review](https://github.com/sbalci/meddecide/blob/master/docs/audit/RELEASE_READINESS_1.2.0_20261220.md).

------------------------------------------------------------------------

## Interpreting results

Sensitivity and specificity require a defensible reference standard and
representative cases. Predictive values depend on prevalence; a
case-control sampling fraction is not a population prevalence. Specify
the positive category and account for missing or indeterminate results.
Repeated slides or lesions from one patient do not become independent
patients.

An AUC or kappa label does not establish clinical acceptability.
Cutpoints selected on the analysis data have apparent performance;
validate a locked threshold or model in independent patients.
Cross-validation used to choose a penalty does not make the displayed
training AUC an external validation result. A decision curve needs
calibrated risks, a defined outcome and clinically justified thresholds;
its net benefit is not a count of lives saved.

The kappa planners use a common-correlation model and goodness-of-fit
inference. Their target is not automatically Cohen’s kappa with unequal
rater margins, a weighted kappa, or an ICC. Precision planning and power
planning answer different questions. See the [methods and interpretation
guide](https://www.serdarbalci.com/meddecide/articles/17-methods-and-interpretation.html).

## Teaching workbooks in jamovi

Open **File → Open → Data Library → meddecide** and select an example.
Read the note at the top, then click an analysis heading to inspect its
saved options. Use **Save As** to keep a copy for experimentation. After
changing an Advanced ROC setup, click **Run selected analyses** if
jamovi requests it.

| Data Library entry | What to compare in the saved analyses |
|:---|:---|
| **Histopathology Diagnostic and Agreement Examples** | Exact multi-rater agreement and quadratic two-rater kappa. Also compare observed and supplied prevalence, four-count cut-off and workload scenarios, co-testing dependence, and sequential versus parallel testing. [Workbook](https://github.com/sbalci/meddecide/blob/master/data/histopathologyMedicalDecision.omv) |
| **Thyroid Cytology Agreement (Bethesda)** | Five nominal raters, category-use summaries and all-pairs agreement. [Workbook](https://github.com/sbalci/meddecide/blob/master/data/thyroid_agreement_data.omv) |
| **Imaging Tests Comparison** | Three paired tests, mid-p McNemar tests, exact per-test intervals at sample prevalence and point predictive values at 30% target prevalence. [Workbook](https://github.com/sbalci/meddecide/blob/master/data/decisioncompare_imaging.omv) |
| **Screening and Confirmatory Testing** | Observed result patterns and accuracy of AND and OR rules from two tests measured on the same cases. [Workbook](https://github.com/sbalci/meddecide/blob/master/data/decisioncombine_screening.omv) |
| **Three Imperfect Tests Without a Gold Standard** | Latent-class estimates with bootstrap intervals and descriptive agreement against an all-positive reference rule. [Workbook](https://github.com/sbalci/meddecide/blob/master/data/nogoldstandard_validation.omv) · [Guide](https://github.com/sbalci/meddecide/blob/master/vignettes/nogoldstandard-validation-example.md) |
| **Cardiac Biomarker ROC** | Empirical and LOESS-smoothed Youden cutpoints, paired AUC comparison, and partial AUC in a high-specificity region. [Workbook](https://github.com/sbalci/meddecide/blob/master/data/psychopdaROC_cardiac.omv) |
| **Cardiac Risk Models** | Net benefit on two threshold grids, simultaneous bootstrap bands and interventions avoided. [Workbook](https://github.com/sbalci/meddecide/blob/master/data/dca_test_data.omv) |
| **PanNEN Classification** | The one-standard-error and minimum-error LASSO penalties using the same cross-validation folds. [Workbook](https://github.com/sbalci/meddecide/blob/master/data/lassologistic_pannen.omv) |
| **Kappa Study Planning** | Two-sided and one-sided precision targets, power at a specified alternative, and the expected lower confidence limit at fixed N. [Workbook](https://github.com/sbalci/meddecide/blob/master/data/kappa_study_planning.omv) |

The saved settings are for learning the analyses. Use study-specific
clinical thresholds, test-accuracy inputs, and validation data for your
own research.

## 🚀 Installation

### In jamovi (Recommended)

1.  Open **jamovi** 2.7.27 or later.
2.  Click the **Modules** (+) button in the top right corner, then
    **jamovi library**.
3.  Search for **meddecide** and click **Install**.

To install a build that is not yet in the library, download
`meddecide_<version>.jmo` from the [GitHub
releases](https://github.com/sbalci/meddecide/releases), then choose
**Modules → Sideload** in jamovi and select the file.

### As an R Package

\
`# Install development version from GitHub`\
`remotes``::`[`install_github`](https://remotes.r-lib.org/reference/install_github.html)`(``"sbalci/meddecide"``)`

------------------------------------------------------------------------

## 💡 Quick Start (R Interface)

Each R function takes the same options as the jamovi panel. Level
arguments (the positive and negative levels) are required; pass `NULL`
for one you do not use.

\
[`library`](https://rdrr.io/r/base/library.html)`(`[`meddecide`](https://github.com/sbalci/ClinicoPathJamoviModule/)`)`\
\
`# 1. One diagnostic test against a reference standard`\
[`data`](https://rdrr.io/r/utils/data.html)`(``"histopathology"``, package ``=`` ``"meddecide"``)`\
`histopathology``$``Reference`` ``<-`` `[`factor`](https://rdrr.io/r/base/factor.html)`(``histopathology``$``` `Golden Standart` ```, levels ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``1``, ``0``)``,`\
`                                   labels ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Disease"``, ``"No disease"``)``)`\
`histopathology``$``Test`` ``<-`` `[`factor`](https://rdrr.io/r/base/factor.html)`(``histopathology``$``` `New Test` ```, levels ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``1``, ``0``)``,`\
`                              labels ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Positive"``, ``"Negative"``)``)`\
`decision_res`` ``<-`` `[`decision`](https://www.serdarbalci.com/meddecide/reference/decision.md)`(`\
`  data ``=`` ``histopathology``,`\
`  gold ``=`` ``"Reference"``, goldPositive ``=`` ``"Disease"``, goldNegative ``=`` ``"No disease"``,`\
`  newtest ``=`` ``"Test"``, testPositive ``=`` ``"Positive"``, testNegative ``=`` ``"Negative"`\
`)`\
`decision_res``$``ratioTable`\
\
`# 2. Decision curve analysis of three risk models`\
[`data`](https://rdrr.io/r/utils/data.html)`(``"dca_test_data"``, package ``=`` ``"meddecide"``)`\
`dca_test_data``$``cardiac_event`` ``<-`` `[`factor`](https://rdrr.io/r/base/factor.html)`(``dca_test_data``$``cardiac_event``)`\
`dca_res`` ``<-`` `[`decisioncurve`](https://www.serdarbalci.com/meddecide/reference/decisioncurve.md)`(`\
`  data ``=`` ``dca_test_data``,`\
`  outcome ``=`` ``"cardiac_event"``, outcomePositive ``=`` ``"Yes"``,`\
`  models ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"basic_model"``, ``"enhanced_model"``, ``"biomarker_model"``)``,`\
`  decisionRulePositive ``=`` ``NULL`\
`)`\
\
`# 3. Agreement between two raters (Cohen's kappa)`\
`histopathology``$``` `Rater 1` ``` ``<-`` `[`factor`](https://rdrr.io/r/base/factor.html)`(``histopathology``$``` `Rater 1` ```)`\
`histopathology``$``` `Rater 2` ``` ``<-`` `[`factor`](https://rdrr.io/r/base/factor.html)`(``histopathology``$``` `Rater 2` ```)`\
`agreement_res`` ``<-`` `[`agreement`](https://www.serdarbalci.com/meddecide/reference/agreement.md)`(``data ``=`` ``histopathology``, vars ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Rater 1"``, ``"Rater 2"``)``)`\
`agreement_res``$``irrtable`\
\
`# 4. Plan expected goodness-of-fit CI limits around anticipated kappa 0.80`\
`# This does not guarantee that a realized interval lies within [0.70, 0.90].`\
[`kappaSizeCI`](https://www.serdarbalci.com/meddecide/reference/kappaSizeCI.md)`(``outcome ``=`` ``"2"``, kappa0 ``=`` ``0.80``, kappaL ``=`` ``0.70``, kappaU ``=`` ``0.90``,`\
`            props ``=`` ``"0.5, 0.5"``, raters ``=`` ``"2"``, alpha ``=`` ``0.05``)`

------------------------------------------------------------------------

## 📖 Documentation & Resources

- **Module Website & Vignettes**:
  <https://www.serdarbalci.com/meddecide/>
- **ClinicoPath Umbrella Ecosystem**:
  <https://www.serdarbalci.com/ClinicoPathJamoviModule/>
- **GitHub Repository**: <https://github.com/sbalci/meddecide/>
- **Issue Tracking & Feedback**: [GitHub
  Issues](https://github.com/sbalci/ClinicoPathJamoviModule/issues)

------------------------------------------------------------------------

## Citation

If you use meddecide in your research or publications, please cite:

``` bibtex
@manual{balci2026meddecide,
  title  = {meddecide: Medical Decision and Reliability Analysis for jamovi},
  author = {Serdar Balci},
  year   = {2026},
  note   = {Part of the ClinicoPath ecosystem},
  url    = {https://www.serdarbalci.com/meddecide/},
  doi    = {10.5281/zenodo.3997188}
}
```

## License

meddecide is licensed under GPL (\>= 2). The jamovi library submission
uses the OSL-3.0 option for `pander`, a dependency of `epiR`. The module
archive includes the OSL-3.0 license text shipped with `pander`.
[meddecide license](https://www.serdarbalci.com/meddecide/LICENSE.md) ·
[Open Software License 3.0](https://opensource.org/license/OSL-3.0)
