# Complete Guide to kappaSizePower: Power Analysis for Inter-rater Agreement Studies

## Introduction

The
[`kappaSizePower()`](https://www.serdarbalci.com/meddecide/reference/kappaSizePower.md)
function provides **power analysis for sample size determination** in
inter-rater agreement studies. Unlike fixed sample size analysis, this
function answers the question: *“How many subjects do I need to reject a
specified null kappa when the true kappa is a specified alternative?”*

This is a two-sided goodness-of-fit calculation under a
common-correlation, common-margin model. It is not a generic
Cohen/weighted-kappa or ICC power calculator. The null `kappa0` here
differs from the anticipated `kappa0` in
[`kappaSizeCI()`](https://www.serdarbalci.com/meddecide/reference/kappaSizeCI.md)
and
[`kappaSizeFixedN()`](https://www.serdarbalci.com/meddecide/reference/kappaSizeFixedN.md).
The published formula treats the category proportions as known; actual
power can differ when they are estimated. For binary outcomes the module
adds simulation-based checks; for more categories and raters follow the
displayed advice to simulate the intended analysis.

### When to Use `kappaSizePower`

This function is used for prospective study planning when testing a
single population kappa against a prespecified null value
(`H0: kappa = kappa0` vs `H1: kappa = kappa1`):

- **Designing new agreement studies** with a target two-sided
  goodness-of-fit power against a null kappa
- **Benchmarking a rater panel** against a prespecified fixed null kappa
  when deviations in either direction matter
- **Grant applications** requiring documented sample-size assumptions
  under the common-correlation model
- **Multi-center planning** as a starting approximation before
  design-specific simulation

### Key Concepts

#### Power Analysis Framework

Traditional power analysis determines sample size based on: **Effect
Size + Power + Alpha → Sample Size**

For kappa agreement: **κ₁ - κ₀ + Power + Alpha → Required N**

#### Hypothesis Testing for Agreement

- **H₀**: κ = κ₀ (null hypothesis agreement level)
- **H₁**: κ = κ₁ (alternative hypothesis agreement level)
- **Effect Size**: κ₁ - κ₀ (improvement in agreement)

#### Direction of the alternative

Choose κ₁ to represent the agreement you expect when the null value κ₀
is false. The calculator evaluates power at that design alternative. The
planned test can reject κ₀ for a discrepancy in either direction. If the
study only needs to show that agreement exceeds a minimum, prespecify a
one-sided inference method and plan around it. The [one-sided confidence
limit
example](https://www.serdarbalci.com/meddecide/articles/07-kappasizeci-comprehensive.md)
illustrates the different precision question answered by
[`kappaSizeCI()`](https://www.serdarbalci.com/meddecide/reference/kappaSizeCI.md).

### Explore the jamovi workbook

Open **Kappa Study Planning** in the Data Library and select **Power
Approach for the Number of Subjects Required**. For two raters,
proportions `0.20, 0.80`, null kappa `0.40`, alternative kappa `0.60`,
alpha `0.05` and power `0.80`, the published approximation gives 241
subjects. The confidence-limit planners in the same workbook use `0.60`
as the anticipated kappa. The power calculation uses it as the
alternative and requires a separate null value.

Check the notice banners above the results for sparse agreement patterns
and simulation warnings. When the internal binary-design simulation
detects a material shortfall, the published approximation remains the
headline and the simulated sample size is reported in the warning banner
and the Notes summary sentence. For designs with three to five
categories and three or more raters, simulate the planned analysis to
check whether the published N achieves the desired power.

For binary outcomes the optional refinement aims 0.01 above the target,
capped at 0.999. It stops within 0.015 of that aim or after five steps.
For a target of 0.80, an estimate of 0.795 can satisfy the numerical
tolerance and still fall below target. Read the achieved power and the
stopping reason together. Repeat the design check with independent
simulations before committing to a sample size.

## Theoretical Background

### Inter-rater Agreement Fundamentals

Cohen’s kappa (κ) measures agreement beyond chance:

``` math
\kappa = \frac{p_o - p_e}{1 - p_e}
```

Where: - $`p_o`$ = observed agreement - $`p_e`$ = expected agreement by
chance

#### Agreement Interpretation Guidelines

| Kappa           | Landis & Koch (1977) label |
|-----------------|----------------------------|
| \< 0.00         | Poor                       |
| 0.00 to \< 0.20 | Slight                     |
| 0.20 to \< 0.40 | Fair                       |
| 0.40 to \< 0.60 | Moderate                   |
| 0.60 to \< 0.80 | Substantial                |
| 0.80 to 1.00    | Almost perfect             |

These bands are a descriptive convention proposed by Landis and Koch;
they are not validated clinical thresholds. Which kappa is good enough
depends on the clinical question and the consequences of disagreement,
and should be judged on the confidence interval rather than the point
estimate.

### Power Analysis Theory

#### Sample Size Determinants

Sample size requirements depend on:

1.  **Effect Size (κ₁ - κ₀)**: Larger differences require smaller
    samples
2.  **Desired Power**: Higher power requires larger samples\
3.  **Significance Level (α)**: Stricter levels require larger samples
4.  **Number of Categories**: More categories generally require larger
    samples
5.  **Number of Raters**: More raters can affect sample size
    requirements
6.  **Category Proportions**: Unbalanced distributions may require
    larger samples

#### Statistical Framework

The
[`kappaSizePower()`](https://www.serdarbalci.com/meddecide/reference/kappaSizePower.md)
function uses the `kappaSize` package implementation of power
calculations for different numbers of outcome categories:

#### Binary Outcomes (2 categories)

Uses a one-degree-of-freedom noncentral chi-square approximation based
on expected agreement-pattern probabilities under the null and
alternative. This is an asymptotic goodness-of-fit method, not an exact
finite-sample power calculation.

#### Multi-category Outcomes (3-5 categories)

Uses common-correlation agreement-pattern models for three to five
categories. These do not provide arbitrary covariance structures,
weighted-kappa planning or clustered-subject inference.

## Function Parameters and Usage

### Basic Syntax

\
[`kappaSizePower`](https://www.serdarbalci.com/meddecide/reference/kappaSizePower.md)`(`\
`  outcome ``=`` ``"2"``,           ``# Number of categories (2, 3, 4, or 5)`\
`  kappa0 ``=`` ``0.40``,          ``# Null hypothesis kappa value`\
`  kappa1 ``=`` ``0.60``,          ``# Alternative hypothesis kappa value`\
`  props ``=`` ``"0.30, 0.70"``,   ``# Category proportions`\
`  raters ``=`` ``"2"``,           ``# Number of raters (2-6)`\
`  alpha ``=`` ``0.05``,           ``# Significance level`\
`  power ``=`` ``0.80``            ``# Desired power`\
`)`

### Parameter Details

#### `outcome`: Number of Outcome Categories

- **Options**: “2”, “3”, “4”, “5”
- **Purpose**: Determines which statistical model to use
- **Clinical Examples**:
  - **2**: Disease present/absent, positive/negative test
  - **3**: Mild/moderate/severe disease
  - **4**: A four-grade scale (grades 1–4)
  - **5**: Likert scales, comprehensive rating systems

#### `kappa0`: Null Hypothesis Kappa

- **Range**: 0.01 through 0.99 in jamovi, including both endpoints
- **Purpose**: Current or baseline agreement level
- **Sources**: Literature review, pilot data, current practice
  assessment

#### `kappa1`: Alternative Hypothesis Kappa

- **Range**: 0.01 through 0.99 in jamovi, including both endpoints.
  Choose a value different from `kappa0`.
- **Direction**: The test is two-sided. Choose `kappa1 > kappa0` to plan
  for higher agreement or `kappa1 < kappa0` to plan for lower agreement.
  Either design can reject the null in either direction.
- **Purpose**: Anticipated true population kappa under `H1` for the
  single-panel study being planned
- **Effect Size**: `|kappa1 - kappa0|` represents the departure from the
  null benchmark to detect

#### `props`: Category Proportions

- **Format**: Comma-separated proportions that sum to 1.0
- **Examples**:
  - Binary: “0.25, 0.75” (25% disease prevalence)
  - Three-category: “0.20, 0.50, 0.30”
- **Sources**: Registry data, literature, preliminary studies

#### `raters`: Number of Raters

- **Options**: “2”, “3”, “4”, “5”, “6”
- **Impact**: More raters can improve precision but increase complexity
- **Practical considerations**: Availability, cost, training
  requirements

#### `alpha`: Significance Level

- **Common values**: 0.05 (5%), 0.01 (1%)
- **Impact**: Lower alpha requires larger sample sizes
- **Selection**: Based on field standards and consequence of errors

#### `power`: Desired Power

- **Range**: 0.01 to 0.99, typically \>= 0.80
- **Common values**: 0.80 (80%), 0.90 (90%)
- **Impact**: Higher power requires larger sample sizes
- The analysis flags target power below 0.50. Choose a target in view of
  the consequences of missing the specified difference.

## Clinical Applications and Examples

### Medical Diagnosis Studies

#### Example 1: Emergency Department Pneumonia Detection

**Scenario**: Emergency physicians plan a single-panel reliability study
to test whether chest X-ray agreement for pneumonia detection exceeds a
null benchmark of 0.50 when true agreement is anticipated to be 0.75.

\
`# Emergency department pneumonia reliability study`\
`result`` ``<-`` `[`kappaSizePower`](https://www.serdarbalci.com/meddecide/reference/kappaSizePower.md)`(`\
`  outcome ``=`` ``"2"``,`\
`  kappa0 ``=`` ``0.50``,          ``# Null benchmark kappa`\
`  kappa1 ``=`` ``0.75``,          ``# Anticipated true kappa under H1`\
`  props ``=`` ``"0.25, 0.75"``,   ``# 25% pneumonia prevalence`\
`  raters ``=`` ``"2"``,           ``# Two emergency physicians`\
`  alpha ``=`` ``0.05``,`\
`  power ``=`` ``0.80`\
`)`

**Clinical Context**: - Tests a single panel’s kappa against a fixed
benchmark (`kappa0 = 0.50`) rather than measuring paired
pre/post-training change - Effect size `0.75 - 0.50 = 0.25` determines
the sample size under the common-margin model

#### Example 2: Mammography Screening Enhancement

**Scenario**: Radiologists implementing new BI-RADS standardization want
to demonstrate improved agreement.

\
`# Mammography screening standardization study`\
`result`` ``<-`` `[`kappaSizePower`](https://www.serdarbalci.com/meddecide/reference/kappaSizePower.md)`(`\
`  outcome ``=`` ``"2"``,`\
`  kappa0 ``=`` ``0.60``,          ``# Current moderate agreement`\
`  kappa1 ``=`` ``0.80``,          ``# Target substantial agreement`\
`  props ``=`` ``"0.12, 0.88"``,   ``# 12% positive findings (BI-RADS 4-5)`\
`  raters ``=`` ``"2"``,           ``# Two radiologists`\
`  alpha ``=`` ``0.05``,`\
`  power ``=`` ``0.85``            ``# Higher power for screening validation`\
`)`

**Clinical Context**: - Screening programs require high agreement
levels - Effect size of 0.20 represents substantial improvement - The
85% target is the intended probability of rejecting the null under the
stated alternative. It does not measure the strength of the evidence in
a completed study.

### Multi-Category Medical Assessments

#### Example 3: Heart Failure Severity Staging

**Scenario**: Cardiologists validating new echocardiographic staging
criteria.

\
`# Heart failure staging validation study`\
`result`` ``<-`` `[`kappaSizePower`](https://www.serdarbalci.com/meddecide/reference/kappaSizePower.md)`(`\
`  outcome ``=`` ``"3"``,`\
`  kappa0 ``=`` ``0.55``,          ``# Current moderate agreement`\
`  kappa1 ``=`` ``0.75``,          ``# Target substantial agreement`\
`  props ``=`` ``"0.20, 0.50, 0.30"``,  ``# Mild, Moderate, Severe`\
`  raters ``=`` ``"2"``,           ``# Two cardiologists`\
`  alpha ``=`` ``0.05``,`\
`  power ``=`` ``0.80`\
`)`

**Clinical Context**: - Staging affects treatment decisions -
Standardization improves patient outcomes - Multi-category assessment
adds complexity

#### Example 4: Burn Severity Grading Protocol

**Scenario**: Emergency physicians implementing standardized burn
severity assessment.

\
`# Burn severity grading standardization`\
`result`` ``<-`` `[`kappaSizePower`](https://www.serdarbalci.com/meddecide/reference/kappaSizePower.md)`(`\
`  outcome ``=`` ``"3"``,`\
`  kappa0 ``=`` ``0.60``,          ``# Current moderate agreement`\
`  kappa1 ``=`` ``0.85``,          ``# Target almost perfect agreement`\
`  props ``=`` ``"0.40, 0.35, 0.25"``,  ``# First, Second, Third degree`\
`  raters ``=`` ``"3"``,           ``# Three emergency physicians`\
`  alpha ``=`` ``0.05``,`\
`  power ``=`` ``0.80`\
`)`

**Clinical Context**: - Burn severity affects triage decisions - Large
effect size (0.25) represents major improvement - Multiple raters
increase reliability

### Complex Multi-Category Studies

#### Example 5: Tumor Grading Standardization

**Scenario**: Pathologists implementing standardized tumor grading
criteria.

\
`# Tumor grading standardization study`\
`result`` ``<-`` `[`kappaSizePower`](https://www.serdarbalci.com/meddecide/reference/kappaSizePower.md)`(`\
`  outcome ``=`` ``"4"``,`\
`  kappa0 ``=`` ``0.60``,          ``# Current moderate agreement`\
`  kappa1 ``=`` ``0.80``,          ``# Target substantial agreement`\
`  props ``=`` ``"0.15, 0.25, 0.35, 0.25"``,  ``# Grade 1, 2, 3, 4`\
`  raters ``=`` ``"3"``,           ``# Three pathologists`\
`  alpha ``=`` ``0.05``,`\
`  power ``=`` ``0.80`\
`)`

**Clinical Context**: - Tumor grading affects treatment decisions -
Standardization reduces inter-institutional variability - Four
categories require careful power analysis

#### Example 6: Cognitive Assessment Tool Validation

**Scenario**: Neuropsychologists validating structured cognitive
assessment protocol.

\
`# Cognitive assessment tool validation`\
`result`` ``<-`` `[`kappaSizePower`](https://www.serdarbalci.com/meddecide/reference/kappaSizePower.md)`(`\
`  outcome ``=`` ``"4"``,`\
`  kappa0 ``=`` ``0.55``,          ``# Current moderate agreement`\
`  kappa1 ``=`` ``0.75``,          ``# Target substantial agreement`\
`  props ``=`` ``"0.20, 0.30, 0.30, 0.20"``,  ``# Normal, MCI, Mild, Moderate+ dementia`\
`  raters ``=`` ``"2"``,           ``# Two neuropsychologists`\
`  alpha ``=`` ``0.05``,`\
`  power ``=`` ``0.80`\
`)`

**Clinical Context**: - Cognitive assessment affects care planning -
Structured protocols improve consistency - Effect size of 0.20
represents meaningful improvement

### High-Precision Research Applications

#### Example 7: Surgical Complication Grading

**Scenario**: Surgeons implementing standardized Clavien-Dindo
classification.

\
`# Surgical complication grading validation`\
`result`` ``<-`` `[`kappaSizePower`](https://www.serdarbalci.com/meddecide/reference/kappaSizePower.md)`(`\
`  outcome ``=`` ``"4"``,`\
`  kappa0 ``=`` ``0.65``,          ``# Current substantial agreement`\
`  kappa1 ``=`` ``0.85``,          ``# Target almost perfect agreement`\
`  props ``=`` ``"0.40, 0.30, 0.20, 0.10"``,  ``# None, Grade I, II, III+`\
`  raters ``=`` ``"3"``,           ``# Three surgeons`\
`  alpha ``=`` ``0.01``,           ``# Strict significance level`\
`  power ``=`` ``0.90``            ``# High power requirement`\
`)`

**Clinical Context**: - Surgical outcomes require high precision -
Strict alpha (0.01) and high power (90%) for rigorous validation - Large
effect size (0.20) represents substantial improvement

#### Example 8: Biomarker Expression Assessment

**Scenario**: Pathologists standardizing immunohistochemical scoring.

\
`# Biomarker expression standardization`\
`result`` ``<-`` `[`kappaSizePower`](https://www.serdarbalci.com/meddecide/reference/kappaSizePower.md)`(`\
`  outcome ``=`` ``"3"``,`\
`  kappa0 ``=`` ``0.70``,          ``# Current substantial agreement`\
`  kappa1 ``=`` ``0.90``,          ``# Target almost perfect agreement`\
`  props ``=`` ``"0.30, 0.45, 0.25"``,  ``# Low, Moderate, High expression`\
`  raters ``=`` ``"2"``,           ``# Two pathologists`\
`  alpha ``=`` ``0.01``,           ``# Strict significance level`\
`  power ``=`` ``0.90``            ``# High power requirement`\
`)`

**Clinical Context**: - Biomarker scoring affects treatment decisions -
Research applications require high precision - Large effect size (0.20)
with strict criteria

## Advanced Applications

### Effect Size Considerations

#### Small Effect Sizes (κ₁ - κ₀ \< 0.20)

Require large sample sizes but may be clinically meaningful:

\
`# Small but clinically significant improvement`\
`result`` ``<-`` `[`kappaSizePower`](https://www.serdarbalci.com/meddecide/reference/kappaSizePower.md)`(`\
`  outcome ``=`` ``"2"``,`\
`  kappa0 ``=`` ``0.70``,          ``# Already substantial agreement`\
`  kappa1 ``=`` ``0.80``,          ``# Modest improvement`\
`  props ``=`` ``"0.50, 0.50"``,   ``# Balanced categories`\
`  raters ``=`` ``"2"``,`\
`  alpha ``=`` ``0.05``,`\
`  power ``=`` ``0.80`\
`)`

#### Large Effect Sizes (\|κ₁ - κ₀\| \> 0.30)

Require smaller sample sizes, easier to detect:

\
`# Large separation between null benchmark and anticipated kappa`\
`result`` ``<-`` `[`kappaSizePower`](https://www.serdarbalci.com/meddecide/reference/kappaSizePower.md)`(`\
`  outcome ``=`` ``"2"``,`\
`  kappa0 ``=`` ``0.30``,          ``# Null benchmark kappa`\
`  kappa1 ``=`` ``0.70``,          ``# Anticipated true kappa`\
`  props ``=`` ``"0.25, 0.75"``,`\
`  raters ``=`` ``"2"``,`\
`  alpha ``=`` ``0.05``,`\
`  power ``=`` ``0.80`\
`)`

### Dealing with Unbalanced Proportions

#### Rare Event Studies

\
`# Rare disease diagnosis agreement`\
`result`` ``<-`` `[`kappaSizePower`](https://www.serdarbalci.com/meddecide/reference/kappaSizePower.md)`(`\
`  outcome ``=`` ``"2"``,`\
`  kappa0 ``=`` ``0.60``,`\
`  kappa1 ``=`` ``0.80``,`\
`  props ``=`` ``"0.05, 0.95"``,   ``# 5% rare disease prevalence`\
`  raters ``=`` ``"3"``,`\
`  alpha ``=`` ``0.05``,`\
`  power ``=`` ``0.80`\
`)`

**Considerations for Unbalanced Data**: - May require larger sample
sizes - Consider stratified analysis approaches - Validate results with
simulation studies

### High-Power Study Designs

#### Research Validation Studies

\
`# High-power research validation`\
`result`` ``<-`` `[`kappaSizePower`](https://www.serdarbalci.com/meddecide/reference/kappaSizePower.md)`(`\
`  outcome ``=`` ``"5"``,`\
`  kappa0 ``=`` ``0.50``,`\
`  kappa1 ``=`` ``0.70``,`\
`  props ``=`` ``"0.10, 0.20, 0.35, 0.25, 0.10"``,`\
`  raters ``=`` ``"4"``,`\
`  alpha ``=`` ``0.01``,           ``# Strict significance`\
`  power ``=`` ``0.95``            ``# Very high power`\
`)`

**High-Power Considerations**: - Necessary for definitive validation
studies - Required for regulatory submissions - Increases sample size
requirements substantially

### Multi-Center Study Planning

#### Coordinated Research Networks

\
`# Multi-center standardization study`\
`result`` ``<-`` `[`kappaSizePower`](https://www.serdarbalci.com/meddecide/reference/kappaSizePower.md)`(`\
`  outcome ``=`` ``"4"``,`\
`  kappa0 ``=`` ``0.55``,          ``# Current multi-center variability`\
`  kappa1 ``=`` ``0.75``,          ``# Target standardized agreement`\
`  props ``=`` ``"0.25, 0.30, 0.25, 0.20"``,`\
`  raters ``=`` ``"3"``,           ``# Representative raters per site`\
`  alpha ``=`` ``0.05``,`\
`  power ``=`` ``0.85``            ``# Higher power for multi-center`\
`)`

**Multi-Center Considerations**: - Account for between-site
variability - Consider hierarchical study designs - Plan for adequate
power at each site

## Best Practices and Guidelines

### Study Design Considerations

#### 1. **Realistic Effect Size Setting**

- Base κ₀ on literature review or pilot data
- Set κ₁ to represent clinically meaningful improvement
- Consider that improvement often decreases in real-world settings

#### 2. **Proportion Estimation**

- Use registry data or large databases when available
- Consider temporal and geographical variations
- Account for selection bias in study populations

#### 3. **Power and Alpha Selection**

**Standard Approaches**: - **α = 0.05, Power = 0.80**: Most clinical
studies - **α = 0.01, Power = 0.90**: High-stakes validation studies -
**α = 0.05, Power = 0.85**: Regulatory submissions

#### 4. **Rater Selection and Training**

- **Training**: Ensure consistent training across raters
- **Experience**: Balance expertise with availability
- **Independence**: Maintain rater independence during assessment
- **Calibration**: Consider calibration exercises

### Common Pitfalls and Solutions

#### 1. **Unrealistic Effect Size Expectations**

**Problem**: Setting κ₁ too high based on ideal conditions

**Solution**: - Review literature for realistic agreement levels -
Conduct pilot studies under actual conditions - Account for
implementation challenges

#### 2. **Ignoring Practical Constraints**

**Problem**: Sample size calculations that exceed feasible recruitment

**Solution**: - Consider feasibility during planning - Explore
alternative study designs - Plan for adaptive or sequential designs

#### 3. **Inadequate Baseline Assessment**

**Problem**: An unjustified null κ₀ or optimistic alternative κ₁ leading
to an unsuitable design

**Solution**: - Conduct thorough baseline assessment - Use multiple data
sources for κ₀ estimation - Consider sensitivity analyses

#### 4. **Overlooking Implementation Complexity**

**Problem**: Not accounting for real-world implementation challenges

**Solution**: - Plan for training and calibration time - Account for
rater availability and scheduling - Consider quality control procedures

### Quality Assurance Framework

#### Pre-study Planning Checklist

- [ ] Literature review completed for realistic κ₀ and κ₁ values
- [ ] Proportion estimates obtained from reliable sources
- [ ] Power analysis conducted with multiple scenarios
- [ ] Feasibility assessment completed
- [ ] Rater training protocol established
- [ ] Quality control procedures defined

#### During-study Monitoring

- [ ] Interim agreement assessments conducted
- [ ] Rater consistency monitored
- [ ] Protocol adherence documented
- [ ] Sample size adequacy reassessed

#### Post-study Validation

- [ ] Achieved agreement levels compared to predictions
- [ ] Power analysis assumptions validated
- [ ] Lessons learned documented for future studies

## Interpretation of Results

### Understanding Power Analysis Output

The
[`kappaSizePower()`](https://www.serdarbalci.com/meddecide/reference/kappaSizePower.md)
function provides:

1.  **Required Sample Size**: Number of subjects needed
2.  **Study Design Summary**: Comprehensive explanation of parameters
    and context

#### Sample Size Interpretation

**Key Considerations**: - Sample size refers to number of subjects rated
by all raters - Consider dropout rates and missing data - Plan for
quality control assessments

#### Clinical Decision Making

Use results to: - **Justify study feasibility** in grant applications -
**Set recruitment targets** for multi-center studies - **Inform resource
planning** for training and implementation - **Support protocol
development**

### Reporting Guidelines

#### In Grant Applications

“Power analysis using
[`kappaSizePower()`](https://www.serdarbalci.com/meddecide/reference/kappaSizePower.md)
in `meddecide` indicated that N subjects are required to reject the null
kappa κ₀=X when the true kappa is κ₁=Y in a two-sided goodness-of-fit
test with 80% power at the 5% significance level under a common-margin
model.”

#### In Study Protocols

Detail the power analysis assumptions including: - Baseline agreement
estimates and sources - Target agreement levels and justification -
Effect size rationale - Power and alpha selection rationale

#### In Manuscripts

Report both the power analysis and achieved results: - Compare observed
agreement to predicted levels - Discuss any discrepancies between
planned and achieved parameters - Address implications for study
conclusions

## Troubleshooting Common Issues

### Error Messages and Solutions

#### Warning: “Alternative below the null”

κ₁ is smaller than κ₀, so power is calculated for a lower true kappa. If
your design anticipates higher agreement, enter the expected value as κ₁
and keep the prespecified benchmark as κ₀.

\
[`kappaSizePower`](https://www.serdarbalci.com/meddecide/reference/kappaSizePower.md)`(``kappa0 ``=`` ``0.60``, kappa1 ``=`` ``0.70``, props ``=`` ``"0.20, 0.80"``)`

#### “Proportions must sum to 1”

**Cause**: Category proportions don’t sum to exactly 1.0

**Solution**: Adjust proportions or use normalized values

\
`# Incorrect`\
`props`` ``=`` ``"0.25, 0.80"``  ``# Sums to 1.05`\
\
`# Correct`\
`props`` ``=`` ``"0.24, 0.76"``  ``# Sums to 1.00`

#### Warning: “Low power”

**Cause**: the requested power is below 0.50, so the study is more
likely to miss κ₁ than to detect it.

**Solution**: use a conventional power of 0.80 or 0.90.

\
[`kappaSizePower`](https://www.serdarbalci.com/meddecide/reference/kappaSizePower.md)`(``power ``=`` ``0.80``)`

### Computational Issues

#### Very Large Sample Size Requirements

When sample sizes exceed feasible limits:

**Solutions**: - Reconsider κ₁: a larger, still clinically meaningful
difference (κ₁ - κ₀) needs fewer subjects - Do not go below a power of
0.80 just to reduce the sample size - Consider multi-stage or adaptive
designs - Explore alternative study approaches

#### Small Effect Sizes

For very small effect sizes (κ₁ - κ₀ \< 0.10):

**Considerations**: - Ensure clinical meaningfulness of small
improvements - Consider cost-benefit of large sample requirements -
Explore whether the improvement justifies the study

#### Complex Multi-rater Scenarios

With 4-5 raters and 4-5 categories:

**Solutions**: - Ensure computational stability with adequate samples -
Consider phased implementation approaches - Validate with simulation
studies

## Future Directions and Related Tools

### Complementary Functions

The
[`kappaSizePower()`](https://www.serdarbalci.com/meddecide/reference/kappaSizePower.md)
function works alongside:

- **[`kappaSizeFixedN()`](https://www.serdarbalci.com/meddecide/reference/kappaSizeFixedN.md)**:
  For an expected one-sided lower confidence bound with fixed N
- **Other agreement functions**: For post-hoc agreement assessment
- **Sample size calculators**: For comprehensive study planning

### Advanced Methods

For specialized scenarios, consider:

- **Weighted kappa**: For ordinal categories with meaningful ordering
- **Multilevel models**: For hierarchical data structures
- **Bayesian approaches**: For incorporating prior information
- **Sequential designs**: For adaptive sample size modification

### Software Integration

The function integrates well with:

- **jamovi**: User-friendly interface for clinical researchers
- **R workflows**: Programmable analysis pipelines
- **Reproducible research**: RMarkdown and Quarto integration

## Summary

The
[`kappaSizePower()`](https://www.serdarbalci.com/meddecide/reference/kappaSizePower.md)
function provides essential power analysis capabilities for inter-rater
agreement studies. Key takeaways:

1.  **Use for prospective study planning** requiring specific power
    levels
2.  **Provides approximate sample sizes** for a prespecified null and
    alternative; confirm achieved power for the intended analysis
3.  **Supports 2-5 categories** and 2-6 raters under the stated model
4.  **Requires distinct κ₀ and κ₁**, with the clinically justified
    alternative specified in advance
5.  **Integrates with comprehensive research planning** workflows

This plans a test of one population kappa against a specified null; it
is not a test of change before and after training or a comparison of two
rater panels. The sample-size formula is approximate. Read the
achieved-power and sparse-cell notices, and simulate the intended
analysis before finalizing a study.

## References

1.  Cohen, J. (1960). A coefficient of agreement for nominal scales.
    Educational and Psychological Measurement, 20(1), 37-46.

2.  Fleiss, J. L., Levin, B., & Paik, M. C. (2003). Statistical methods
    for rates and proportions. John Wiley & Sons.

3.  Gwet, K. L. (2014). Handbook of inter-rater reliability: The
    definitive guide to measuring the extent of agreement among raters.
    Advanced Analytics, LLC.

4.  Landis, J. R., & Koch, G. G. (1977). The measurement of observer
    agreement for categorical data. Biometrics, 33(1), 159-174.

5.  Shoukri, M. M. (2011). Measures of interobserver agreement and
    reliability. Chapman and Hall/CRC.

------------------------------------------------------------------------

*This vignette was generated using the `meddecide` R package. For more
information, visit the [meddecide
documentation](https://www.serdarbalci.com/meddecide/).*
