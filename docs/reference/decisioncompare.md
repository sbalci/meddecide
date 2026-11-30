# Compare Medical Decision Tests

Function for comparing multiple Medical Decision Tests. Compares
sensitivity, specificity, positive predictive value, negative predictive
value, and other metrics between different tests against the same gold
standard. Includes statistical comparison using McNemar's test and
confidence intervals for differences. Tests are paired within each case;
cases must be independent across rows. Repeated specimens or lesions
from one patient require a method that accounts for clustering. Explicit
positive and negative levels are required for the reference and every
selected test. Other observed levels require explicit exclusion or prior
recoding; they are never pooled as negative.

## Usage

``` r
decisioncompare(
  data,
  referenceType = "legacy",
  referenceDescription = "",
  targetDefinition = "",
  gold = NULL,
  goldPositive,
  goldNegative,
  test1 = NULL,
  test1Positive,
  test1Negative,
  test2 = NULL,
  test2Positive,
  test2Negative,
  test3 = NULL,
  test3Positive,
  test3Negative,
  pp = FALSE,
  pprob = 0.3,
  od = FALSE,
  fnote = FALSE,
  ci = FALSE,
  plot = FALSE,
  excludeIndeterminate = FALSE,
  radarplot = FALSE,
  heatmap = FALSE,
  opa = FALSE,
  niMargin = 75,
  useOpaCriterion = FALSE,
  ciMethod = "wilson",
  stratify = NULL,
  statComp = FALSE,
  mcnemarMethod = "midp",
  showSummary = FALSE,
  showExplanations = FALSE,
  showReportSentence = FALSE,
  showDescriptiveReport = FALSE,
  showValidationContext = FALSE,
  cohortRole = "",
  samplingDesign = "",
  thresholdSource = "",
  modelVersion = "",
  analysisUnit = ""
)
```

## Arguments

- data:

  The data as a data frame.

- referenceType:

  Comparator interpretation; legacy retains diagnostic terminology. All
  modes require explicit positive and negative levels. Consensus and
  method report agreement without disease-risk interpretation.

- referenceDescription:

  Free text describing the reference or comparator (e.g. consensus of
  three pathologists); displayed in the Reference and target table and,
  when shown, the Validation context table; not validated.

- targetDefinition:

  Free text defining the target condition the positive level represents;
  displayed in the Reference and target table only, not validated.

- gold:

  The reference variable; its interpretation is selected separately.

- goldPositive:

  The positive reference level; disease interpretation requires a
  disease standard.

- goldNegative:

  Explicit negative level, required for each selected variable. Pass
  NULL only when this variable is not selected.

- test1:

  The first diagnostic test variable being evaluated for performance.

- test1Positive:

  The level representing a positive result for Test 1.

- test1Negative:

  Explicit negative level, required for each selected variable. Pass
  NULL only when this variable is not selected.

- test2:

  The second diagnostic test variable for comparison analysis.

- test2Positive:

  The level representing a positive result for Test 2.

- test2Negative:

  Explicit negative level, required for each selected variable. Pass
  NULL only when this variable is not selected.

- test3:

  Optional third diagnostic test variable for extended comparison
  analysis.

- test3Positive:

  The level representing a positive result for Test 3.

- test3Negative:

  Explicit negative level, required for each selected variable. Pass
  NULL only when this variable is not selected.

- pp:

  Enable custom prior probability (prevalence) for predictive value
  calculations.

- pprob:

  Prior probability (disease prevalence in the community). Requires a
  value strictly between 0 and 1, default 0.300.

- od:

  Boolean selection whether to show frequency tables. Default is
  'false'.

- fnote:

  Boolean indicating whether table footnotes should be displayed.

- ci:

  Boolean indicating whether confidence interval tables should be
  displayed.

- plot:

  Generate comparison plot showing test performance metrics.

- excludeIndeterminate:

  If TRUE, exclude results outside the explicit positive/negative pairs.
  If FALSE, additional observed levels cause a validation error. Both
  levels are always required; neither missing mappings nor extra labels
  invoke one-versus-rest recoding.

- radarplot:

  Generate radar plot for comprehensive test comparison visualization.

- heatmap:

  Generate concordance heatmap comparing per-case test results against
  gold standard.

- opa:

  Show overall percent agreement with 95 percent confidence intervals
  for each test.

- niMargin:

  Minimum acceptable OPA percentage (default 75). Retains the niMargin
  option name for compatibility with saved analyses.

- useOpaCriterion:

  Whether to apply the descriptive minimum OPA criterion.

- ciMethod:

  CI method for overall percent agreement: wilson (default), logit, or
  exact (Clopper-Pearson). Logit falls back to Clopper-Pearson at 0 or
  100 percent agreement.

- stratify:

  Optional stratification variable for subgroup-specific diagnostic
  accuracy analysis.

- statComp:

  Perform statistical comparison between tests (McNemar's test and
  confidence intervals for differences).

- mcnemarMethod:

  McNemar test for the pairwise comparisons: midp (default; Fagerland et
  al. 2013) or asymptotic (chi-squared without continuity correction).

- showSummary:

  Boolean to show natural language summary of statistical comparisons.

- showExplanations:

  Boolean to show explanations, glossary, and educational content.

- showReportSentence:

  Boolean to show manuscript-ready report sentence.

- showDescriptiveReport:

  Boolean to show the longer descriptive report templates.

- showValidationContext:

  Display the user-declared validation context (cohort role, sampling
  design, threshold source, model version, unit of observation) with the
  reference interpretation and comparator description in the Validation
  context table.

- cohortRole:

  Declared role of this cohort (e.g. development, internal or external
  validation); displayed only, not verified.

- samplingDesign:

  Declared sampling design (e.g. consecutive, case-control); displayed
  only, not verified. Case-control sampling distorts predictive values.

- thresholdSource:

  Declared origin of any cut-off used to make the tests binary (e.g.
  prespecified, chosen in this sample); displayed only, not verified.

- modelVersion:

  Declared version of the test, assay or algorithm; displayed only, not
  verified.

- analysisUnit:

  Declared unit each row represents (e.g. case, patient, lesion);
  displayed only, not verified. This analysis assumes independent rows.

## Value

A results object containing:

|                                 |     |     |     |     |          |
|---------------------------------|-----|-----|-----|-----|----------|
| `results$notices`               |     |     |     |     | a html   |
| `results$levelMapping`          |     |     |     |     | a table  |
| `results$goldFrequency`         |     |     |     |     | a table  |
| `results$originalCrossTab`      |     |     |     |     | a table  |
| `results$cTable1`               |     |     |     |     | a table  |
| `results$epirTable1`            |     |     |     |     | a table  |
| `results$cTable2`               |     |     |     |     | a table  |
| `results$epirTable2`            |     |     |     |     | a table  |
| `results$cTable3`               |     |     |     |     | a table  |
| `results$epirTable3`            |     |     |     |     | a table  |
| `results$comparisonTable`       |     |     |     |     | a table  |
| `results$opaTable`              |     |     |     |     | a table  |
| `results$stratifiedTable`       |     |     |     |     | a table  |
| `results$mcnemarTable`          |     |     |     |     | a table  |
| `results$diffTable`             |     |     |     |     | a table  |
| `results$plot1`                 |     |     |     |     | an image |
| `results$plotRadar`             |     |     |     |     | an image |
| `results$plotHeatmap`           |     |     |     |     | an image |
| `results$summaryReport`         |     |     |     |     | a html   |
| `results$reportSentence`        |     |     |     |     | a html   |
| `results$explanationsContent`   |     |     |     |     | a html   |
| `results$clinicalReport`        |     |     |     |     | a html   |
| `results$aboutAnalysis`         |     |     |     |     | a html   |
| `results$referenceDefinition`   |     |     |     |     | a table  |
| `results$comparatorCounts`      |     |     |     |     | a table  |
| `results$comparatorPopulation`  |     |     |     |     | a table  |
| `results$comparatorMetrics`     |     |     |     |     | a table  |
| `results$comparatorReport`      |     |     |     |     | a html   |
| `results$comparatorDifferences` |     |     |     |     | a table  |
| `results$comparatorStrata`      |     |     |     |     | a table  |
| `results$comparatorPlot`        |     |     |     |     | an image |
| `results$comparatorRadar`       |     |     |     |     | an image |
| `results$comparatorHeatmap`     |     |     |     |     | an image |
| `results$validationContext`     |     |     |     |     | a table  |

Tables can be converted to data frames with `asDF` or
[`as.data.frame`](https://rdrr.io/r/base/as.data.frame.html). For
example:

`results$levelMapping$asDF`

`as.data.frame(results$levelMapping)`

## Examples

``` r
# \donttest{
# Level arguments are explicit in the generated R API. Pass NULL for
# the unused optional third test selectors only.
decisioncompare(
    data = histopathology,
    gold = "Golden Standart",
    goldPositive = "1",
    goldNegative = "0",
    test1 = "New Test",
    test1Positive = "1",
    test1Negative = "0",
    test2 = "Rater 1",
    test2Positive = "1",
    test2Negative = "0",
    test3 = NULL,
    test3Positive = NULL,
    test3Negative = NULL,
    statComp = TRUE
)
#> 
#>  COMPARE MEDICAL DECISION TESTS
#> 
#>  <div style='margin: 10px 0;'><div style='background-color: rgba(202,
#>  138, 4, 0.12); border-left: 4px solid #fde047; padding: 12px; margin:
#>  8px 0; border-radius: 4px;'>Warning: Available-Case Missing-Data
#>  Handling
#>  <span style='color: inherit;'>Missing values were retained for
#>  transparent, test-specific handling (Rater 1=1). Each standalone test
#>  uses rows observed for that test and the reference standard; paired
#>  comparisons use rows observed for both tests and the reference
#>  standard. Missing stratifier values affect only subgroup results.
#>  Report this handling and assess whether missingness could bias
#>  accuracy estimates (STARD 2015).<div style='background-color: rgba(37,
#>  99, 235, 0.08); border-left: 4px solid #93c5fd; padding: 12px; margin:
#>  8px 0; border-radius: 4px;'>Note: Missing Results Excluded Per Test
#>  <span style='color: inherit;'>Rater 1: 1 of 250 rows lacked this test
#>  result or the reference result and were excluded only from analyses
#>  requiring those values.<div style='background-color: rgba(37, 99, 235,
#>  0.08); border-left: 4px solid #93c5fd; padding: 12px; margin: 8px 0;
#>  border-radius: 4px;'>Note: Analysis Completed Successfully
#>  <span style='color: inherit;'>2 diagnostic tests compared among 250
#>  selected rows. Per-test available determinate denominators: New Test
#>  n=250; Rater 1 n=249. Paired comparisons use only rows determinate for
#>  both tests and the reference standard.
#> 
#>  Selected Levels and Exclusions                                                                                                                
#>  ───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Variable           Positive level    Negative level    Positive n    Negative n    Other n    Missing n    Other observed levels (counts)   
#>  ───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Golden Standart    1                 0                         98           152          0            0    None                             
#>    New Test           1                 0                        107           143          0            0    None                             
#>    Rater 1            1                 0                        169            80          0            1    None                             
#>  ───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Note. Positive and negative mean exactly the selected levels, not ordinal cutoffs. Other observed levels are never negative. Column
#>    counts may overlap across variables. Missing results are excluded per test; paired comparisons use common eligible cases.
#> 
#> 
#>  Test 1 - Recoded Data                                           
#>  ─────────────────────────────────────────────────────────────── 
#>                     Gold Positive    Gold Negative    Total      
#>  ─────────────────────────────────────────────────────────────── 
#>    Test Positive         70.00000         37.00000    107.0000   
#>    Test Negative         28.00000        115.00000    143.0000   
#>    Total                 98.00000        152.00000    250.0000   
#>  ─────────────────────────────────────────────────────────────── 
#>    Note. Reference Positive is "1" and Reference Negative is
#>    "0" (Golden Standart); Test Positive is "1" and Test
#>    Negative is "0" (New Test). Sensitivity is the proportion
#>    of "1" cases that the test calls "1".
#> 
#> 
#>  Test 2 - Recoded Data                                            
#>  ──────────────────────────────────────────────────────────────── 
#>                     Gold Positive    Gold Negative    Total       
#>  ──────────────────────────────────────────────────────────────── 
#>    Test Positive         66.00000        103.00000    169.00000   
#>    Test Negative         31.00000         49.00000     80.00000   
#>    Total                 97.00000        152.00000    249.00000   
#>  ──────────────────────────────────────────────────────────────── 
#>    Note. Reference Positive is "1" and Reference Negative is
#>    "0" (Golden Standart); Test Positive is "1" and Test
#>    Negative is "0" (Rater 1). Sensitivity is the proportion
#>    of "1" cases that the test calls "1".
#> 
#> 
#>  Decision Test Comparison                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  
#>  ───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Test                                                                                                                                                                                                                                                                                                                                           Analyzed N    Excluded    Excluded Rate    Sensitivity    Specificity    Accuracy     Positive Predictive Value    Negative Predictive Value    Positive Likelihood Ratio    Negative Likelihood Ratio   
#>  ───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    New Test                                                                                                                                                                                                                                                                                                                                              250           0          0.00000       71.42857       75.65789     74.00000                     65.42056                     80.41958                     2.934363                    0.3776398   
#>      → In this sample neither sensitivity nor specificity reached 85%, and neither likelihood ratio reached LR+ >= 5 or LR- <= 0.2. That describes these counts at this operating point, not the test in general; the Confidence Intervals table for this test (95% CI option) shows how precisely each rate is pinned down by this many cases                                                                                                                                                                                                             
#>    Rater 1                                                                                                                                                                                                                                                                                                                                               249           1          0.40000       68.04124       32.23684     46.18474                     39.05325                     61.25000                     1.004104                    0.9913739   
#>      → In this sample neither sensitivity nor specificity reached 85%, and neither likelihood ratio reached LR+ >= 5 or LR- <= 0.2. That describes these counts at this operating point, not the test in general; the Confidence Intervals table for this test (95% CI option) shows how precisely each rate is pinned down by this many cases                                                                                                                                                                                                             
#>  ───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Note. Qualitative performance labels are illustrative summaries of the observed sample only. They are not clinical guides, validated decision rules, or recommendations for patient care.
#> 
#> 
#>  Statistical Comparison of Test Accuracy                                                                                          
#>  ──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Comparison             Paired N    Method           Statistic    df    p-value       Statistical Interpretation                
#>  ──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    New Test vs Rater 1         249    McNemar mid-p    .            .     < .0000001    Highly significant difference (p<0.001)   
#>  ──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Note. For 2 tests: McNemar's test compares diagnostic CORRECTNESS (agreement with gold standard) between paired tests. For
#>    3+ tests: Cochran's Q test provides an overall test, followed by pairwise McNemar's tests, Holm-Bonferroni adjusted
#>    whenever more than one pair is tested. Tests examine discordant pairs (cases where one test is correct and the other is
#>    wrong relative to the gold standard) to determine if differences in accuracy are statistically significant.
#>    Note. McNemar's test here compares overall accuracy, which weights sensitivity and specificity by the prevalence of the
#>    target condition among the compared cases. Its verdict can therefore change with the case mix, and under case-control
#>    sampling it does not estimate population accuracy. The Differences with 95% Confidence Intervals table also compares
#>    sensitivity and specificity separately, each with its own McNemar p-value; those two comparisons do not depend on
#>    prevalence.
#>    Note. Only one pairwise comparison was tested (had discordant pairs), so no multiplicity adjustment applies and the
#>    p-value shown is the unadjusted one.
#>    Note. The McNemar mid-p test is computed directly from the binomial distribution of the discordant pairs, so it has no
#>    chi-squared statistic or degrees of freedom; those cells are empty in its rows.
#> 
#> 
#>  Differences with 95% Confidence Intervals                                                                
#>  ──────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Comparison             Metric         Paired N    Difference    Lower        Upper        p-value      
#>  ──────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    New Test vs Rater 1    Sensitivity          97       3.09278    -10.63932     16.67022     0.6654658   
#>    New Test vs Rater 1    Specificity         152      43.42105     32.49040     52.82387    < .0000001   
#>    New Test vs Rater 1    Accuracy            249      27.71084     18.84790     35.97628    .            
#>  ──────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Note. Only one pairwise comparison was tested by McNemar's test, so neither this interval nor the
#>    McNemar p-value is adjusted for multiplicity.
#>    Note. Differences are paired (within-subject). Confidence intervals use Newcombe's method 10,
#>    combining Wilson score intervals with the paired correlation and its recommended continuity
#>    correction. They are not affected by the "CI Method for Agreement" option, which applies only to
#>    overall percent agreement.
#>    Note. Each difference is the first-named test minus the second: for 'A vs B', a positive value
#>    favors A and a negative value favors B.
#>    Note. The p-values for sensitivity and specificity come from the McNemar mid-p test on the
#>    discordant pairs among reference-positive and reference-negative cases respectively. Without
#>    discordant pairs p is 1 by convention. They are not adjusted for multiplicity. Overall accuracy is
#>    tested in the Statistical Comparison of Test Accuracy table, so its p cell here is empty.
#> 
#> 
#>  Reference and Target                                                                                                                                        
#>  ─────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Setting                        Value                                                                                                                      
#>  ─────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Reference interpretation       Not specified                                                                                                              
#>    Comparator description         Not specified                                                                                                              
#>    Target definition              Not specified                                                                                                              
#>    Positive and negative rules    Golden Standart: positive = 1; negative = 0 | New Test: positive = 1; negative = 0 | Rater 1: positive = 1; negative = 0   
#>    Analysis population            Per-test selected positive/negative pairs; differences use common paired cases; missing results excluded                   
#>    Sampling unit                  Independent cases; repeated reads require a reader/cluster analysis                                                        
#>  ─────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Note. Reference interpretation is not specified. Existing diagnostic wording is retained for compatibility; it requires a suitable disease reference.
#>    Choose consensus or comparative method when measuring agreement.
#> 
# }
```
