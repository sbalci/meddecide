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

## From raw data: `decision()`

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
level of both the reference standard and the test; all four are
required, so the analysis never guesses which level means “disease”.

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

## From counts: `decisioncalculator()`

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

### Zero-cell rule

When a 2 x 2 cell is zero,
[`decision()`](https://www.serdarbalci.com/meddecide/reference/decision.md)
and
[`decisioncalculator()`](https://www.serdarbalci.com/meddecide/reference/decisioncalculator.md)
apply one explicit rule: a likelihood ratio or DOR with an empty
denominator cell uses a 0.5 continuity adjustment; an empty numerator
cell gives an exact 0 with a one-sided `[0, U]` interval; and `0/0` or
an inverted small-arm ratio is left blank rather than fabricated.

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
