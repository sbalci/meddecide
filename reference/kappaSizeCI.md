# Confidence Interval Approach for the Number of Subjects Required

Number of subjects an interobserver agreement study needs for the
confidence interval around the anticipated kappa (kappa0) to reach the
requested precision - the confidence-interval approach of the kappaSize
package. This is NOT a power calculation and tests no hypothesis; use
kappaSizePower to size a study for a hypothesis test, and
kappaSizeFixedN when the number of subjects is already fixed.

## Usage

``` r
kappaSizeCI(
  outcome = "2",
  citype = "two_sided",
  kappa0 = 0.6,
  kappaL = 0.4,
  kappaU = 0.8,
  props = "0.20, 0.80",
  raters = "2",
  alpha = 0.05,
  showExplanations = FALSE,
  showSummary = FALSE
)
```

## Arguments

- outcome:

  Number of outcome levels (categories) of the rated variable.

- citype:

  Type of confidence interval: 'two_sided' or 'one_sided'.

- kappa0:

  The preliminary (anticipated) value of kappa - the agreement you
  expect to observe, around which the confidence interval is planned.
  kappaSize documents this argument as "the preliminary value of kappa".
  It is NOT a null hypothesis value; contrast kappaSizePower, where
  kappa0 IS the null being tested.

- kappaL:

  Lower confidence limit you want the study to achieve for kappa. Must
  be strictly below kappa0. The required sample size grows roughly as
  one over the square of the distance from kappa0 to the limit that
  governs it - usually, but not always, the nearer one.

- kappaU:

  Upper confidence limit you want the study to achieve for kappa. Must
  be strictly above kappa0. Ignored when citype is 'one_sided' (passed
  to kappaSize as NA, which is how that package requests a one-sided
  bound).

- props:

  Anticipated share of subjects in each outcome category as a single
  string, separated by commas, semicolons or spaces, using a decimal
  point, and summing to 1 (for example "0.20, 0.80"). For a binary
  outcome a single prevalence is enough. Enter exactly one value per
  outcome level otherwise.

- raters:

  Number of raters who will each rate every subject (2 to 6).

- alpha:

  Significance level of the confidence interval - 0.05 gives a 95
  percent interval (capped at 0.20). Two-sided intervals use qchisq(1 -
  alpha, 1); a one-sided lower bound uses qchisq(1 - 2\*alpha, 1).

- showExplanations:

  If TRUE, adds the Methodology panel to the Notes and shows the Study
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

## Examples

``` r
# \donttest{
# kappaSize::CIBinary example: anticipated kappa 0.60 to be reported with a
# 95 percent CI of [0.40, 0.80], 2 raters, trait prevalence 0.20
kappaSizeCI(
    outcome = "2",
    citype = "two_sided",
    kappa0 = 0.60,
    kappaL = 0.40,
    kappaU = 0.80,
    props = "0.20, 0.80",
    raters = "2",
    alpha = 0.05)
#> 
#>  CONFIDENCE INTERVAL APPROACH FOR THE NUMBER OF SUBJECTS REQUIRED
#> 
#>  <div style='margin:6px 0; padding:8px 10px; border-left:3px solid
#>  #3c8dbc; background-color: rgba(72, 138, 188, 0.06); color:
#>  inherit;'>Required sample size: 118 subjects, each rated by both
#>  raters.<div style='margin:6px 0; padding:8px 10px; border-left:3px
#>  solid #3c8dbc; background-color: rgba(72, 138, 188, 0.06); color:
#>  inherit;'>Note: This is a planning expectation, not a guarantee. The
#>  sample size delivers the stated limits only if the study observes the
#>  anticipated kappa. Roughly half of such studies observe less and
#>  finish with a lower limit short of the target, so plan on a
#>  conservative anticipated kappa or enroll above the figure shown. This
#>  sample size is planned for the model-based goodness-of-fit interval;
#>  it does not establish the requested precision for the Wald, Fisher-z
#>  or bootstrap intervals that agreement software usually reports for
#>  Cohen's or Fleiss' κ. Report the goodness-of-fit interval, or size the
#>  study for the interval that will be reported. For any pair of raters
#>  this κ equals Cohen's κ when the raters share the same category
#>  frequencies (no rater bias); when their frequencies differ, it does
#>  not.
#> Required sample size: 118
#> At least 118 subjects rated by 2 raters are needed for the confidence limits to fall within [0.4, 0.8], if the observed kappa comes in at 0.6.
#> The lower limit (0.4) drives the sample size; the expected upper limit then falls at or inside 0.8.
# }
```
