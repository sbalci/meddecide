# Lowest Expected Kappa for a Fixed Sample Size

For an interobserver agreement study whose number of subjects is already
fixed, the lowest kappa the study would still be unable to rule out -
the lower bound of the one-sided confidence interval around the
anticipated kappa (kappa0); every value below it is excluded. Solved
from the goodness-of-fit models of the kappaSize package; with three or
more raters or categories it also allows for re-estimating the category
proportions when the study is analyzed. Use kappaSizePower to size a
study for a hypothesis test and kappaSizeCI to size it for target
confidence limits.

## Usage

``` r
kappaSizeFixedN(
  outcome = "2",
  kappa0 = 0.6,
  props = "0.20, 0.80",
  raters = "2",
  alpha = 0.05,
  n = 100,
  showExplanations = FALSE,
  showSummary = FALSE
)
```

## Arguments

- outcome:

  Number of outcome levels (categories) of the rated variable.

- kappa0:

  The preliminary (anticipated) value of kappa - the agreement you
  expect to observe. kappaSize documents this argument as "the
  preliminary value of kappa". Contrast kappaSizePower, where kappa0 IS
  the null being tested.

- props:

  Anticipated share of subjects in each outcome category as a single
  string, separated by commas, semicolons or spaces, using a decimal
  point, and summing to 1 (for example "0.20, 0.80" for a finding
  present in one case in five). For a binary outcome a single prevalence
  is enough. Enter exactly one value per outcome level otherwise.

- raters:

  Number of raters who will each rate every subject (2 to 6).

- alpha:

  Significance level of the one-sided lower confidence bound (capped at
  0.20).

- n:

  Number of subjects available, each rated by all raters (at least 11;
  the kappaSize engine refuses 10 or fewer).

- showExplanations:

  If TRUE, adds the methodology to the caveats panel and shows the Study
  Explanation.

- showSummary:

  If TRUE, shows the kappaSize package's own summary output.

## Value

A results object containing:

|                        |     |     |     |     |                |
|------------------------|-----|-----|-----|-----|----------------|
| `results$notices`      |     |     |     |     | a html         |
| `results$text1`        |     |     |     |     | a preformatted |
| `results$text_summary` |     |     |     |     | a preformatted |
| `results$text2`        |     |     |     |     | a preformatted |
| `results$methodology`  |     |     |     |     | a html         |

## Examples

``` r
# \donttest{
# kappaSize::FixedNBinary example: anticipated kappa 0.7, 100 subjects,
# 4 raters, trait prevalence 0.50
kappaSizeFixedN(
    outcome = "2",
    kappa0 = 0.7,
    props = "0.50",
    raters = "4",
    alpha = 0.05,
    n = 100)
#> 
#>  LOWEST EXPECTED KAPPA FOR A FIXED SAMPLE SIZE
#> 
#> character(0)
#> A total of 100 subjects can produce an expected one-sided 95% lower limit for kappa of 0.610.
#>  <div style='margin:6px 0; padding:8px 10px; border-left:3px solid
#>  #3c8dbc; background-color: rgba(72, 138, 188, 0.06); color:
#>  inherit;'>Note: This is a planning expectation, not a guarantee. This
#>  is the bound the study reaches if the agreement it observes lands
#>  exactly on the anticipated kappa and its category proportions match
#>  the anticipated ones. Roughly half of such studies will observe less
#>  agreement than anticipated and end with a lower bound below the figure
#>  shown, so read it as a planning expectation rather than a guarantee.
#>  This bound is for the model-based goodness-of-fit interval; the Wald,
#>  Fisher-z or bootstrap intervals that agreement software usually
#>  reports for Cohen's or Fleiss' kappa can give a different lower limit
#>  for the same data. Report the goodness-of-fit interval, or plan for
#>  the interval that will be reported. For any pair of raters this kappa
#>  equals Cohen's kappa when the raters share the same category
#>  frequencies (no rater bias); when their frequencies differ, it does
#>  not. Note that the anticipated kappa here is the agreement you expect
#>  to observe, not a null hypothesis value as it is in kappaSizePower.
# }
```
