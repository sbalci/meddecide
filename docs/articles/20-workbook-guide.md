# Nine guided exercises in the meddecide Data Library

Choose **File → Open → Data Library → meddecide**. Open a workbook, use
**Save As** to make a copy, then click a result heading. Each heading
has its own settings. Change one option, check the result and restore
the saved value before comparing another option. The values below are
checkpoints for the teaching data. Select thresholds for a real study
independently.

The nine files contain 25 saved analyses. The names in code font are the
[R
arguments](https://www.serdarbalci.com/meddecide/articles/16-use-in-r.md)
behind the controls.

## 1. Histopathology Diagnostic and Agreement Examples

**Start with the two Medical Decision results.** In both, `Positive`
denotes the event in `Golden Standart` (the worksheet spelling) and
`New Test`. The 250 cases include 98 reference positives. Read the
counts before the percentages.

| Index test | Reference positive | Reference negative |
|------------|-------------------:|-------------------:|
| Positive   |                 70 |                 37 |
| Negative   |                 28 |                115 |

The first analysis uses the sample prevalence of 39.2%. The second sets
`pp = TRUE` and `pprob = 0.30`. Both give sensitivity 71.4% and
specificity 75.7%. PPV decreases from 65.4% to 55.7%. Check the
arithmetic below.

\
`sensitivity`` ``<-`` ``70`` ``/`` ``98`\
`specificity`` ``<-`` ``115`` ``/`` ``152`\
`target`` ``<-`` ``0.30`\
`ppv`` ``<-`` ``sensitivity`` ``*`` ``target`` ``/`\
`  ``(``sensitivity`` ``*`` ``target`` ``+`` ``(``1`` ``-`` ``specificity``)`` ``*`` ``(``1`` ``-`` ``target``)``)`\
[`round`](https://rdrr.io/r/base/Round.html)`(``100`` ``*`` `[`c`](https://rdrr.io/r/base/c.html)`(``sample_ppv ``=`` ``70`` ``/`` ``107``, target_ppv ``=`` ``ppv``)``, ``1``)`

    ## sample_ppv target_ppv 
    ##       65.4       55.7

The target calculation assumes the same sensitivity and specificity
apply in the target setting. The sample interval beside an observed
predictive value cannot be transferred to the new PPV.

**Explore the other seven results.**

- In the two `agreement` panels, compare three nominal readers with two
  ordinal readers. In the latter change `wght` from `squared` to
  `unweighted`. The cell counts stay fixed. The penalty for a one-grade
  disagreement changes.
- `decisioncalculator` takes its own TP, FP, FN and TN (90, 30, 20, 80).
  In the workload table `0.0001` means 0.01%. At that prevalence the
  expected number with disease is 0.1 per 1,000. Fractional expected
  counts are plausible over repeated screening rounds. The two
  additional cut-offs illustrate a trade-off, without a paired test. Set
  TP and FN to zero in both additional rows. Sensitivity is now
  undefined for both. The remaining estimate cannot establish a winner.
  Restore the four counts afterward.
- In `cotest`, compare conditional independence with `indep = FALSE`,
  `cond_dep_pos = 0.25` and `cond_dep_neg = 0.15`. Look at the
  probability after two positive results. Only the dependence
  assumptions have changed.
- In `sequentialtests`, compare `serial_positive` and `parallel`. Of
  1,000 people, 100 have the condition in this scenario. The first test
  identifies 95 true positives and 270 false positives. That sends 365
  people to the second test in the serial strategy. Parallel testing
  uses both tests on all 1,000. This is an assumed workflow, separate
  from the worksheet observations.

## 2. Imaging Tests Comparison

In `decisioncompare`, check each positive level separately. The
reference is Malignant, CT and MRI use Abnormal, and Biomarker uses
Elevated. The **Explanations** option is on. Compare paired sensitivity
among the 68 reference-positive cases and paired specificity among the
152 reference-negative cases in the Differences table. The main mid-p
McNemar table compares overall accuracy using cases where only one of
the two tests was correct. Switch off `pp` to return from 30% prevalence
to the sample fraction of 68/220. The mid-p results should stay fixed.

## 3. Screening and Confirmatory Testing

In `decisioncombine`, open **Tables**. Read **About this analysis**,
then compare the pattern frequencies and **Combinations vs each test
alone**. A positive first test with a negative second test meets the OR
rule but fails the AND rule. Count both discordant patterns separately
by reference status. OR cannot have lower sensitivity than AND on these
same complete cases. Unperformed confirmatory tests in a real screening
program must not be recoded as negatives.

## 4. Three Imperfect Tests Without a Gold Standard

In `nogoldstandard`, compare `method = "latent_class"` with
`"all_positive"`. The first uses 1,000 bootstrap draws and seed 42. Its
two-class model assumes conditional independence, which three binary
tests cannot establish. In the second, a case can meet the rule only if
each test is positive. Count the cases with three positive results. You
should find 44 of 190 (23.2%). Positive agreement would be 44/44 by
construction, so that cell is blank. If the count were zero, the same
cell would be undefined (0/0). Check the group count and note before
interpreting the blank. See the [worked
example](https://www.serdarbalci.com/meddecide/articles/12-nogoldstandard.md).

## 5. Thyroid Cytology Agreement (Bethesda)

In `agreement`, start with all five reader columns. The reference-like
column is deliberately outside the panel. All five readers agree on 25%
of 200 cases. Compare that with Fleiss’ kappa of about 0.433 and with
the ten reader pairs under `allPairsKappa`. Try removing one reader and
check which pair rows disappear. Exact unanimity, chance-adjusted
agreement and diagnostic accuracy answer different questions.

## 6. Cardiac Biomarker ROC

Keep MI as the positive class and the direction fixed. In `psychopdaROC`
compare `maximize_metric` with `maximize_loess_metric` for Youden’s
index. In the first panel check how many positive and negative cases
have values for all three markers. Those are the paired denominators for
DeLong’s test. Press **Run selected analyses** after editing either
setup. Compare cutpoints and AUC separately. Smoothing the cutpoint
objective can change the threshold without changing the ordering of
patients. In `enhancedROC` inspect the partial area for troponin between
specificities 0.80 and 1.00. A restricted area needs its integration
range and scale when reported. The fitted cutpoints still need
validation in independent patients.

## 7. Cardiac Risk Models

In `decisioncurve`, compare the focused range with the custom grid from
0.10 to 0.30 by 0.05. Find 0.20 in both. The enhanced model has net
benefit about 0.029, versus −0.080 for Treat All and zero for Treat
None. At 0.20 each false positive carries weight 0.20/0.80 = 0.25.
Changing the grid should preserve estimates at shared thresholds. The
second panel uses `ciBand = "simultaneous"`, 500 resamples and seed 42.
Its band addresses a curve over the grid. A paired difference between
models needs its own analysis.

## 8. PanNEN Classification

In `lassologistic`, PanNEC is the event. Check that both models use 194
complete cases, 10 folds and seed 123456. The one-standard-error rule
(`lambda.1se`) chooses a larger penalty than minimum deviance
(`lambda.min`). Compare coefficient magnitudes even when both retain
four predictors. The training AUC describes the fitting data. Assess a
locked model on new patients before drawing conclusions about predictive
performance elsewhere.

## 9. Kappa Study Planning

The single instruction row supplies no ratings. Change the options under
**Power → Power Analysis by meddecide**. All four designs use two
raters, proportions 0.20 and 0.80 and alpha 0.05.

| Question | Design | Saved result |
|----|----|---:|
| Expected two-sided limits | `kappaSizeCI`, anticipated 0.60, targets 0.40 and 0.80 | 118 subjects |
| Expected lower limit | `kappaSizeCI`, one-sided, target 0.40 | 83 subjects |
| Test a null kappa | `kappaSizePower`, null 0.40, alternative 0.60, power 0.80 | 241 subjects |
| Expected bound at fixed N | `kappaSizeFixedN`, anticipated 0.60, N = 100 | Lower bound 0.419 |

Change N to 200 in the final panel. The expected lower bound increases
from 0.419 to 0.475. The published formula summary also shows the
original package’s search in steps of 0.001, which gives 0.418 and 0.474
respectively. Compare the same output in both runs. Restore N to 100 to
recover the saved result. The realized interval will depend on the
future ratings. Notice that `kappa0` is the null value only in the power
analysis.

In the first panel, keep anticipated kappa at 0.60, change proportions
to `0.50, 0.50` and set the limits to 0.10 and 0.61. Read which target
determines the sample size. A small change in the upper target now has a
large effect. Restore the saved settings before comparing this panel
with the one-sided design.
