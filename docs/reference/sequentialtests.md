# Sequential Testing Analysis

Analyzes how diagnostic accuracy changes when applying two tests in
sequence, comparing three different testing strategies: serial positive
(confirmation), serial negative (exclusion), and parallel testing.
Provides comprehensive analysis including population flow, cost
implications, and diagnostic plots, so you can explore how diagnostic
strategies behave under explicit assumptions, compare hypothetical test
sequences, weigh trade-offs between sensitivity and specificity, and
illustrate expected testing volume and cost under user-supplied
assumptions. The named scenarios and their values are teaching examples
only, not clinical guidance or validated diagnostic pathways. Replace
all example parameters with estimates applicable to the intended
population before interpreting results.

## Usage

``` r
sequentialtests(
  preset = "custom",
  test1_name = "Screening Test",
  test1_sens = 0.95,
  test1_spec = 0.7,
  test1_cost = 0,
  test2_name = "Confirmatory Test",
  test2_sens = 0.8,
  test2_spec = 0.98,
  test2_cost = 0,
  strategy = "serial_positive",
  prevalence = 0.1,
  population_size = 1000,
  show_explanation = FALSE,
  show_formulas = FALSE,
  show_cost_analysis = FALSE,
  show_plots = FALSE
)
```

## Arguments

- preset:

  Select a teaching example or use custom values. Examples load rounded,
  hypothetical parameters chosen only to demonstrate how each strategy
  behaves. They are not clinical guidance, validated diagnostic
  pathways, or estimates from a specific study, and their prevalence
  will not match your population. Replace every value with estimates
  from the intended setting before interpretation.

- test1_name:

  Display name for the first test.

- test1_sens:

  Assumed sensitivity of the first test, entered as a proportion from
  0.01 to 0.99.

- test1_spec:

  Assumed specificity of the first test, entered as a proportion from
  0.01 to 0.99.

- test1_cost:

  Assumed unit cost of the first test in user-defined currency or cost
  units.

- test2_name:

  Display name for the second test.

- test2_sens:

  Assumed sensitivity of the second test, entered as a proportion from
  0.01 to 0.99.

- test2_spec:

  Assumed specificity of the second test, entered as a proportion from
  0.01 to 0.99.

- test2_cost:

  Assumed unit cost of the second test in user-defined currency or cost
  units.

- strategy:

  Rule for combining results: test first-test positives, test first-test
  negatives, or apply both tests to everyone. Combined accuracy assumes
  conditional independence between tests.

- prevalence:

  Assumed pre-test disease probability, entered as a proportion from
  0.001 to 0.999.

- population_size:

  Population size used to illustrate population flow counts. Does not
  affect probabilities.

- show_explanation:

  Show a plain-language summary and explanation of the selected
  strategy.

- show_formulas:

  Show the formulas used for individual and combined test metrics.

- show_cost_analysis:

  Show expected testing volume and cost using the illustrative
  population size.

- show_plots:

  Show the five diagnostic-performance and population-flow plots.

## Value

A results object containing:

|                                     |     |     |     |     |                |
|-------------------------------------|-----|-----|-----|-----|----------------|
| `results$notices`                   |     |     |     |     | a preformatted |
| `results$plain_summary`             |     |     |     |     | a html         |
| `results$summary_table`             |     |     |     |     | a table        |
| `results$individual_tests_table`    |     |     |     |     | a table        |
| `results$population_flow_table`     |     |     |     |     | a table        |
| `results$cost_analysis_table`       |     |     |     |     | a table        |
| `results$explanation_text`          |     |     |     |     | a html         |
| `results$formulas_text`             |     |     |     |     | a html         |
| `results$plot_flow_diagram`         |     |     |     |     | an image       |
| `results$plot_performance`          |     |     |     |     | an image       |
| `results$plot_probability`          |     |     |     |     | an image       |
| `results$plot_population_flow`      |     |     |     |     | an image       |
| `results$plot_sensitivity_analysis` |     |     |     |     | an image       |
| `results$clinical_guidance`         |     |     |     |     | a html         |

Tables can be converted to data frames with `asDF` or
[`as.data.frame`](https://rdrr.io/r/base/as.data.frame.html). For
example:

`results$summary_table$asDF`

`as.data.frame(results$summary_table)`

## Examples

``` r
# \donttest{
# No data: every input is an assumed parameter, not an estimate.
sequentialtests(
    test1_sens = 0.95, test1_spec = 0.70,
    test2_sens = 0.80, test2_spec = 0.98,
    prevalence = 0.10, strategy = "serial_positive",
    show_cost_analysis = TRUE, test1_cost = 10, test2_cost = 150)
#> 
#>  SEQUENTIAL TESTING ANALYSIS
#> Test Order
#> Test order does not change the combined sensitivity, specificity, PPV or NPV of this strategy. It changes how many second tests are performed: about 365 per 1,000 people in this order, about 98 if the two tests were swapped. Which order costs less also depends on which test is then given to everyone; the Cost Analysis shows the current order.
#> 
#> Analysis Complete
#> Sequential testing analysis completed: Serial Testing (Test positives) strategy with prevalence 10.0%, combined sensitivity 76.0%, combined specificity 99.4%.
#> 
#> Independence Assumption
#> Combined metrics assume conditional independence between tests. If tests have positive conditional dependence in both disease-status groups (for example, similar biology or technology), the combined specificity above is too high and the combined sensitivity too low. Dependence among people with the disease alone biases the combined sensitivity but not the specificity, and dependence among people without it the reverse; PPV and NPV move with either.
#>  Summary of Testing Strategy                                                                                                                                                                                 
#>  ─────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Testing Strategy                   Disease Prevalence    First Test        Second Test          Combined Sensitivity    Combined Specificity    Combined PPV    Combined NPV    Number Needed to Screen   
#>  ─────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Serial Testing (Test positives)              10.00000    Screening Test    Confirmatory Test                76.00000                99.40000        93.36609        97.38733                         14   
#>  ─────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Note. Sensitivity, specificity and prevalence are treated as exact. These combined figures therefore carry <i>no</i> confidence interval and do not reflect sampling uncertainty in the values
#>    entered — published test performance and local prevalence both vary.
#>    Note. <i>Number Needed to Screen</i> here is the number of people entering the pathway per true-positive case detected, 1 / (prevalence × combined sensitivity), rounded up. It is not the
#>    screening-benefit statistic of the same name, people screened per death or adverse event prevented. It counts first tests only: a serial strategy also performs a second test on part of that group,
#>    and the Cost Analysis table shows the expected number of each test.
#>    Note. Combined figures assume the two tests are <i>conditionally independent</i> — that, among people with the same disease status, one test's result says nothing about the other's. With positive
#>    conditional dependence in both disease-status groups, the combined specificity above is too high and the combined sensitivity too low. Dependence among people with the disease alone biases the
#>    combined sensitivity but not the specificity, and dependence among people without it the reverse; PPV and NPV move with either.
#> 
#> 
#>  Individual Test Performance                                                                                 
#>  ─────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Test                 Sensitivity    Specificity    PPV          NPV          Positive LR    Negative LR   
#>  ─────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Screening Test          95.00000       70.00000     26.02740     99.21260       3.166667     0.07142857   
#>    Confirmatory Test       80.00000       98.00000     81.63265     97.78271      40.000000     0.20408163   
#>    Combined Strategy       76.00000       99.40000     93.36609     97.38733     126.666667     0.24144869   
#>  ─────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Note. PPV and NPV in each test's row are for that test used on its own at the entered prevalence. In
#>    a serial strategy the second test is given only to first-test positives or negatives, whose disease
#>    probability can differ from the entered prevalence; the Combined Strategy row is the result of the
#>    whole strategy.
#> 
#> 
#>  Population Flow Analysis                                                                                                                                                                          
#>  ───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Testing Stage              Total Subjects    Disease Positive    Disease Negative    Test Positive    Test Negative    True Positives    False Positives    False Negatives    True Negatives   
#>  ───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Initial Population                   1000            100.0000            900.0000                                                                                                               
#>    After First Test                     1000            100.0000            900.0000        365.00000         635.0000          95.00000         270.000000           5.000000          630.0000   
#>    After Combined Strategy              1000            100.0000            900.0000         81.40000         918.6000          76.00000           5.400000          24.000000          894.6000   
#>  ───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Note. Counts are expected values for the illustrative population, derived from the entered probabilities, so they can be fractional.
#> 
#> 
#>  Cost Analysis (Per 1,000 People)                                                     
#>  ──────────────────────────────────────────────────────────────────────────────────── 
#>    Item                         Unit Cost    Expected Number of Tests    Total Cost   
#>  ──────────────────────────────────────────────────────────────────────────────────── 
#>    Test 1: Screening Test        10.00000                   1000.0000      10000.00   
#>    Test 2: Confirmatory Test    150.00000                    365.0000      54750.00   
#>    Total Protocol Cost                                      1365.0000      64750.00   
#>  ──────────────────────────────────────────────────────────────────────────────────── 
#>    Note. Numbers of tests and total costs are expected values derived from the
#>    entered probabilities. Fractional expected counts are retained so the
#>    displayed count and cost agree.
#> 
# }
```
