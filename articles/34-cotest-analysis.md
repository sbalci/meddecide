# Co-Testing Analysis of Two Diagnostic Tests

## Introduction to Co-Testing Analysis

The named scenarios and numerical accuracy/dependence values below are
teaching assumptions, not guideline estimates or validated diagnostic
pathways. Use paired evidence from the intended population and a
justified reference standard. Sharing a specimen or mechanism suggests
checking dependence; it does not quantify it. See [Choosing and
interpreting an
analysis](https://www.serdarbalci.com/meddecide/articles/17-methods-and-interpretation.md).

**Co-Testing Analysis**
([`cotest()`](https://www.serdarbalci.com/meddecide/reference/cotest.md))
calculates post-test disease probabilities for two simultaneous binary
tests under specified assumptions about their accuracy, prevalence, and
dependence. It reports the probability for exact result patterns such as
`Test 1 positive only` as well as the combined rules.

### Try the saved analyses in jamovi

Open **Histopathology Diagnostic and Agreement Examples** from the
meddecide Data Library. Compare the two saved **Co-Testing Analysis**
runs. The test accuracy inputs and prevalence stay fixed. One run
assumes conditional independence and the other supplies two conditional
correlations. Start with **Both Tests Positive** and **Either Test
Positive** and compare the two post-test probabilities. The Fagan
nomogram uses the OR rule, so its positive arm belongs to the **Either
Test Positive** row. Open **Test Dependence** to see the fitted model
and any adjustments to the entered correlations.

With custom inputs, enter sensitivity and specificity from 0.01 to 0.99
and prevalence from 0.001 to 0.999 as proportions. Near perfect
dependence, a discordant pattern can be very rare in both groups. A
rounded probability of zero may still represent a positive value. If the
pattern is impossible in both groups, its post-test probability is
undefined.

### Key Concepts

#### Post-Test Probability

The probability of disease after obtaining test results, calculated
using Bayes’ theorem.

#### Test Independence

Whether knowing one test result changes the probability of the other
result among people in the same disease-status group. This is a
statistical property of the paired results.

#### Likelihood Ratios

- **Positive Likelihood Ratio (PLR)**: How much more likely a positive
  result is in diseased vs. non-diseased patients
- **Negative Likelihood Ratio (NLR)**: How much more likely a negative
  result is in diseased vs. non-diseased patients

## Understanding Test Independence vs. Dependence

### Independent Tests

Set both sensitivity and specificity to 0.75 for test 1 and 0.25 for
test 2. Under conditional independence the probability of two negatives
is 0.25 × 0.75 = 0.1875 in both reference groups. A rule calling either
positive gives the same positive rate in the two groups. Its likelihood
ratios are both 1. The two individual Youden indices are +0.50 and
−0.50. Check the direction of the second test before using that rule.

Tests are **conditionally independent** when the paired positive
probability equals the product of the marginal positive probabilities
within each disease-status group.

**Mathematical formulation for independent tests:** - P(Test1+ and
Test2+ \| Disease+) = Sensitivity₁ × Sensitivity₂ - P(Test1+ and Test2+
\| Disease-) = (1-Specificity₁) × (1-Specificity₂)

### Dependent Tests

Tests are **conditionally dependent** when knowing one test result
changes the probability of the other test result, even when disease
status is known.

**When tests are likely dependent:** - Both tests measure similar
biological phenomena - Tests use the same specimen or mechanism - Tests
are affected by the same confounding factors

## Clinical Examples

### Example 1: COVID-19 Screening with Independent Tests

Let’s analyze a scenario where we use an antigen test and PCR test for
COVID-19 screening, assuming they are independent.

``` r

# COVID-19 screening with antigen + PCR (independent)
covid_independent <- cotest(
  test1_sens = 0.68,    # Antigen test sensitivity
  test1_spec = 0.99,    # Antigen test specificity
  test2_sens = 0.95,    # PCR test sensitivity
  test2_spec = 0.99,    # PCR test specificity
  prevalence = 0.05,    # Community prevalence (5%)
  indep = TRUE,         # Assume independence
  fagan = TRUE,         # Show Fagan nomogram
  fnote = TRUE          # Show explanatory footnotes
)

print(covid_independent)
#> 
#>  CO-TESTING ANALYSIS
#> 
#>  Test Parameters                                                        
#>  ────────────────────────────────────────────────────────────────────── 
#>    Test      Sensitivity    Specificity    Positive LR    Negative LR   
#>  ────────────────────────────────────────────────────────────────────── 
#>    Test 1      68.00 % ᵃ      99.00 % ᵇ        68.00 ᵈ      0.32323 ᵉ   
#>    Test 2      95.00 % ᶠ      99.00 % ᵍ        95.00 ᵈ      0.05051 ᵉ   
#>  ────────────────────────────────────────────────────────────────────── 
#>    Note. Worth checking: if a test's sensitivity plus specificity
#>    is below 1, a positive result makes disease less likely, which
#>    usually means its sensitivity and specificity (or its positive
#>    and negative categories) have been entered the wrong way round.
#>    Prevalence should be the pre-test probability in the population
#>    you are testing, not the figure from the study that validated
#>    the test.
#>    Note. LR+ is how many times more likely a positive result is in
#>    someone with the disease than in someone without it; LR- is the
#>    same ratio for a negative result. A common rule of thumb
#>    (Jaeschke et al. 1994) reads values above 10 or below 0.1 as
#>    large shifts in the probability of disease, 5 to 10 or 0.1 to
#>    0.2 as moderate, 2 to 5 or 0.2 to 0.5 as small, and 0.5 to 2 as
#>    little change; it is a convention to help reading, not a
#>    threshold.
#>    ᵃ Proportion of diseased patients correctly identified by Test 1
#>    ᵇ Proportion of non-diseased patients correctly identified by
#>    Test 1
#>    ᵈ Positive Likelihood Ratio: how much more likely a positive
#>    result is in diseased vs. non-diseased patients
#>    ᵉ Negative Likelihood Ratio: how much more likely a negative
#>    result is in diseased vs. non-diseased patients
#>    ᶠ Proportion of diseased patients correctly identified by Test 2
#>    ᵍ Proportion of non-diseased patients correctly identified by
#>    Test 2
#> 
#> 
#>  Co-Testing Results                                                                                            
#>  ───────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Scenario                                Post-test Probability    Relative to Prevalence    Post-test Odds   
#>  ───────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Either Test Positive (Parallel Rule)                72.24 % ᵃ                14.44828 ᵇ          2.6025 ᵈ   
#>    Test 1 Positive Only                                15.31 % ᵃ                 3.06168 ᵇ          0.1808 ᵈ   
#>    Test 2 Positive Only                                61.78 % ᵃ                12.35521 ᵇ          1.6162 ᵈ   
#>    Both Tests Positive                                 99.71 % ᵃ                19.94135 ᵇ        340.0000 ᵈ   
#>    Both Tests Negative                                  0.09 % ᵃ                 0.01717 ᵇ        8.592e-4 ᵈ   
#>  ───────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Note. Sensitivity, specificity and prevalence are treated as exact. These post-test probabilities
#>    therefore carry <i>no</i> confidence interval and do not reflect sampling uncertainty in the values
#>    entered — published test performance estimates and local prevalence both vary.
#>    ᵃ Probability of disease after obtaining this test result combination
#>    ᵇ How many times more (or less) likely disease is after testing compared to before testing
#>    ᵈ Post-test odds: probability of disease divided by probability of no disease. Odds of 1 mean a 50%
#>    probability; odds of 9 mean 90%.
#> 
#> 
#>  The two tests are run in parallel on the same subject and are assumed
#>  to be conditionally independent: within the diseased group, and again
#>  within the non-diseased group, the result of one test carries no
#>  information about the other, so each joint probability is the plain
#>  product of the two tests' sensitivities (or false-positive rates).
#> 
#>  If the two tests in fact tend to err together — same specimen, same
#>  operator, same biology — independence usually overstates how much the
#>  pair adds, and which rows move up or down depends on where the
#>  dependence lies (see *Understanding Test Dependence*). Clear *Assume
#>  the two tests are conditionally independent* and enter a dependence
#>  parameter to see how far the conclusion moves.
#> 
#>  Reading the results (a rough guide):
#> 
#>  Disease prevalence (pre-test probability): 5.0%
#> 
#>  Either test positive (parallel rule): 72.2% probability (14.4x
#>  increase) - combined likelihood ratio 49.4; by the usual rule of
#>  thumb, a large shift towards disease
#> 
#>  Both tests positive: 99.71% probability (19.9x increase) - combined
#>  likelihood ratio 6460; by the usual rule of thumb, a large shift
#>  towards disease
#> 
#>  Both tests negative: 0.086% probability (0.0172x of prevalence, a
#>  decrease) - combined likelihood ratio 0.0163; by the usual rule of
#>  thumb, a large shift away from disease
#> 
#>  Single positive test:
#> 
#> 
#>  Test 1 positive only: 15.3% - combined likelihood ratio 3.43; by the
#>  usual rule of thumb, a small shift towards disease
#>  Test 2 positive only: 61.8% - combined likelihood ratio 30.7; by the
#>  usual rule of thumb, a large shift towards disease
#> 
#>  <p style='font-size: 90%;'>These descriptions apply a conventional
#>  rule of thumb for likelihood ratios (Jaeschke et al. 1994) to help
#>  read the table. They are a guide, not a clinical judgement; the
#>  numbers are in the table above.
#> 
#>  <div style='background-color: rgba(33, 152, 255, 0.07); padding: 10px;
#>  border-radius: 5px; margin-top: 15px; color: inherit;'>
#> 
#> 
#>  Copy-ready summary:
#> 
#>  <p style='font-family: monospace; font-size: 12px;'>Co-testing with
#>  Test 1 (sensitivity 68%, specificity 99%) and Test 2 (sensitivity 95%,
#>  specificity 99%) at a pre-test probability of 5.0% gave calculated
#>  post-test probabilities of disease of 72.2% after a positive result on
#>  either test (the parallel rule; 14.4x increase), 99.71% when both
#>  tests were positive (19.9x increase) and 0.086% when both were
#>  negative (reduced to 0.0172x of prevalence). The calculation assumes
#>  both tests are performed in parallel and are conditionally
#>  independent. Sensitivity, specificity and prevalence were treated as
#>  exact, so these probabilities carry no confidence interval.
```

![](34-cotest-analysis_files/figure-html/covid_independent-1.png)

#### Interpretation

- **Pre-test probability**: 5% (community prevalence)
- **Both tests positive**: Dramatically increases disease probability
  (`LR(+,+) = PLR1 * PLR2` under conditional independence)
- **Both tests negative**: Substantially decreases disease probability
  (`LR(-,-) = NLR1 * NLR2`)
- **Discordant results (`T1+ / T2-` or `T1- / T2+`)**: Both results
  update the odds together — the positive test raises disease odds while
  the negative test lowers them (`LR(+,-) = PLR1 * NLR2` and
  `LR(-,+) = NLR1 * PLR2` under conditional independence), so the
  post-test probability differs from either single test alone.

### Example 2: COVID-19 Screening with Dependent Tests

Now let’s consider the same tests but account for potential dependence
(e.g., both tests may be affected by viral load).

``` r

# COVID-19 screening with antigen + PCR (dependent)
covid_dependent <- cotest(
  test1_sens = 0.68,    # Antigen test sensitivity
  test1_spec = 0.99,    # Antigen test specificity
  test2_sens = 0.95,    # PCR test sensitivity
  test2_spec = 0.99,    # PCR test specificity
  prevalence = 0.05,    # Community prevalence (5%)
  indep = FALSE,        # Account for dependence
  cond_dep_pos = 0.15,  # Dependence in COVID+ patients
  cond_dep_neg = 0.05,  # Dependence in COVID- patients
  fagan = TRUE,         # Show Fagan nomogram
  fnote = TRUE          # Show explanatory footnotes
)

print(covid_dependent)
#> 
#>  CO-TESTING ANALYSIS
#> 
#>  Test Parameters                                                        
#>  ────────────────────────────────────────────────────────────────────── 
#>    Test      Sensitivity    Specificity    Positive LR    Negative LR   
#>  ────────────────────────────────────────────────────────────────────── 
#>    Test 1      68.00 % ᵃ      99.00 % ᵇ        68.00 ᵈ      0.32323 ᵉ   
#>    Test 2      95.00 % ᶠ      99.00 % ᵍ        95.00 ᵈ      0.05051 ᵉ   
#>  ────────────────────────────────────────────────────────────────────── 
#>    Note. Worth checking: if a test's sensitivity plus specificity
#>    is below 1, a positive result makes disease less likely, which
#>    usually means its sensitivity and specificity (or its positive
#>    and negative categories) have been entered the wrong way round.
#>    Prevalence should be the pre-test probability in the population
#>    you are testing, not the figure from the study that validated
#>    the test.
#>    Note. LR+ is how many times more likely a positive result is in
#>    someone with the disease than in someone without it; LR- is the
#>    same ratio for a negative result. A common rule of thumb
#>    (Jaeschke et al. 1994) reads values above 10 or below 0.1 as
#>    large shifts in the probability of disease, 5 to 10 or 0.1 to
#>    0.2 as moderate, 2 to 5 or 0.2 to 0.5 as small, and 0.5 to 2 as
#>    little change; it is a convention to help reading, not a
#>    threshold.
#>    Note. These likelihood ratios describe each test <i>on its
#>    own</i>. Because the two tests are modeled as conditionally
#>    dependent, the combined likelihood ratio is <b>not</b> their
#>    product — use the Post-test Odds column of the Co-Testing
#>    Results table instead.
#>    ᵃ Proportion of diseased patients correctly identified by Test 1
#>    ᵇ Proportion of non-diseased patients correctly identified by
#>    Test 1
#>    ᵈ Positive Likelihood Ratio: how much more likely a positive
#>    result is in diseased vs. non-diseased patients
#>    ᵉ Negative Likelihood Ratio: how much more likely a negative
#>    result is in diseased vs. non-diseased patients
#>    ᶠ Proportion of diseased patients correctly identified by Test 2
#>    ᵍ Proportion of non-diseased patients correctly identified by
#>    Test 2
#> 
#> 
#>  Co-Testing Results                                                                                            
#>  ───────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Scenario                                Post-test Probability    Relative to Prevalence    Post-test Odds   
#>  ───────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Either Test Positive (Parallel Rule)                72.43 % ᵃ                14.48658 ᵇ        2.627511 ᵈ   
#>    Test 1 Positive Only                                 9.50 % ᵃ                 1.89927 ᵇ        0.104928 ᵈ   
#>    Test 2 Positive Only                                61.77 % ᵃ                12.35440 ᵇ        1.615882 ᵈ   
#>    Both Tests Positive                                 98.32 % ᵃ                19.66382 ᵇ       58.491811 ᵈ   
#>    Both Tests Negative                                  0.17 % ᵃ                 0.03349 ᵇ        0.001677 ᵈ   
#>  ───────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Note. Sensitivity, specificity and prevalence are treated as exact. These post-test probabilities
#>    therefore carry <i>no</i> confidence interval and do not reflect sampling uncertainty in the values
#>    entered — published test performance estimates and local prevalence both vary.
#>    ᵃ Probability of disease after obtaining this test result combination
#>    ᵇ How many times more (or less) likely disease is after testing compared to before testing
#>    ᵈ Post-test odds: probability of disease divided by probability of no disease. Odds of 1 mean a 50%
#>    probability; odds of 9 mean 90%.
#> 
#> 
#>  Tests are modeled with conditional dependence:
#> 
#>  Dependence for subjects with disease: 0.15
#> 
#>  Dependence for subjects without disease: 0.05
#> 
#>  Realized phi (disease): 0.15
#> 
#>  Realized phi (no disease): 0.05
#> 
#>  <span style='font-size: 90%;'>(Phi is the correlation between the two
#>  test results
#>  actually achieved by the fitted model, on a −1 to +1 scale, where 0 is
#>  conditional independence. It differs from the value you entered when
#>  that value
#>  was not attainable given the sensitivities and specificities
#>  supplied.)
#> 
#>  Joint probabilities after accounting for dependence:
#> 
#>  P(Test 1+, Test 2+ | Disease+): 0.6612
#> 
#>  P(Test 1+, Test 2- | Disease+): 0.0188
#> 
#>  P(Test 1-, Test 2+ | Disease+): 0.2888
#> 
#>  P(Test 1-, Test 2- | Disease+): 0.0312
#> 
#>  P(Test 1+, Test 2+ | Disease-): 0.0006
#> 
#>  P(Test 1+, Test 2- | Disease-): 0.0094
#> 
#>  P(Test 1-, Test 2+ | Disease-): 0.0094
#> 
#>  P(Test 1-, Test 2- | Disease-): 0.9806
#> 
#>  Reading the results (a rough guide):
#> 
#>  Disease prevalence (pre-test probability): 5.0%
#> 
#>  Either test positive (parallel rule): 72.4% probability (14.5x
#>  increase) - combined likelihood ratio 49.9; by the usual rule of
#>  thumb, a large shift towards disease
#> 
#>  Both tests positive: 98.3% probability (19.7x increase) - combined
#>  likelihood ratio 1111; by the usual rule of thumb, a large shift
#>  towards disease
#> 
#>  Both tests negative: 0.17% probability (0.0335x of prevalence, a
#>  decrease) - combined likelihood ratio 0.0319; by the usual rule of
#>  thumb, a large shift away from disease
#> 
#>  Single positive test:
#> 
#> 
#>  Test 1 positive only: 9.5% - combined likelihood ratio 1.99; by the
#>  usual rule of thumb, little shift either way
#>  Test 2 positive only: 61.8% - combined likelihood ratio 30.7; by the
#>  usual rule of thumb, a large shift towards disease
#> 
#>  <p style='font-size: 90%;'>These descriptions apply a conventional
#>  rule of thumb for likelihood ratios (Jaeschke et al. 1994) to help
#>  read the table. They are a guide, not a clinical judgement; the
#>  numbers are in the table above.
#> 
#>  <div style='background-color: rgba(33, 152, 255, 0.07); padding: 10px;
#>  border-radius: 5px; margin-top: 15px; color: inherit;'>
#> 
#> 
#>  Copy-ready summary:
#> 
#>  <p style='font-family: monospace; font-size: 12px;'>Co-testing with
#>  Test 1 (sensitivity 68%, specificity 99%) and Test 2 (sensitivity 95%,
#>  specificity 99%) at a pre-test probability of 5.0% gave calculated
#>  post-test probabilities of disease of 72.4% after a positive result on
#>  either test (the parallel rule; 14.5x increase), 98.3% when both tests
#>  were positive (19.7x increase) and 0.17% when both were negative
#>  (reduced to 0.0335x of prevalence). The calculation assumes both tests
#>  are performed in parallel and allows conditional dependence
#>  (correlation 0.15 among diseased and 0.05 among non-diseased
#>  subjects). Sensitivity, specificity and prevalence were treated as
#>  exact, so these probabilities carry no confidence interval.
```

![](34-cotest-analysis_files/figure-html/covid_dependent-1.png)

#### Key Differences

Dependence can change sensitivity, specificity and predictive values in
different directions. With positive dependence in both disease groups,
an AND rule has higher sensitivity and lower specificity than under
independence; an OR rule has lower sensitivity and higher specificity. A
pattern’s post-test probability also depends on the relative dependence
in the two groups. Dependence does not universally make a combined test
better or worse.

### Example 3: Cancer Screening Scenario

Breast cancer screening using mammography and ultrasound in a high-risk
population.

``` r

# Breast cancer screening in high-risk women
cancer_screening <- cotest(
  test1_sens = 0.88,    # Mammography sensitivity
  test1_spec = 0.92,    # Mammography specificity
  test2_sens = 0.95,    # Ultrasound sensitivity
  test2_spec = 0.85,    # Ultrasound specificity
  prevalence = 0.08,    # High-risk population (8% prevalence)
  indep = FALSE,        # Tests likely dependent
  cond_dep_pos = 0.25,  # High dependence in cancer patients
  cond_dep_neg = 0.15,  # Moderate dependence in non-cancer patients
  fagan = TRUE,
  fnote = TRUE
)

print(cancer_screening)
#> 
#>  CO-TESTING ANALYSIS
#> 
#>  Test Parameters                                                        
#>  ────────────────────────────────────────────────────────────────────── 
#>    Test      Sensitivity    Specificity    Positive LR    Negative LR   
#>  ────────────────────────────────────────────────────────────────────── 
#>    Test 1      88.00 % ᵃ      92.00 % ᵇ       11.000 ᵈ      0.13043 ᵉ   
#>    Test 2      95.00 % ᶠ      85.00 % ᵍ        6.333 ᵈ      0.05882 ᵉ   
#>  ────────────────────────────────────────────────────────────────────── 
#>    Note. Worth checking: if a test's sensitivity plus specificity
#>    is below 1, a positive result makes disease less likely, which
#>    usually means its sensitivity and specificity (or its positive
#>    and negative categories) have been entered the wrong way round.
#>    Prevalence should be the pre-test probability in the population
#>    you are testing, not the figure from the study that validated
#>    the test.
#>    Note. LR+ is how many times more likely a positive result is in
#>    someone with the disease than in someone without it; LR- is the
#>    same ratio for a negative result. A common rule of thumb
#>    (Jaeschke et al. 1994) reads values above 10 or below 0.1 as
#>    large shifts in the probability of disease, 5 to 10 or 0.1 to
#>    0.2 as moderate, 2 to 5 or 0.2 to 0.5 as small, and 0.5 to 2 as
#>    little change; it is a convention to help reading, not a
#>    threshold.
#>    Note. These likelihood ratios describe each test <i>on its
#>    own</i>. Because the two tests are modeled as conditionally
#>    dependent, the combined likelihood ratio is <b>not</b> their
#>    product — use the Post-test Odds column of the Co-Testing
#>    Results table instead.
#>    ᵃ Proportion of diseased patients correctly identified by Test 1
#>    ᵇ Proportion of non-diseased patients correctly identified by
#>    Test 1
#>    ᵈ Positive Likelihood Ratio: how much more likely a positive
#>    result is in diseased vs. non-diseased patients
#>    ᵉ Negative Likelihood Ratio: how much more likely a negative
#>    result is in diseased vs. non-diseased patients
#>    ᶠ Proportion of diseased patients correctly identified by Test 2
#>    ᵍ Proportion of non-diseased patients correctly identified by
#>    Test 2
#> 
#> 
#>  Co-Testing Results                                                                                            
#>  ───────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Scenario                                Post-test Probability    Relative to Prevalence    Post-test Odds   
#>  ───────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Either Test Positive (Parallel Rule)                29.44 % ᵃ                 3.68003 ᵇ        0.417238 ᵈ   
#>    Test 1 Positive Only                                 4.10 % ᵃ                 0.51260 ᵇ        0.042762 ᵈ   
#>    Test 2 Positive Only                                 6.35 % ᵃ                 0.79388 ᵇ        0.067818 ᵈ   
#>    Both Tests Positive                                 73.67 % ᵃ                 9.20888 ᵇ        2.798095 ᵈ   
#>    Both Tests Negative                                  0.26 % ᵃ                 0.03227 ᵇ        0.002588 ᵈ   
#>  ───────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Note. Sensitivity, specificity and prevalence are treated as exact. These post-test probabilities
#>    therefore carry <i>no</i> confidence interval and do not reflect sampling uncertainty in the values
#>    entered — published test performance estimates and local prevalence both vary.
#>    ᵃ Probability of disease after obtaining this test result combination
#>    ᵇ How many times more (or less) likely disease is after testing compared to before testing
#>    ᵈ Post-test odds: probability of disease divided by probability of no disease. Odds of 1 mean a 50%
#>    probability; odds of 9 mean 90%.
#> 
#> 
#>  Tests are modeled with conditional dependence:
#> 
#>  Dependence for subjects with disease: 0.25
#> 
#>  Dependence for subjects without disease: 0.15
#> 
#>  Realized phi (disease): 0.25
#> 
#>  Realized phi (no disease): 0.15
#> 
#>  <span style='font-size: 90%;'>(Phi is the correlation between the two
#>  test results
#>  actually achieved by the fitted model, on a −1 to +1 scale, where 0 is
#>  conditional independence. It differs from the value you entered when
#>  that value
#>  was not attainable given the sensitivities and specificities
#>  supplied.)
#> 
#>  Joint probabilities after accounting for dependence:
#> 
#>  P(Test 1+, Test 2+ | Disease+): 0.8537
#> 
#>  P(Test 1+, Test 2- | Disease+): 0.0263
#> 
#>  P(Test 1-, Test 2+ | Disease+): 0.0963
#> 
#>  P(Test 1-, Test 2- | Disease+): 0.0237
#> 
#>  P(Test 1+, Test 2+ | Disease-): 0.0265
#> 
#>  P(Test 1+, Test 2- | Disease-): 0.0535
#> 
#>  P(Test 1-, Test 2+ | Disease-): 0.1235
#> 
#>  P(Test 1-, Test 2- | Disease-): 0.7965
#> 
#>  Reading the results (a rough guide):
#> 
#>  Disease prevalence (pre-test probability): 8.0%
#> 
#>  Either test positive (parallel rule): 29.4% probability (3.68x
#>  increase) - combined likelihood ratio 4.8; by the usual rule of thumb,
#>  a small shift towards disease
#> 
#>  Both tests positive: 73.7% probability (9.21x increase) - combined
#>  likelihood ratio 32.2; by the usual rule of thumb, a large shift
#>  towards disease
#> 
#>  Both tests negative: 0.26% probability (0.0323x of prevalence, a
#>  decrease) - combined likelihood ratio 0.0298; by the usual rule of
#>  thumb, a large shift away from disease
#> 
#>  Single positive test:
#> 
#> 
#>  Test 1 positive only: 4.1% - combined likelihood ratio 0.492; by the
#>  usual rule of thumb, a small shift away from disease
#>  Test 2 positive only: 6.4% - combined likelihood ratio 0.78; by the
#>  usual rule of thumb, little shift either way
#> 
#>  <p style='font-size: 90%;'>These descriptions apply a conventional
#>  rule of thumb for likelihood ratios (Jaeschke et al. 1994) to help
#>  read the table. They are a guide, not a clinical judgement; the
#>  numbers are in the table above.
#> 
#>  <div style='background-color: rgba(33, 152, 255, 0.07); padding: 10px;
#>  border-radius: 5px; margin-top: 15px; color: inherit;'>
#> 
#> 
#>  Copy-ready summary:
#> 
#>  <p style='font-family: monospace; font-size: 12px;'>Co-testing with
#>  Test 1 (sensitivity 88%, specificity 92%) and Test 2 (sensitivity 95%,
#>  specificity 85%) at a pre-test probability of 8.0% gave calculated
#>  post-test probabilities of disease of 29.4% after a positive result on
#>  either test (the parallel rule; 3.68x increase), 73.7% when both tests
#>  were positive (9.21x increase) and 0.26% when both were negative
#>  (reduced to 0.0323x of prevalence). The calculation assumes both tests
#>  are performed in parallel and allows conditional dependence
#>  (correlation 0.25 among diseased and 0.15 among non-diseased
#>  subjects). Sensitivity, specificity and prevalence were treated as
#>  exact, so these probabilities carry no confidence interval.
```

![](34-cotest-analysis_files/figure-html/cancer_screening-1.png)

#### Reading the results

Compare **Either Test Positive** with **Both Tests Positive**. The first
rule retains every positive result from either modality. The second
requires concordant positive results. The output gives the disease
probability among people with the specified result under the assumptions
entered above.

### Example 4: Cardiac Biomarkers in Emergency Department

Evaluating chest pain patients using troponin and CK-MB.

``` r

# Cardiac biomarkers for myocardial infarction
cardiac_biomarkers <- cotest(
  test1_sens = 0.92,    # Troponin sensitivity
  test1_spec = 0.89,    # Troponin specificity
  test2_sens = 0.85,    # CK-MB sensitivity
  test2_spec = 0.94,    # CK-MB specificity
  prevalence = 0.25,    # ED chest pain patients (25% MI rate)
  indep = FALSE,        # Biomarkers likely correlated
  cond_dep_pos = 0.30,  # High correlation in MI patients
  cond_dep_neg = 0.20,  # Moderate correlation in non-MI patients
  fagan = TRUE,
  fnote = TRUE
)

print(cardiac_biomarkers)
#> 
#>  CO-TESTING ANALYSIS
#> 
#>  Test Parameters                                                        
#>  ────────────────────────────────────────────────────────────────────── 
#>    Test      Sensitivity    Specificity    Positive LR    Negative LR   
#>  ────────────────────────────────────────────────────────────────────── 
#>    Test 1      92.00 % ᵃ      89.00 % ᵇ        8.364 ᵈ      0.08989 ᵉ   
#>    Test 2      85.00 % ᶠ      94.00 % ᵍ       14.167 ᵈ      0.15957 ᵉ   
#>  ────────────────────────────────────────────────────────────────────── 
#>    Note. Worth checking: if a test's sensitivity plus specificity
#>    is below 1, a positive result makes disease less likely, which
#>    usually means its sensitivity and specificity (or its positive
#>    and negative categories) have been entered the wrong way round.
#>    Prevalence should be the pre-test probability in the population
#>    you are testing, not the figure from the study that validated
#>    the test.
#>    Note. LR+ is how many times more likely a positive result is in
#>    someone with the disease than in someone without it; LR- is the
#>    same ratio for a negative result. A common rule of thumb
#>    (Jaeschke et al. 1994) reads values above 10 or below 0.1 as
#>    large shifts in the probability of disease, 5 to 10 or 0.1 to
#>    0.2 as moderate, 2 to 5 or 0.2 to 0.5 as small, and 0.5 to 2 as
#>    little change; it is a convention to help reading, not a
#>    threshold.
#>    Note. These likelihood ratios describe each test <i>on its
#>    own</i>. Because the two tests are modeled as conditionally
#>    dependent, the combined likelihood ratio is <b>not</b> their
#>    product — use the Post-test Odds column of the Co-Testing
#>    Results table instead.
#>    ᵃ Proportion of diseased patients correctly identified by Test 1
#>    ᵇ Proportion of non-diseased patients correctly identified by
#>    Test 1
#>    ᵈ Positive Likelihood Ratio: how much more likely a positive
#>    result is in diseased vs. non-diseased patients
#>    ᵉ Negative Likelihood Ratio: how much more likely a negative
#>    result is in diseased vs. non-diseased patients
#>    ᶠ Proportion of diseased patients correctly identified by Test 2
#>    ᵍ Proportion of non-diseased patients correctly identified by
#>    Test 2
#> 
#> 
#>  Co-Testing Results                                                                                            
#>  ───────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Scenario                                Post-test Probability    Relative to Prevalence    Post-test Odds   
#>  ───────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Either Test Positive (Parallel Rule)                68.27 % ᵃ                 2.73094 ᵇ         2.15194 ᵈ   
#>    Test 1 Positive Only                                29.08 % ᵃ                 1.16340 ᵇ         0.41014 ᵈ   
#>    Test 2 Positive Only                                25.19 % ᵃ                 1.00777 ᵇ         0.33679 ᵈ   
#>    Both Tests Positive                                 92.65 % ᵃ                 3.70582 ᵇ        12.59719 ᵈ   
#>    Both Tests Negative                                  1.58 % ᵃ                 0.06328 ᵇ         0.01607 ᵈ   
#>  ───────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Note. Sensitivity, specificity and prevalence are treated as exact. These post-test probabilities
#>    therefore carry <i>no</i> confidence interval and do not reflect sampling uncertainty in the values
#>    entered — published test performance estimates and local prevalence both vary.
#>    ᵃ Probability of disease after obtaining this test result combination
#>    ᵇ How many times more (or less) likely disease is after testing compared to before testing
#>    ᵈ Post-test odds: probability of disease divided by probability of no disease. Odds of 1 mean a 50%
#>    probability; odds of 9 mean 90%.
#> 
#> 
#>  Tests are modeled with conditional dependence:
#> 
#>  Dependence for subjects with disease: 0.30
#> 
#>  Dependence for subjects without disease: 0.20
#> 
#>  Realized phi (disease): 0.30
#> 
#>  Realized phi (no disease): 0.20
#> 
#>  <span style='font-size: 90%;'>(Phi is the correlation between the two
#>  test results
#>  actually achieved by the fitted model, on a −1 to +1 scale, where 0 is
#>  conditional independence. It differs from the value you entered when
#>  that value
#>  was not attainable given the sensitivities and specificities
#>  supplied.)
#> 
#>  Joint probabilities after accounting for dependence:
#> 
#>  P(Test 1+, Test 2+ | Disease+): 0.8111
#> 
#>  P(Test 1+, Test 2- | Disease+): 0.1089
#> 
#>  P(Test 1-, Test 2+ | Disease+): 0.0389
#> 
#>  P(Test 1-, Test 2- | Disease+): 0.0411
#> 
#>  P(Test 1+, Test 2+ | Disease-): 0.0215
#> 
#>  P(Test 1+, Test 2- | Disease-): 0.0885
#> 
#>  P(Test 1-, Test 2+ | Disease-): 0.0385
#> 
#>  P(Test 1-, Test 2- | Disease-): 0.8515
#> 
#>  Reading the results (a rough guide):
#> 
#>  Disease prevalence (pre-test probability): 25.0%
#> 
#>  Either test positive (parallel rule): 68.3% probability (2.73x
#>  increase) - combined likelihood ratio 6.46; by the usual rule of
#>  thumb, a moderate shift towards disease
#> 
#>  Both tests positive: 92.6% probability (3.71x increase) - combined
#>  likelihood ratio 37.8; by the usual rule of thumb, a large shift
#>  towards disease
#> 
#>  Both tests negative: 1.6% probability (0.0633x of prevalence, a
#>  decrease) - combined likelihood ratio 0.0482; by the usual rule of
#>  thumb, a large shift away from disease
#> 
#>  Single positive test:
#> 
#> 
#>  Test 1 positive only: 29.1% - combined likelihood ratio 1.23; by the
#>  usual rule of thumb, little shift either way
#>  Test 2 positive only: 25.2% - combined likelihood ratio 1.01; by the
#>  usual rule of thumb, little shift either way
#> 
#>  <p style='font-size: 90%;'>These descriptions apply a conventional
#>  rule of thumb for likelihood ratios (Jaeschke et al. 1994) to help
#>  read the table. They are a guide, not a clinical judgement; the
#>  numbers are in the table above.
#> 
#>  <div style='background-color: rgba(33, 152, 255, 0.07); padding: 10px;
#>  border-radius: 5px; margin-top: 15px; color: inherit;'>
#> 
#> 
#>  Copy-ready summary:
#> 
#>  <p style='font-family: monospace; font-size: 12px;'>Co-testing with
#>  Test 1 (sensitivity 92%, specificity 89%) and Test 2 (sensitivity 85%,
#>  specificity 94%) at a pre-test probability of 25.0% gave calculated
#>  post-test probabilities of disease of 68.3% after a positive result on
#>  either test (the parallel rule; 2.73x increase), 92.6% when both tests
#>  were positive (3.71x increase) and 1.6% when both were negative
#>  (reduced to 0.0633x of prevalence). The calculation assumes both tests
#>  are performed in parallel and allows conditional dependence
#>  (correlation 0.30 among diseased and 0.20 among non-diseased
#>  subjects). Sensitivity, specificity and prevalence were treated as
#>  exact, so these probabilities carry no confidence interval.
```

![](34-cotest-analysis_files/figure-html/cardiac_biomarkers-1.png)

#### Reading the results

Compare the two discordant rows separately. The probabilities depend on
which marker is positive, the two conditional distributions, and the
same pre-test probability. These hypothetical inputs give an example of
probability updating.

## Practical Guidelines for Co-Testing Analysis

### When to Use Independent vs. Dependent Models

Use conditional independence when paired evidence in the target setting
supports it, or label it as a baseline scenario and vary plausible
dependence values. Different assays or specimens and sparse evidence
leave dependence uncertain. Estimate dependence separately among
reference-positive and reference-negative observations using paired
data.

### Estimating dependence parameters

The two inputs are Pearson correlations (phi coefficients) between the
0/1 test results within each reference-status group. For a group with
marginal positive probabilities $`p_1`$ and $`p_2`$, the modeled joint
positive probability is $`p_1 p_2 + \rho \sqrt{p_1 (1-p_1)p_2(1-p_2)}`$.
This probability must lie between $`\max(0,p_1+p_2-1)`$ and
$`\min(p_1,p_2)`$. The attainable range of $`\rho`$ is therefore
specific to the two sensitivities, or to the two false-positive rates,
in that group. An input outside that range is clipped to the nearest
joint-probability bound. The analysis identifies the affected group and
reports the realized correlation in **Test Dependence**.

Report the span of plausible correlations in each group. The following
values illustrate sensitivity analysis. Consider negative correlations
too when paired observations or the study design support them.

``` r

# Sensitivity analysis with different dependence levels
scenarios <- list(
  "Low Dependence" = 0.05,
  "Moderate Dependence" = 0.15,
  "High Dependence" = 0.30
)

sensitivity_results <- lapply(names(scenarios), function(scenario_name) {
  dep_value <- scenarios[[scenario_name]]
  
  result <- cotest(
    test1_sens = 0.85,
    test1_spec = 0.90,
    test2_sens = 0.80,
    test2_spec = 0.95,
    prevalence = 0.10,
    indep = FALSE,
    cond_dep_pos = dep_value,
    cond_dep_neg = dep_value
  )
  
  cat("\n", scenario_name, "(ρ =", dep_value, "):\n")
  print(result)
  
  return(result)
})
#> 
#>  Low Dependence (ρ = 0.05 ):
#> 
#>  CO-TESTING ANALYSIS
#> 
#>  Test Parameters                                                        
#>  ────────────────────────────────────────────────────────────────────── 
#>    Test      Sensitivity    Specificity    Positive LR    Negative LR   
#>  ────────────────────────────────────────────────────────────────────── 
#>    Test 1        85.00 %        90.00 %          8.500         0.1667   
#>    Test 2        80.00 %        95.00 %         16.000         0.2105   
#>  ────────────────────────────────────────────────────────────────────── 
#>    Note. Worth checking: if a test's sensitivity plus specificity
#>    is below 1, a positive result makes disease less likely, which
#>    usually means its sensitivity and specificity (or its positive
#>    and negative categories) have been entered the wrong way round.
#>    Prevalence should be the pre-test probability in the population
#>    you are testing, not the figure from the study that validated
#>    the test.
#>    Note. LR+ is how many times more likely a positive result is in
#>    someone with the disease than in someone without it; LR- is the
#>    same ratio for a negative result. A common rule of thumb
#>    (Jaeschke et al. 1994) reads values above 10 or below 0.1 as
#>    large shifts in the probability of disease, 5 to 10 or 0.1 to
#>    0.2 as moderate, 2 to 5 or 0.2 to 0.5 as small, and 0.5 to 2 as
#>    little change; it is a convention to help reading, not a
#>    threshold.
#>    Note. These likelihood ratios describe each test <i>on its
#>    own</i>. Because the two tests are modeled as conditionally
#>    dependent, the combined likelihood ratio is <b>not</b> their
#>    product — use the Post-test Odds column of the Co-Testing
#>    Results table instead.
#> 
#> 
#>  Co-Testing Results                                                                                            
#>  ───────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Scenario                                Post-test Probability    Relative to Prevalence    Post-test Odds   
#>  ───────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Either Test Positive (Parallel Rule)                  43.01 %                   4.30148          0.754841   
#>    Test 1 Positive Only                                  16.48 %                   1.64764          0.197266   
#>    Test 2 Positive Only                                  23.11 %                   2.31061          0.300493   
#>    Both Tests Positive                                   90.23 %                   9.02277          9.232971   
#>    Both Tests Negative                                    0.48 %                   0.04785          0.004808   
#>  ───────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Note. Sensitivity, specificity and prevalence are treated as exact. These post-test probabilities
#>    therefore carry <i>no</i> confidence interval and do not reflect sampling uncertainty in the values
#>    entered — published test performance estimates and local prevalence both vary.
#> 
#> 
#>  Tests are modeled with conditional dependence:
#> 
#>  Dependence for subjects with disease: 0.05
#> 
#>  Dependence for subjects without disease: 0.05
#> 
#>  Realized phi (disease): 0.05
#> 
#>  Realized phi (no disease): 0.05
#> 
#>  <span style='font-size: 90%;'>(Phi is the correlation between the two
#>  test results
#>  actually achieved by the fitted model, on a −1 to +1 scale, where 0 is
#>  conditional independence. It differs from the value you entered when
#>  that value
#>  was not attainable given the sensitivities and specificities
#>  supplied.)
#> 
#>  Joint probabilities after accounting for dependence:
#> 
#>  P(Test 1+, Test 2+ | Disease+): 0.6871
#> 
#>  P(Test 1+, Test 2- | Disease+): 0.1629
#> 
#>  P(Test 1-, Test 2+ | Disease+): 0.1129
#> 
#>  P(Test 1-, Test 2- | Disease+): 0.0371
#> 
#>  P(Test 1+, Test 2+ | Disease-): 0.0083
#> 
#>  P(Test 1+, Test 2- | Disease-): 0.0917
#> 
#>  P(Test 1-, Test 2+ | Disease-): 0.0417
#> 
#>  P(Test 1-, Test 2- | Disease-): 0.8583
#> 
#>  Reading the results (a rough guide):
#> 
#>  Disease prevalence (pre-test probability): 10.0%
#> 
#>  Either test positive (parallel rule): 43.0% probability (4.3x
#>  increase) - combined likelihood ratio 6.79; by the usual rule of
#>  thumb, a moderate shift towards disease
#> 
#>  Both tests positive: 90.2% probability (9.02x increase) - combined
#>  likelihood ratio 83.1; by the usual rule of thumb, a large shift
#>  towards disease
#> 
#>  Both tests negative: 0.48% probability (0.0479x of prevalence, a
#>  decrease) - combined likelihood ratio 0.0433; by the usual rule of
#>  thumb, a large shift away from disease
#> 
#>  Single positive test:
#> 
#> 
#>  Test 1 positive only: 16.5% - combined likelihood ratio 1.78; by the
#>  usual rule of thumb, little shift either way
#>  Test 2 positive only: 23.1% - combined likelihood ratio 2.7; by the
#>  usual rule of thumb, a small shift towards disease
#> 
#>  <p style='font-size: 90%;'>These descriptions apply a conventional
#>  rule of thumb for likelihood ratios (Jaeschke et al. 1994) to help
#>  read the table. They are a guide, not a clinical judgement; the
#>  numbers are in the table above.
#> 
#>  <div style='background-color: rgba(33, 152, 255, 0.07); padding: 10px;
#>  border-radius: 5px; margin-top: 15px; color: inherit;'>
#> 
#> 
#>  Copy-ready summary:
#> 
#>  <p style='font-family: monospace; font-size: 12px;'>Co-testing with
#>  Test 1 (sensitivity 85%, specificity 90%) and Test 2 (sensitivity 80%,
#>  specificity 95%) at a pre-test probability of 10.0% gave calculated
#>  post-test probabilities of disease of 43.0% after a positive result on
#>  either test (the parallel rule; 4.3x increase), 90.2% when both tests
#>  were positive (9.02x increase) and 0.48% when both were negative
#>  (reduced to 0.0479x of prevalence). The calculation assumes both tests
#>  are performed in parallel and allows conditional dependence
#>  (correlation 0.05 among diseased and 0.05 among non-diseased
#>  subjects). These dependence values are the analysis defaults, not
#>  estimates from data. Sensitivity, specificity and prevalence were
#>  treated as exact, so these probabilities carry no confidence interval.
#> 
#> 
#> 
#>  Moderate Dependence (ρ = 0.15 ):
#> 
#>  CO-TESTING ANALYSIS
#> 
#>  Test Parameters                                                        
#>  ────────────────────────────────────────────────────────────────────── 
#>    Test      Sensitivity    Specificity    Positive LR    Negative LR   
#>  ────────────────────────────────────────────────────────────────────── 
#>    Test 1        85.00 %        90.00 %          8.500         0.1667   
#>    Test 2        80.00 %        95.00 %         16.000         0.2105   
#>  ────────────────────────────────────────────────────────────────────── 
#>    Note. Worth checking: if a test's sensitivity plus specificity
#>    is below 1, a positive result makes disease less likely, which
#>    usually means its sensitivity and specificity (or its positive
#>    and negative categories) have been entered the wrong way round.
#>    Prevalence should be the pre-test probability in the population
#>    you are testing, not the figure from the study that validated
#>    the test.
#>    Note. LR+ is how many times more likely a positive result is in
#>    someone with the disease than in someone without it; LR- is the
#>    same ratio for a negative result. A common rule of thumb
#>    (Jaeschke et al. 1994) reads values above 10 or below 0.1 as
#>    large shifts in the probability of disease, 5 to 10 or 0.1 to
#>    0.2 as moderate, 2 to 5 or 0.2 to 0.5 as small, and 0.5 to 2 as
#>    little change; it is a convention to help reading, not a
#>    threshold.
#>    Note. These likelihood ratios describe each test <i>on its
#>    own</i>. Because the two tests are modeled as conditionally
#>    dependent, the combined likelihood ratio is <b>not</b> their
#>    product — use the Post-test Odds column of the Co-Testing
#>    Results table instead.
#> 
#> 
#>  Co-Testing Results                                                                                            
#>  ───────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Scenario                                Post-test Probability    Relative to Prevalence    Post-test Odds   
#>  ───────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Either Test Positive (Parallel Rule)                  43.81 %                   4.38079          0.779609   
#>    Test 1 Positive Only                                  16.23 %                   1.62323          0.193778   
#>    Test 2 Positive Only                                  23.74 %                   2.37356          0.311227   
#>    Both Tests Positive                                   84.03 %                   8.40339          5.263273   
#>    Both Tests Negative                                    0.66 %                   0.06564          0.006607   
#>  ───────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Note. Sensitivity, specificity and prevalence are treated as exact. These post-test probabilities
#>    therefore carry <i>no</i> confidence interval and do not reflect sampling uncertainty in the values
#>    entered — published test performance estimates and local prevalence both vary.
#> 
#> 
#>  Tests are modeled with conditional dependence:
#> 
#>  Dependence for subjects with disease: 0.15
#> 
#>  Dependence for subjects without disease: 0.15
#> 
#>  Realized phi (disease): 0.15
#> 
#>  Realized phi (no disease): 0.15
#> 
#>  <span style='font-size: 90%;'>(Phi is the correlation between the two
#>  test results
#>  actually achieved by the fitted model, on a −1 to +1 scale, where 0 is
#>  conditional independence. It differs from the value you entered when
#>  that value
#>  was not attainable given the sensitivities and specificities
#>  supplied.)
#> 
#>  Joint probabilities after accounting for dependence:
#> 
#>  P(Test 1+, Test 2+ | Disease+): 0.7014
#> 
#>  P(Test 1+, Test 2- | Disease+): 0.1486
#> 
#>  P(Test 1-, Test 2+ | Disease+): 0.0986
#> 
#>  P(Test 1-, Test 2- | Disease+): 0.0514
#> 
#>  P(Test 1+, Test 2+ | Disease-): 0.0148
#> 
#>  P(Test 1+, Test 2- | Disease-): 0.0852
#> 
#>  P(Test 1-, Test 2+ | Disease-): 0.0352
#> 
#>  P(Test 1-, Test 2- | Disease-): 0.8648
#> 
#>  Reading the results (a rough guide):
#> 
#>  Disease prevalence (pre-test probability): 10.0%
#> 
#>  Either test positive (parallel rule): 43.8% probability (4.38x
#>  increase) - combined likelihood ratio 7.02; by the usual rule of
#>  thumb, a moderate shift towards disease
#> 
#>  Both tests positive: 84.0% probability (8.4x increase) - combined
#>  likelihood ratio 47.4; by the usual rule of thumb, a large shift
#>  towards disease
#> 
#>  Both tests negative: 0.66% probability (0.0656x of prevalence, a
#>  decrease) - combined likelihood ratio 0.0595; by the usual rule of
#>  thumb, a large shift away from disease
#> 
#>  Single positive test:
#> 
#> 
#>  Test 1 positive only: 16.2% - combined likelihood ratio 1.74; by the
#>  usual rule of thumb, little shift either way
#>  Test 2 positive only: 23.7% - combined likelihood ratio 2.8; by the
#>  usual rule of thumb, a small shift towards disease
#> 
#>  <p style='font-size: 90%;'>These descriptions apply a conventional
#>  rule of thumb for likelihood ratios (Jaeschke et al. 1994) to help
#>  read the table. They are a guide, not a clinical judgement; the
#>  numbers are in the table above.
#> 
#>  <div style='background-color: rgba(33, 152, 255, 0.07); padding: 10px;
#>  border-radius: 5px; margin-top: 15px; color: inherit;'>
#> 
#> 
#>  Copy-ready summary:
#> 
#>  <p style='font-family: monospace; font-size: 12px;'>Co-testing with
#>  Test 1 (sensitivity 85%, specificity 90%) and Test 2 (sensitivity 80%,
#>  specificity 95%) at a pre-test probability of 10.0% gave calculated
#>  post-test probabilities of disease of 43.8% after a positive result on
#>  either test (the parallel rule; 4.38x increase), 84.0% when both tests
#>  were positive (8.4x increase) and 0.66% when both were negative
#>  (reduced to 0.0656x of prevalence). The calculation assumes both tests
#>  are performed in parallel and allows conditional dependence
#>  (correlation 0.15 among diseased and 0.15 among non-diseased
#>  subjects). Sensitivity, specificity and prevalence were treated as
#>  exact, so these probabilities carry no confidence interval.
#> 
#> 
#> 
#>  High Dependence (ρ = 0.3 ):
#> 
#>  CO-TESTING ANALYSIS
#> 
#>  Test Parameters                                                        
#>  ────────────────────────────────────────────────────────────────────── 
#>    Test      Sensitivity    Specificity    Positive LR    Negative LR   
#>  ────────────────────────────────────────────────────────────────────── 
#>    Test 1        85.00 %        90.00 %          8.500         0.1667   
#>    Test 2        80.00 %        95.00 %         16.000         0.2105   
#>  ────────────────────────────────────────────────────────────────────── 
#>    Note. Worth checking: if a test's sensitivity plus specificity
#>    is below 1, a positive result makes disease less likely, which
#>    usually means its sensitivity and specificity (or its positive
#>    and negative categories) have been entered the wrong way round.
#>    Prevalence should be the pre-test probability in the population
#>    you are testing, not the figure from the study that validated
#>    the test.
#>    Note. LR+ is how many times more likely a positive result is in
#>    someone with the disease than in someone without it; LR- is the
#>    same ratio for a negative result. A common rule of thumb
#>    (Jaeschke et al. 1994) reads values above 10 or below 0.1 as
#>    large shifts in the probability of disease, 5 to 10 or 0.1 to
#>    0.2 as moderate, 2 to 5 or 0.2 to 0.5 as small, and 0.5 to 2 as
#>    little change; it is a convention to help reading, not a
#>    threshold.
#>    Note. These likelihood ratios describe each test <i>on its
#>    own</i>. Because the two tests are modeled as conditionally
#>    dependent, the combined likelihood ratio is <b>not</b> their
#>    product — use the Post-test Odds column of the Co-Testing
#>    Results table instead.
#> 
#> 
#>  Co-Testing Results                                                                                            
#>  ───────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Scenario                                Post-test Probability    Relative to Prevalence    Post-test Odds   
#>  ───────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Either Test Positive (Parallel Rule)                  45.10 %                   4.51033          0.821604   
#>    Test 1 Positive Only                                  15.78 %                   1.57831          0.187411   
#>    Test 2 Positive Only                                  25.24 %                   2.52446          0.337695   
#>    Both Tests Positive                                   76.54 %                   7.65418          3.262903   
#>    Both Tests Negative                                    0.92 %                   0.09170          0.009255   
#>  ───────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Note. Sensitivity, specificity and prevalence are treated as exact. These post-test probabilities
#>    therefore carry <i>no</i> confidence interval and do not reflect sampling uncertainty in the values
#>    entered — published test performance estimates and local prevalence both vary.
#> 
#> 
#>  Tests are modeled with conditional dependence:
#> 
#>  Dependence for subjects with disease: 0.30
#> 
#>  Dependence for subjects without disease: 0.30
#> 
#>  Realized phi (disease): 0.30
#> 
#>  Realized phi (no disease): 0.30
#> 
#>  <span style='font-size: 90%;'>(Phi is the correlation between the two
#>  test results
#>  actually achieved by the fitted model, on a −1 to +1 scale, where 0 is
#>  conditional independence. It differs from the value you entered when
#>  that value
#>  was not attainable given the sensitivities and specificities
#>  supplied.)
#> 
#>  Joint probabilities after accounting for dependence:
#> 
#>  P(Test 1+, Test 2+ | Disease+): 0.7228
#> 
#>  P(Test 1+, Test 2- | Disease+): 0.1272
#> 
#>  P(Test 1-, Test 2+ | Disease+): 0.0772
#> 
#>  P(Test 1-, Test 2- | Disease+): 0.0728
#> 
#>  P(Test 1+, Test 2+ | Disease-): 0.0246
#> 
#>  P(Test 1+, Test 2- | Disease-): 0.0754
#> 
#>  P(Test 1-, Test 2+ | Disease-): 0.0254
#> 
#>  P(Test 1-, Test 2- | Disease-): 0.8746
#> 
#>  Reading the results (a rough guide):
#> 
#>  Disease prevalence (pre-test probability): 10.0%
#> 
#>  Either test positive (parallel rule): 45.1% probability (4.51x
#>  increase) - combined likelihood ratio 7.39; by the usual rule of
#>  thumb, a moderate shift towards disease
#> 
#>  Both tests positive: 76.5% probability (7.65x increase) - combined
#>  likelihood ratio 29.4; by the usual rule of thumb, a large shift
#>  towards disease
#> 
#>  Both tests negative: 0.92% probability (0.0917x of prevalence, a
#>  decrease) - combined likelihood ratio 0.0833; by the usual rule of
#>  thumb, a large shift away from disease
#> 
#>  Single positive test:
#> 
#> 
#>  Test 1 positive only: 15.8% - combined likelihood ratio 1.69; by the
#>  usual rule of thumb, little shift either way
#>  Test 2 positive only: 25.2% - combined likelihood ratio 3.04; by the
#>  usual rule of thumb, a small shift towards disease
#> 
#>  <p style='font-size: 90%;'>These descriptions apply a conventional
#>  rule of thumb for likelihood ratios (Jaeschke et al. 1994) to help
#>  read the table. They are a guide, not a clinical judgement; the
#>  numbers are in the table above.
#> 
#>  <div style='background-color: rgba(33, 152, 255, 0.07); padding: 10px;
#>  border-radius: 5px; margin-top: 15px; color: inherit;'>
#> 
#> 
#>  Copy-ready summary:
#> 
#>  <p style='font-family: monospace; font-size: 12px;'>Co-testing with
#>  Test 1 (sensitivity 85%, specificity 90%) and Test 2 (sensitivity 80%,
#>  specificity 95%) at a pre-test probability of 10.0% gave calculated
#>  post-test probabilities of disease of 45.1% after a positive result on
#>  either test (the parallel rule; 4.51x increase), 76.5% when both tests
#>  were positive (7.65x increase) and 0.92% when both were negative
#>  (reduced to 0.0917x of prevalence). The calculation assumes both tests
#>  are performed in parallel and allows conditional dependence
#>  (correlation 0.30 among diseased and 0.30 among non-diseased
#>  subjects). Sensitivity, specificity and prevalence were treated as
#>  exact, so these probabilities carry no confidence interval.
```

### Impact of Ignoring Dependence

Ignoring conditional dependence when it exists can lead to:

- **Misstating** the net gain of combining two tests (overstating
  specificity of an AND rule or sensitivity of an OR rule when
  dependence is positive in both groups)
- **Distorting** post-test probabilities for concordant and discordant
  result patterns
- **Overstating** how much independent information the second test adds
  ([`cotest()`](https://www.serdarbalci.com/meddecide/reference/cotest.md)
  is a deterministic Bayes calculator and does not compute sampling
  confidence intervals; paired empirical data are required for
  uncertainty intervals — see
  [`decisioncombine()`](https://www.serdarbalci.com/meddecide/reference/decisioncombine.md))

## Advanced Applications

### Sequential vs. Simultaneous Testing

[`cotest()`](https://www.serdarbalci.com/meddecide/reference/cotest.md)
models simultaneous co-testing (all four result patterns plus Either
Positive and Both Positive). When Test 2 is performed **only after** a
specific Test 1 outcome (e.g., confirmatory testing of screen-positives,
where Test 2 volume and stage-by-stage workload matter), use [Sequential
Testing
Analysis](https://www.serdarbalci.com/meddecide/articles/36-sequential-testing-comprehensive.md)
([`sequentialtests()`](https://www.serdarbalci.com/meddecide/reference/sequentialtests.md)):

``` r

seq_res <- sequentialtests(
  test1_name = "Screening Test",
  test1_sens = 0.95,
  test1_spec = 0.80,
  test2_name = "Confirmatory Test",
  test2_sens = 0.85,
  test2_spec = 0.98,
  prevalence = 0.05,
  strategy = "serial_positive"
)
seq_res$summary_table$asDF
#>                       strategy_name prevalence     first_test       second_test
#> "1" Serial Testing (Test positives)       0.05 Screening Test Confirmatory Test
#>     combined_sens combined_spec combined_ppv combined_npv nnt
#> "1"        0.8075         0.996    0.9139785    0.9899302  25
```

### What the calculator estimates

[`cotest()`](https://www.serdarbalci.com/meddecide/reference/cotest.md)
applies Bayes’ theorem to the entered point values and leaves their
sampling uncertainty unmodeled. A row may show post-test probability
zero or one when the entered model makes the result impossible in one
disease-status group. If the result is impossible in both groups, the
conditional probability is undefined and its cell is blank. When
second-test workload and unit costs are the question, use the Cost
Analysis in [Sequential Testing
Analysis](https://www.serdarbalci.com/meddecide/articles/36-sequential-testing-comprehensive.md).

## Summary and Best Practices

### Key Takeaways

1.  **A combination changes diagnostic trade-offs**; improvement depends
    on the rule, dependence, population and consequences of errors.
2.  **Test dependence matters** - ignoring it can lead to overoptimistic
    results
3.  **Clinical context is crucial** - consider prevalence, thresholds,
    and consequences
4.  **Sensitivity analysis** helps understand uncertainty in dependence
    parameters

### Best Practices

#### Before Analysis

- Understand the biological basis for potential test dependence
- Gather accurate sensitivity and specificity data
- Estimate realistic prevalence for your population
- Define clinical decision thresholds

#### During Analysis

- Start with independence assumption as baseline
- Test dependence scenarios based on biological plausibility
- Use sensitivity analysis for uncertain parameters
- Consider both positive and negative test combinations

#### After Analysis

- Interpret results in clinical context
- Consider cost-effectiveness implications
- Validate the chosen rule prospectively or in independent paired data
- Update analysis as new data becomes available

### Limitations

- Assumes binary test results (positive/negative)
- Requires known test characteristics
- Dependence parameters may be difficult to estimate
- Does not account for test timing or sequence effects

------------------------------------------------------------------------

*This vignette demonstrates
[`cotest()`](https://www.serdarbalci.com/meddecide/reference/cotest.md)
in the `meddecide` package. For empirical paired two- or three-test
data, see [Comparing and Combining Diagnostic
Tests](https://www.serdarbalci.com/meddecide/articles/14-decision-compare-combine.md).*
