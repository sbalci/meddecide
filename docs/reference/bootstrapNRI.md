# Bootstrap NRI calculation with confidence intervals

Bootstrap NRI calculation with confidence intervals

## Usage

``` r
bootstrapNRI(
  new_values,
  ref_values,
  actual,
  direction = ">=",
  thresholds = NULL,
  n_boot = 1000,
  conf_level = 0.95,
  translate = function(text) text
)
```

## Arguments

- new_values:

  Test values for new test

- ref_values:

  Test values for reference test

- actual:

  Binary outcome vector (0/1)

- direction:

  Classification direction ("\>=" or "\<=")

- thresholds:

  Risk category thresholds (NULL for continuous NRI)

- n_boot:

  Number of bootstrap iterations

- conf_level:

  Confidence level (default 0.95)

- translate:

  Function applied to each warning and error message; an analysis passes
  its translator.

## Value

List with NRI components and exploratory percentile intervals. The
compatibility field `p_value` is `NA`: refitted apparent bootstrap tail
fractions are not calibrated null-hypothesis tests.
