# Power Approach for the Number of Subjects Required

Sample size for an interobserver agreement study sized to reject a null
kappa (kappa0) in favor of an alternative kappa (kappa1) at a given
two-sided significance level and power - the power approach of the
kappaSize package. Use kappaSizeCI for a target confidence-interval
width, and kappaSizeFixedN when the number of subjects is already fixed.

## Usage

``` r
kappaSizePower(
  outcome = "2",
  kappa0 = 0.4,
  kappa1 = 0.6,
  props = "0.20, 0.80",
  raters = "2",
  alpha = 0.05,
  power = 0.8
)
```

## Arguments

- outcome:

  Number of outcome levels (categories) of the rated variable.

- kappa0:

  The null hypothesis value of kappa - the level of agreement the study
  tests against, versus the alternative kappa1. kappaSize documents this
  argument as "the null hypothesis for the kappa hypothesis test". It is
  NOT the anticipated value; kappaSizeCI and kappaSizeFixedN use kappa0
  for the anticipated value, which is a different quantity.

- kappa1:

  The alternative hypothesis value of kappa - the level of agreement the
  study should be able to detect against kappa0 (kappaSize: "the
  alternate hypothesis for the kappa hypothesis test").

- props:

  Anticipated share of subjects in each outcome category as a single
  string, separated by commas, semicolons or spaces, using a decimal
  point, and summing to 1 (for example "0.20, 0.80" for a finding
  present in one case in five). For a binary outcome a single prevalence
  is enough. Enter exactly one value per outcome level otherwise.

- raters:

  Number of raters who will each rate every subject (2 to 6).

- alpha:

  Two-sided significance level (capped at 0.20; must be below the
  power).

- power:

  Probability of rejecting kappa0 when the true agreement is kappa1 (1 -
  type II error). Conventional values are 0.80 or 0.90; must exceed
  alpha.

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
# kappaSize::PowerBinary example: test kappa0 = 0.4 against kappa1 = 0.6
# with a trait prevalence of 0.30, two raters, alpha 0.05 and power 0.80
kappaSizePower(
    outcome = "2",
    kappa0 = 0.4,
    kappa1 = 0.6,
    props = "0.30",
    raters = "2",
    alpha = 0.05,
    power = 0.80)
#> 
#>  POWER APPROACH FOR THE NUMBER OF SUBJECTS REQUIRED
#> 
#>  <div style='margin:6px 0; padding:8px 10px; border-left:3px solid
#>  #3c8dbc; background-color: rgba(72, 138, 188, 0.06); color:
#>  inherit;'>Required sample size: 191 subjects, each rated by both
#>  raters.<div style='margin:6px 0; padding:8px 10px; border-left:3px
#>  solid #3c8dbc; background-color: rgba(72, 138, 188, 0.06); color:
#>  inherit;'>Note: Methodology. Power-based sample size for a two-sided
#>  test of H0: kappa = κ₀ against H1: kappa = κ₁, using the
#>  goodness-of-fit (non-central chi-square) approach of Donner and
#>  Eliasziw (two raters, binary outcome), Altaye, Donner and Klar (binary
#>  outcome, more raters) and Altaye, Donner and Eliasziw (three to five
#>  categories), as implemented in the kappaSize package (Rotondi and
#>  Donner). Kappa here is the unweighted intraclass kappa for nominal
#>  categories (Scott's pi for two raters, Fleiss' kappa for more), which
#>  assumes that all raters share the same category prevalences; when
#>  raters differ systematically (rater bias), other methods are more
#>  appropriate. The sample size is for the papers' goodness-of-fit
#>  chi-square test on one degree of freedom, computed over the cells in
#>  which all raters agree on a category plus one pooled cell for any
#>  disagreement; a likelihood-ratio test of kappa is an approximate
#>  alternative. Like the published formulas, it treats the expected
#>  proportions as known and rests on a large-sample approximation, so the
#>  power actually achieved can differ from the stated power in either
#>  direction: by several percentage points in many designs, and by much
#>  more with several raters or a rare finding. For a binary outcome the
#>  analysis therefore simulates the recommended test at the sample size
#>  shown and, when the simulated power falls more than 0.03 short, gives
#>  a simulated sample size; with three to five categories and three or
#>  more raters, where the simulated power at the published sample size
#>  was below 0.75 for a stated 0.80 in 8 of 12 designs checked, a note
#>  asks for the sample size to be confirmed by simulation (both from 10
#>  subjects upwards). With two raters, estimate the prevalence for the
#>  test by maximum likelihood with kappa held at κ₀ rather than plugging
#>  in the overall proportion of positive ratings, as the published
#>  procedure does: in simulations of a rare finding (1 to 5 cases in 100)
#>  at a 0.05 level, the plug-in test rejected a true κ₀ at a rate of
#>  0.055-0.066 and the maximum-likelihood version at 0.043-0.052. It does
#>  not apply to weighted kappa for ordered grades; for an ordinal grading
#>  study either treat the grades as nominal categories or use a dedicated
#>  weighted-kappa method. It answers 'how many subjects do I need to
#>  reject κ₀ in favor of κ₁?' - not how precisely kappa will be
#>  estimated; to plan the expected confidence limits around an
#>  anticipated kappa, use kappaSizeCI instead. Note that κ₀ here is the
#>  null hypothesis value, whereas in kappaSizeCI and kappaSizeFixedN it
#>  is the agreement you anticipate observing.
#> A minimum of 191 subjects are required for this study of interobserver agreement. Power-Based Sample Size Estimation for Studies of Interobserver Agreement with a Binary Outcome 
#>  
#> Assuming: 
#> Kappa0: 0.4 
#> Kappa1: 0.6 
#> Event Proportion: 0.3 
#> Type I Error Rate (alpha) = 0.05 and Power = 0.8
#>  
#> A minimum of 191 subjects are required for this study of interobserver agreement if 2 raters are available. 
#>  This is a POWER calculation: it returns the number of subjects needed to
#> REJECT κ₀ in favor of κ₁ in a two-sided test at the stated significance level
#> and power. It answers a different question from the confidence-interval
#> approach (kappaSizeCI), which sizes a study so that the expected confidence
#> limits around an anticipated kappa fall at chosen values, so the two will not
#> agree on a sample size for the same study - pick the one that matches how the
#> result will be reported.
#> 
#> Researchers would like to determine the required sample size to test the null
#> hypothesis kappa = 0.4 against the alternative kappa = 0.6 at a two-sided
#> significance level of 0.05 with power 0.80, in a study of interobserver
#> agreement with 2 raters.
#> Further suppose that the prevalence of the trait is 0.3.
#> The required sample size is 191 subjects.
# }
```
