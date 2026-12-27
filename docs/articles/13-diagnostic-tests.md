# Diagnostic Test Evaluation

This article shows the two basic diagnostic-accuracy analyses:

- **Medical Decision**
  ([`decision()`](https://www.serdarbalci.com/meddecide/reference/decision.md),
  **meddecide \> Decision**) works from raw data: one column for the
  reference standard, one for the test.
- **Medical Decision Calculator**
  ([`decisioncalculator()`](https://www.serdarbalci.com/meddecide/reference/decisioncalculator.md),
  **meddecide \> Decision Calculators**) works from the four cell
  counts.

## Try the saved analyses in jamovi

Open **Histopathology Diagnostic and Agreement Examples** from the
meddecide Data Library. In **Medical Decision**, inspect the positive
and negative levels selected for the reference and index test. Read the
four counts in the recoded table before interpreting the rates. Both
saved analyses include intervals. The second uses **Known population
prevalence** at 0.30. The worksheet has 70 true positives, 28 false
negatives, 37 false positives and 115 true negatives. The sample PPV is
70/107. At 30% prevalence the main table gives 55.7%. The interval table
still refers to the sample. A target PPV paired with a sample PPV
interval would describe two different populations.

The **Medical Decision Calculator** has separate example counts. To
reproduce the worksheet, enter the four numbers above by their labels
and match the prevalence setting. Supplying prevalence changes PPV, NPV
and the calculator’s F1 score. MCC and Youden’s index continue to
describe the entered counts. The calculator omits PPV and NPV intervals
at a supplied prevalence.

In the original calculator, compare the two additional cut-offs. These
are descriptive scenarios. A paired comparison requires the joint
results. Under **Observed and projected workload**, inspect 1,000 people
at prevalences 0.0001, 0.001 and 0.01. Fractional expected counts are
possible because the projection assumes transportable sensitivity and
specificity.

## From raw data

Use
[`decision()`](https://www.serdarbalci.com/meddecide/reference/decision.md)
when each observation has separate reference and index-test columns.

A tiny example file ships with the package.

\
`df_dec`` ``<-`` `[`read.csv`](https://rdrr.io/r/utils/read.table.html)`(`[`system.file`](https://rdrr.io/r/base/system.file.html)`(``"extdata"``, ``"decision_example.csv"``, package ``=`` ``"meddecide"``)``)`\
`df_dec``$``gold``    ``<-`` `[`factor`](https://rdrr.io/r/base/factor.html)`(``df_dec``$``gold``)`\
`df_dec``$``newtest`` ``<-`` `[`factor`](https://rdrr.io/r/base/factor.html)`(``df_dec``$``newtest``)`\
[`str`](https://rdrr.io/r/utils/str.html)`(``df_dec``)`\
`#> 'data.frame':    10 obs. of  2 variables:`\
`#>  $ newtest: Factor w/ 2 levels "0","1": 2 2 1 2 1 1 2 1 1 2`\
`#>  $ gold   : Factor w/ 2 levels "0","1": 2 1 2 2 1 1 2 2 1 1`

Columns are passed **by name**. Name the positive *and* the negative
level of both the reference standard and the test. Passing all four
levels makes the definition of a positive result explicit. The
disease-reference mode requires both reference levels and both test
levels to be observed after exclusions. If both reference groups are
present but every valid test result is the same, tabulate the four
counts, including the two zero cells, and use
[`decisioncalculator()`](https://www.serdarbalci.com/meddecide/reference/decisioncalculator.md).
It can report sensitivity and specificity and marks the affected
predictive value and likelihood ratio as undefined.

\
`res`` ``<-`` `[`decision`](https://www.serdarbalci.com/meddecide/reference/decision.md)`(`\
`  data ``=`` ``df_dec``,`\
`  gold ``=`` ``"gold"``,`\
`  goldPositive ``=`` ``"1"``,`\
`  goldNegative ``=`` ``"0"``,`\
`  newtest ``=`` ``"newtest"``,`\
`  testPositive ``=`` ``"1"``,`\
`  testNegative ``=`` ``"0"``,`\
`  ci ``=`` ``TRUE`\
`)`\
`res``$``cTable``$``asDF``      ``# 2 x 2 table`\
`#>                       newtest GP GN Total`\
`#> "Test Positive" Test Positive  3  2     5`\
`#> "Test Negative" Test Negative  2  3     5`\
`#> "Total"                 Total  5  5    10`\
`res``$``ratioTable``$``asDF``  ``# sensitivity, specificity, PPV, NPV, likelihood ratios`\
`#>     tablename Sens Spec AccurT PrevalenceD PPV NPV LRP       LRN`\
`#> "1"        NA  0.6  0.6    0.6         0.5 0.6 0.6 1.5 0.6666667`\
`res``$``epirTable_ratio``$``asDF``  ``# sensitivity, specificity, PPV, NPV with 95% CIs (ci = TRUE)`\
`#>                         statsnames est     lower    upper`\
`#> "se"                   Sensitivity 0.6 0.1466328 0.947255`\
`#> "sp"                   Specificity 0.6 0.1466328 0.947255`\
`#> "pv.pos" Positive predictive value 0.6 0.1466328 0.947255`\
`#> "pv.neg" Negative predictive value 0.6 0.1466328 0.947255`

With only 10 cases the confidence intervals are very wide; the example
only shows the mechanics.

## From counts

\
`calc`` ``<-`` `[`decisioncalculator`](https://www.serdarbalci.com/meddecide/reference/decisioncalculator.md)`(``TP ``=`` ``90``, FN ``=`` ``10``, TN ``=`` ``80``, FP ``=`` ``20``,`\
`                           ci ``=`` ``TRUE``, fagan ``=`` ``TRUE``)`\
`calc``$``epirTable_ratio``$``asDF``  ``# estimates with 95% confidence intervals`\
`#>                                                        statsnames       est`\
`#> "ap"                                          Apparent prevalence 0.5500000`\
`#> "tp"                 Reference-standard prevalence in this sample 0.5000000`\
`#> "se"                                             Test sensitivity 0.9000000`\
`#> "sp"                                             Test specificity 0.8000000`\
`#> "diag.ac"                                     Diagnostic accuracy 0.8500000`\
`#> "pv.pos"                                Positive predictive value 0.8181818`\
`#> "pv.neg"                                Negative predictive value 0.8888889`\
`#> "p.rout"            Proportion of subjects with outcome ruled out 0.4500000`\
`#> "p.rin"              Proportion of subjects with outcome ruled in 0.5500000`\
`#> "p.tpdn"      False-positive rate among outcome-negative subjects 0.2000000`\
`#> "p.tndp"      False-negative rate among outcome-positive subjects 0.1000000`\
`#> "p.dntp"  False-discovery proportion among test-positive subjects 0.1818182`\
`#> "p.dptn"   False-omission proportion among test-negative subjects 0.1111111`\
`#>                lower     upper`\
`#> "ap"      0.47824931 0.6202464`\
`#> "tp"      0.42865843 0.5713416`\
`#> "se"      0.82377740 0.9509953`\
`#> "sp"      0.70815731 0.8733444`\
`#> "diag.ac" 0.79284130 0.8964505`\
`#> "pv.pos"  0.73325967 0.8852586`\
`#> "pv.neg"  0.80514136 0.9454144`\
`#> "p.rout"  0.37975359 0.5217507`\
`#> "p.rin"   0.47824931 0.6202464`\
`#> "p.tpdn"  0.12665555 0.2918427`\
`#> "p.tndp"  0.04900469 0.1762226`\
`#> "p.dntp"  0.11474139 0.2667403`\
`#> "p.dptn"  0.05458560 0.1948586`\
`calc``$``plot1``                 ``# Fagan nomogram`

![](13-diagnostic-tests_files/figure-html/calculator-1.png)

The Fagan nomogram shows how a positive or negative result moves a
pre-test probability to a post-test probability through the likelihood
ratios. By default the pre-test probability is the observed prevalence
in the table; set `pp = TRUE` and `pprob` to transport PPV and NPV to a
known population prevalence:

\
`calc_rare`` ``<-`` `[`decisioncalculator`](https://www.serdarbalci.com/meddecide/reference/decisioncalculator.md)`(`\
`  TP ``=`` ``90``, FN ``=`` ``10``, TN ``=`` ``80``, FP ``=`` ``20``,`\
`  pp ``=`` ``TRUE``, pprob ``=`` ``0.02``,`\
`  showWorkload ``=`` ``TRUE``,`\
`  prevalenceScenarios ``=`` ``"0.001, 0.01, 0.02"`\
`)`\
`calc_rare``$``ratioTable``$``asDF`\
`#>     tablename Sens Spec AccurT PrevalenceD        PPV       NPV`\
`#> "1"  Measures  0.9  0.8   0.85        0.02 0.08411215 0.9974555`\
`#>     PostTestProbDisease PostTestProbNeg LRP   LRN`\
`#> "1"          0.08411215     0.002544529 4.5 0.125`\
`calc_rare``$``screeningWorkload``$``asDF`\
`#>        source    unit prevalence population   tp    fp   fn    tn flags`\
`#> "1"  Observed patient      0.500        200 90.0  20.0 10.0  80.0 110.0`\
`#> "2" Projected patient      0.020       1000 18.0 196.0  2.0 784.0 214.0`\
`#> "3" Projected patient      0.001       1000  0.9 199.8  0.1 799.2 200.7`\
`#> "4" Projected patient      0.010       1000  9.0 198.0  1.0 792.0 207.0`\
`#>             ppv       npv flags_per_1000 flags_per_detected tests_per_detected`\
`#> "1" 0.818181818 0.8888889          550.0           1.222222           2.222222`\
`#> "2" 0.084112150 0.9974555          214.0          11.888889          55.555556`\
`#> "3" 0.004484305 0.9998749          200.7         223.000000        1111.111111`\
`#> "4" 0.043478261 0.9987390          207.0          23.000000         111.111111`

### Reading the interval method

For integer counts the calculator uses exact binomial intervals for
observed proportions and approximate log-scale intervals for likelihood
ratios. For example, with 18 true positives, 2 false negatives, 6 false
positives and 34 true negatives, LR+ = (18/20)/(6/40) = 6. The 95%
interval is about 2.83 to 12.73. [Simel, Samsa and
Matchar](https://pubmed.ncbi.nlm.nih.gov/1941027/) describe the
likelihood-ratio method. Fractional frequencies provide point estimates
only, even when a weight is very close to an integer. The same
restriction applies when a table totals at least $`2^{53}`$. At that
scale, double-precision numbers can no longer distinguish every pair of
adjacent integer counts. Rescaling weights to look like smaller counts
changes the implied sample size and cannot recover a valid confidence
interval.

### Zero-cell rule

A likelihood ratio or diagnostic odds ratio with an empty denominator
and a non-empty numerator uses the Haldane–Anscombe adjustment of 0.5 to
all four cells. An empty numerator with a non-empty denominator gives an
observed ratio of zero. Its interval runs from zero to the upper limit
of the corresponding log-scale interval computed on the adjusted counts.
A `0/0` ratio is blank, as is an observed infinite ratio whose adjusted
estimate would be 1 or less.

The Fagan nomogram follows the displayed likelihood ratios. When one was
adjusted, the post-test probability read from the plot can differ from
the predictive value calculated from the observed counts. A zero or
undefined likelihood ratio can prevent the logarithmic plot from being
drawn.

The confidence intervals in these examples assume independent
observations. If a patient contributes multiple slides, blocks, or
lesions, the displayed intervals can understate uncertainty. Fractional
frequencies in the calculator support point estimates only because the
weighting design and effective sample size are unknown. Prespecify how
you will handle indeterminate and missing results and report their
denominators. [STARD 2015 explanation and
elaboration](https://doi.org/10.1136/bmjopen-2016-012799).

## See also

- [Comparing and Combining Diagnostic
  Tests](https://www.serdarbalci.com/meddecide/articles/14-decision-compare-combine.md)
  for two or three tests on the same patients
  ([`decisioncompare()`](https://www.serdarbalci.com/meddecide/reference/decisioncompare.md),
  [`decisioncombine()`](https://www.serdarbalci.com/meddecide/reference/decisioncombine.md)).
- [Co-Testing
  Analysis](https://www.serdarbalci.com/meddecide/articles/34-cotest-analysis.md)
  and [Sequential
  Testing](https://www.serdarbalci.com/meddecide/articles/36-sequential-testing-comprehensive.md)
  for calculator models of two tests.
- [Analysis Without Gold
  Standard](https://www.serdarbalci.com/meddecide/articles/12-nogoldstandard.md)
  when there is no reference standard.
