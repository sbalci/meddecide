# Bootstrap IDI calculation with confidence intervals

Calculates Integrated Discrimination Improvement with bootstrap
confidence intervals

## Usage

``` r
bootstrapIDI(
  new_values,
  ref_values,
  actual,
  direction = ">=",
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

- n_boot:

  Number of bootstrap iterations

- conf_level:

  Confidence level (default 0.95)

- translate:

  Function applied to each warning and error message; an analysis passes
  its translator.

## Value

List with apparent IDI and exploratory percentile intervals. The
compatibility field `p_value` is `NA`; no null test is provided.
