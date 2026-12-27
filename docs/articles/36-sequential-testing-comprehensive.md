# Sequential Testing Analysis: A Comprehensive Guide

## Introduction

The **Sequential Testing Analysis**
([`sequentialtests()`](https://www.serdarbalci.com/meddecide/reference/sequentialtests.md),
**meddecide \> Decision Calculators \> Sequential Testing Analysis**)
evaluates deterministic two-test diagnostic strategies: serial positive
(confirmation), serial negative (exclusion), and parallel testing.

Named scenarios, costs, and accuracy inputs below are illustrative
teaching assumptions, not clinical guidelines or validated pathways.
Combined accuracy assumes conditional independence between Test 1 and
Test 2 within disease groups, and sampling uncertainty in the entered
parameters is not propagated. See [Choosing and interpreting an
analysis](https://www.serdarbalci.com/meddecide/articles/17-methods-and-interpretation.md)
for clinical design requirements, and [Co-Testing
Analysis](https://www.serdarbalci.com/meddecide/articles/34-cotest-analysis.md)
([`cotest()`](https://www.serdarbalci.com/meddecide/reference/cotest.md))
when conditional dependence between simultaneous tests must be modeled.

## The Three Core Strategies

1.  **Serial Positive Testing (`strategy = "serial_positive"`,
    confirmation / AND rule):**
    - Perform Test 2 only when Test 1 is positive; overall positive only
      if both tests are positive.
    - Combined sensitivity = $`\text{Se}_1 \times \text{Se}_2`$ (lower
      than either test alone).
    - Combined specificity =
      $`\text{Sp}_1 + (1 - \text{Sp}_1) \times \text{Sp}_2`$ (higher
      than either test alone).
    - Reduces false positives and saves second-stage testing on Test 1
      negatives.
2.  **Serial Negative Testing (`strategy = "serial_negative"`, exclusion
    / OR rule):**
    - Perform Test 2 only when Test 1 is negative; overall positive if
      either test is positive.
    - Combined sensitivity =
      $`\text{Se}_1 + (1 - \text{Se}_1) \times \text{Se}_2`$ (higher
      than either test alone).
    - Combined specificity = $`\text{Sp}_1 \times \text{Sp}_2`$ (lower
      than either test alone).
    - Reduces false negatives and saves second-stage testing on Test 1
      positives.
3.  **Parallel Testing (`strategy = "parallel"`, simultaneous OR
    rule):**
    - Perform both tests on all subjects; overall positive if either
      test is positive.
    - Has the same combined sensitivity and specificity as serial
      negative testing under conditional independence, but tests 100% of
      the cohort with both assays.

\
`guidelines`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  Strategy ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Serial Positive"``, ``"Serial Negative"``, ``"Parallel"``)``,`\
``   `Positive Rule`  ```=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Both tests positive (AND)"``, ``"At least one test positive (OR)"``, ``"At least one test positive (OR)"``)``,`\
``   `Sensitivity Effect`  ```=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Decreases"``, ``"Increases"``, ``"Increases"``)``,`\
``   `Specificity Effect`  ```=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Increases"``, ``"Decreases"``, ``"Decreases"``)``,`\
``   `Second-Test Workload`  ```=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Test 1 positives only"``, ``"Test 1 negatives only"``, ``"All subjects"``)``,`\
`  check.names ``=`` ``FALSE`\
`)`\
[`kable`](https://rdrr.io/pkg/knitr/man/kable.html)`(``guidelines``, caption ``=`` ``"Boolean rules and testing workload under conditional independence (illustrative summary, not clinical recommendations)"``)`

| Strategy | Positive Rule | Sensitivity Effect | Specificity Effect | Second-Test Workload |
|:---|:---|:---|:---|:---|
| Serial Positive | Both tests positive (AND) | Decreases | Increases | Test 1 positives only |
| Serial Negative | At least one test positive (OR) | Increases | Decreases | Test 1 negatives only |
| Parallel | At least one test positive (OR) | Increases | Decreases | All subjects |

Boolean rules and testing workload under conditional independence
(illustrative summary, not clinical recommendations) {.table}

## Worked Examples with `sequentialtests()`

Use the same currency unit for `test1_cost` and `test2_cost`. Each cost
must be finite and non-negative. The total uses the expected number of
patients receiving each test. If a total exceeds the numerical range,
express both costs in a larger unit and label that unit when reporting.

### Example 1: Serial Positive Confirmation (Hypothetical Screening + Confirmatory Assay)

\
`res_serial_pos`` ``<-`` `[`sequentialtests`](https://www.serdarbalci.com/meddecide/reference/sequentialtests.md)`(`\
`  test1_name ``=`` ``"Rapid Antigen Test"``,`\
`  test1_sens ``=`` ``0.75``,`\
`  test1_spec ``=`` ``0.95``,`\
`  test2_name ``=`` ``"RT-PCR"``,`\
`  test2_sens ``=`` ``0.95``,`\
`  test2_spec ``=`` ``0.99``,`\
`  prevalence ``=`` ``0.08``,`\
`  strategy ``=`` ``"serial_positive"``,`\
`  show_cost_analysis ``=`` ``TRUE``,`\
`  test1_cost ``=`` ``25``,`\
`  test2_cost ``=`` ``100`\
`)`\
\
`res_serial_pos``$``summary_table``$``asDF`\
`#>                       strategy_name prevalence         first_test second_test`\
`#> "1" Serial Testing (Test positives)       0.08 Rapid Antigen Test      RT-PCR`\
`#>     combined_sens combined_spec combined_ppv combined_npv nnt`\
`#> "1"        0.7125        0.9995    0.9919944    0.9755979  18`\
`res_serial_pos``$``individual_tests_table``$``asDF`\
`#>                     test_name sensitivity specificity       ppv       npv  plr`\
`#> "test1"    Rapid Antigen Test      0.7500      0.9500 0.5660377 0.9776286   15`\
`#> "test2"                RT-PCR      0.9500      0.9900 0.8920188 0.9956275   95`\
`#> "combined"  Combined Strategy      0.7125      0.9995 0.9919944 0.9755979 1425`\
`#>                   nlr`\
`#> "test1"    0.26315789`\
`#> "test2"    0.05050505`\
`#> "combined" 0.28764382`\
`res_serial_pos``$``population_flow_table``$``asDF`\
`#>                                 stage total_n disease_pos disease_neg test_pos`\
`#> "initial"          Initial Population    1000          80         920       NA`\
`#> "after_test1"        After First Test    1000          80         920   106.00`\
`#> "after_test2" After Combined Strategy    1000          80         920    57.46`\
`#>               test_neg true_pos false_pos false_neg true_neg`\
`#> "initial"           NA       NA        NA        NA       NA`\
`#> "after_test1"   894.00       60     46.00        20   874.00`\
`#> "after_test2"   942.54       57      0.46        23   919.54`\
`res_serial_pos``$``cost_analysis_table``$``asDF`\
`#>                               item unit_cost number_tests total_cost`\
`#> "test1" Test 1: Rapid Antigen Test        25         1000      25000`\
`#> "test2"             Test 2: RT-PCR       100          106      10600`\
`#> "total"        Total Protocol Cost        NA         1106      35600`

In this example, about 106 of 1,000 people receive Test 2 (60
reference-positive and 46 reference-negative). Expected false positives
fall from 46 after Test 1 to 0.46 after both tests. Expected true
positives also fall from 60 to 57. The **Cost Analysis** table
multiplies expected test volumes by unit costs. It covers testing costs
only. The changes in correct and incorrect classifications appear in
**Population Flow Analysis**.

### Example 2: Comparing All Three Strategies on the Same Two Tests

\
`strategies`` ``<-`` `[`c`](https://rdrr.io/r/base/c.html)`(``"serial_positive"``, ``"serial_negative"``, ``"parallel"``)`\
\
`comp_df`` ``<-`` `[`do.call`](https://rdrr.io/r/base/do.call.html)`(``rbind``, `[`lapply`](https://rdrr.io/r/base/lapply.html)`(``strategies``, ``function``(``st``)`` ``{`\
`  ``r`` ``<-`` `[`sequentialtests`](https://www.serdarbalci.com/meddecide/reference/sequentialtests.md)`(`\
`    test1_name ``=`` ``"Test 1"``, test1_sens ``=`` ``0.90``, test1_spec ``=`` ``0.85``,`\
`    test2_name ``=`` ``"Test 2"``, test2_sens ``=`` ``0.85``, test2_spec ``=`` ``0.95``,`\
`    prevalence ``=`` ``0.10``, strategy ``=`` ``st`\
`  ``)`\
`  ``s`` ``<-`` ``r``$``summary_table``$``asDF`\
`  `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`    Strategy ``=`` ``st``,`\
`    Combined_Sens ``=`` ``s``$``combined_sens``,`\
`    Combined_Spec ``=`` ``s``$``combined_spec``,`\
`    Combined_PPV ``=`` ``s``$``combined_ppv``,`\
`    Combined_NPV ``=`` ``s``$``combined_npv`\
`  ``)`\
`}``)``)`\
\
[`kable`](https://rdrr.io/pkg/knitr/man/kable.html)`(``comp_df``, digits ``=`` ``3``, caption ``=`` ``"Comparison of serial positive, serial negative, and parallel rules (illustrative inputs, prevalence = 10%)"``)`

| Strategy        | Combined_Sens | Combined_Spec | Combined_PPV | Combined_NPV |
|:----------------|--------------:|--------------:|-------------:|-------------:|
| serial_positive |         0.765 |         0.992 |        0.919 |        0.974 |
| serial_negative |         0.985 |         0.807 |        0.362 |        0.998 |
| parallel        |         0.985 |         0.807 |        0.362 |        0.998 |

Comparison of serial positive, serial negative, and parallel rules
(illustrative inputs, prevalence = 10%) {.table}

### Example 3: Population Flow in Low-Prevalence Breast Screening (Illustrative Arithmetic)

Consider a hypothetical cohort of 1,000 women at 0.8% cancer prevalence
(8 cancers, 992 non-cancers) evaluated with a screening mammogram
followed by confirmatory biopsy (`Se = 0.95`, `Sp = 0.98` for
illustration):

\
`res_2d`` ``<-`` `[`sequentialtests`](https://www.serdarbalci.com/meddecide/reference/sequentialtests.md)`(`\
`  test1_name ``=`` ``"2D Mammography"``, test1_sens ``=`` ``0.80``, test1_spec ``=`` ``0.90``,`\
`  test2_name ``=`` ``"Biopsy"``, test2_sens ``=`` ``0.95``, test2_spec ``=`` ``0.98``,`\
`  prevalence ``=`` ``0.008``, strategy ``=`` ``"serial_positive"`\
`)`\
`res_3d`` ``<-`` `[`sequentialtests`](https://www.serdarbalci.com/meddecide/reference/sequentialtests.md)`(`\
`  test1_name ``=`` ``"3D Tomosynthesis"``, test1_sens ``=`` ``0.85``, test1_spec ``=`` ``0.92``,`\
`  test2_name ``=`` ``"Biopsy"``, test2_sens ``=`` ``0.95``, test2_spec ``=`` ``0.98``,`\
`  prevalence ``=`` ``0.008``, strategy ``=`` ``"serial_positive"`\
`)`\
\
`# Positive screens sent to biopsy per 1,000 screened = 1000 * (prev*Se1 + (1-prev)*(1-Sp1))`\
`biopsies_2d`` ``<-`` ``1000`` ``*`` ``(``0.008`` ``*`` ``0.80`` ``+`` ``0.992`` ``*`` ``(``1`` ``-`` ``0.90``)``)`\
`biopsies_3d`` ``<-`` ``1000`` ``*`` ``(``0.008`` ``*`` ``0.85`` ``+`` ``0.992`` ``*`` ``(``1`` ``-`` ``0.92``)``)`\
\
`breast_tbl`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  Approach ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"2D mammography -> biopsy"``, ``"3D tomosynthesis -> biopsy"``)``,`\
`  Biopsies_per_1000 ``=`` `[`round`](https://rdrr.io/r/base/Round.html)`(`[`c`](https://rdrr.io/r/base/c.html)`(``biopsies_2d``, ``biopsies_3d``)``, ``1``)``,`\
`  Combined_Sens ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``res_2d``$``summary_table``$``asDF``$``combined_sens``, ``res_3d``$``summary_table``$``asDF``$``combined_sens``)``,`\
`  Combined_Spec ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``res_2d``$``summary_table``$``asDF``$``combined_spec``, ``res_3d``$``summary_table``$``asDF``$``combined_spec``)``,`\
`  Combined_PPV ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``res_2d``$``summary_table``$``asDF``$``combined_ppv``, ``res_3d``$``summary_table``$``asDF``$``combined_ppv``)`\
`)`\
[`kable`](https://rdrr.io/pkg/knitr/man/kable.html)`(``breast_tbl``, digits ``=`` ``3``, caption ``=`` ``"Illustrative screening-to-biopsy flow per 1,000 screened (0.8% prevalence)"``)`

| Approach | Biopsies_per_1000 | Combined_Sens | Combined_Spec | Combined_PPV |
|:---|---:|---:|---:|---:|
| 2D mammography -\> biopsy | 105.6 | 0.760 | 0.998 | 0.754 |
| 3D tomosynthesis -\> biopsy | 86.2 | 0.807 | 0.998 | 0.803 |

Illustrative screening-to-biopsy flow per 1,000 screened (0.8%
prevalence) {.table style="width:99%;"}

Under these inputs, 2D mammography (`Se = 0.80`, `Sp = 0.90`) sends
`105.6` women per 1,000 to biopsy (`6.4` true positives + `99.2` false
positives), while 3D tomosynthesis (`Se = 0.85`, `Sp = 0.92`) sends
`86.2` per 1,000 (`6.8` true positives + `79.4` false positives).

### Example 4: Sensitivity Analysis Across Prevalence (Including Rare Screening Prevalences)

[`sequentialtests()`](https://www.serdarbalci.com/meddecide/reference/sequentialtests.md)
accepts prevalences from `0.001` (0.1%) to `0.999` (99.9%), and the
PPV/NPV sensitivity-analysis plot spans that full range:

\
`res_rare`` ``<-`` `[`sequentialtests`](https://www.serdarbalci.com/meddecide/reference/sequentialtests.md)`(`\
`  test1_name ``=`` ``"Screen"``, test1_sens ``=`` ``0.90``, test1_spec ``=`` ``0.95``,`\
`  test2_name ``=`` ``"Confirm"``, test2_sens ``=`` ``0.95``, test2_spec ``=`` ``0.99``,`\
`  prevalence ``=`` ``0.002``, strategy ``=`` ``"serial_positive"`\
`)`\
`res_rare``$``summary_table``$``asDF`\
`#>                       strategy_name prevalence first_test second_test`\
`#> "1" Serial Testing (Test positives)      0.002     Screen     Confirm`\
`#>     combined_sens combined_spec combined_ppv combined_npv nnt`\
`#> "1"         0.855        0.9995    0.7741059    0.9997094 585`

## Conditional Independence vs. Conditional Dependence

[`sequentialtests()`](https://www.serdarbalci.com/meddecide/reference/sequentialtests.md)
computes combined accuracy under **conditional independence** within
disease groups. Real-world tests that share a biological target,
specimen, or mechanism are often positively conditionally dependent. The
direction of bias from ignoring positive conditional dependence depends
on the combination rule:

\
`dep_tbl`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
``   `Dependence (in both disease groups)`  ```=`` `[`c`](https://rdrr.io/r/base/c.html)`(`\
`    ``"Conditionally independent"``,`\
`    ``"Positively correlated (AND / serial positive)"``,`\
`    ``"Positively correlated (OR / serial negative or parallel)"``,`\
`    ``"Negatively correlated (AND / serial positive)"``,`\
`    ``"Negatively correlated (OR / serial negative or parallel)"`\
`  ``)``,`\
``   `Effect vs. Independence Prediction`  ```=`` `[`c`](https://rdrr.io/r/base/c.html)`(`\
`    ``"Exact match to sequentialtests() formulas"``,`\
`    ``"Higher combined sensitivity, lower combined specificity"``,`\
`    ``"Lower combined sensitivity, higher combined specificity"``,`\
`    ``"Lower combined sensitivity, higher combined specificity"``,`\
`    ``"Higher combined sensitivity, lower combined specificity"`\
`  ``)``,`\
`  check.names ``=`` ``FALSE`\
`)`\
[`kable`](https://rdrr.io/pkg/knitr/man/kable.html)`(``dep_tbl``, caption ``=`` ``"Direction-specific effects of conditional dependence on Boolean two-test rules"``)`

| Dependence (in both disease groups) | Effect vs. Independence Prediction |
|:---|:---|
| Conditionally independent | Exact match to sequentialtests() formulas |
| Positively correlated (AND / serial positive) | Higher combined sensitivity, lower combined specificity |
| Positively correlated (OR / serial negative or parallel) | Lower combined sensitivity, higher combined specificity |
| Negatively correlated (AND / serial positive) | Lower combined sensitivity, higher combined specificity |
| Negatively correlated (OR / serial negative or parallel) | Higher combined sensitivity, lower combined specificity |

Direction-specific effects of conditional dependence on Boolean two-test
rules {.table}

When conditional dependence must be modeled explicitly, use [Co-Testing
Analysis](https://www.serdarbalci.com/meddecide/articles/34-cotest-analysis.md)
([`cotest()`](https://www.serdarbalci.com/meddecide/reference/cotest.md)).
When you have patient-level paired test data against a reference
standard, use [Comparing and Combining Diagnostic
Tests](https://www.serdarbalci.com/meddecide/articles/14-decision-compare-combine.md)
([`decisioncombine()`](https://www.serdarbalci.com/meddecide/reference/decisioncombine.md)),
which estimates empirical rule accuracy directly without assuming
conditional independence.

## Using the Module in jamovi

1.  Open **meddecide \> Decision Calculators \> Sequential Testing
    Analysis**.
2.  Enter test names, sensitivities, specificities, and disease
    prevalence (or choose one of the built-in illustrative teaching
    examples).
3.  Select the strategy (**Test all positives from first test**, **Test
    all negatives from first test**, or **Test all subjects with both
    tests (parallel)**).
4.  Read **Population Flow Analysis** and enable **Cost Analysis** to
    inspect the expected workload. The optional plots show the strategy,
    performance, probability transformation, population flow, and how
    PPV and NPV vary with prevalence.

To start from a saved analysis, open **Histopathology Diagnostic and
Agreement Examples** from the meddecide Data Library and choose
**Sequential Testing Analysis**. Set the teaching example to **Custom
values** before editing the inputs. The saved serial-positive and
parallel runs show how the decision rule and the number of second tests
can change together. To isolate the workload effect, switch the serial
run to testing the first-test negatives. That rule and parallel testing
give identical final classification probabilities in this model.
**Number Needed to Screen** here counts people entering the pathway per
expected true-positive classification, rounded up.

------------------------------------------------------------------------

*Generated with `meddecide` version 1.2.0.*
