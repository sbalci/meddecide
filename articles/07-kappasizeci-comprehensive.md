# Sample Size Calculations for Interobserver Agreement Studies

## Introduction

The
[`kappaSizeCI()`](https://www.serdarbalci.com/meddecide/reference/kappaSizeCI.md)
function plans the number of subjects for expected goodness-of-fit
confidence limits around an anticipated kappa. It performs no hypothesis
test and provides no power guarantee. It uses a common-correlation,
common-margin model; its kappa coincides with Cohen’s kappa for two
raters with equal margins. It does not plan weighted kappa or ICC
studies.

### What is Cohen’s Kappa?

Cohen’s kappa (κ) is a statistical measure of interobserver agreement
for categorical items. It measures the agreement between raters while
accounting for the possibility of chance agreement:

``` math
\kappa = \frac{p_o - p_e}{1 - p_e}
```

Where: - $`p_o`$ = observed proportional agreement - $`p_e`$ = expected
agreement by chance

These descriptive labels do not define clinical acceptance thresholds.
Select a clinically justified precision requirement and consider
category-specific disagreements. Expected limits are planning
quantities: a realized interval is random and is not guaranteed to fall
inside the requested limits. A Wald or bootstrap interval from another
analysis can have different precision from the goodness-of-fit interval
planned here.

**Descriptive kappa labels (Landis & Koch, 1977):** - κ \< 0.00: Poor
agreement (worse than chance) - 0.00 to \< 0.20: Slight agreement - 0.20
to \< 0.40: Fair agreement - 0.40 to \< 0.60: Moderate agreement - 0.60
to \< 0.80: Substantial agreement - 0.80 to 1.00: Almost perfect
agreement

### Why Sample Size Calculation for Kappa?

Interobserver agreement studies require adequate sample sizes to:

1.  **Ensure Precision**: Achieve narrow confidence intervals around
    kappa estimates
2.  **Choose the planning aim**: Use
    [`kappaSizePower()`](https://www.serdarbalci.com/meddecide/reference/kappaSizePower.md)
    instead when sizing a hypothesis test
3.  **Resource Planning**: Optimize study costs and logistics
4.  **Regulatory Requirements**: Meet standards for validation studies
5.  **Publication Standards**: Satisfy journal requirements for
    reliability studies

### Key Features of `kappaSizeCI`

- **Multiple Categories**: Supports 2-5 outcome categories
- **Flexible Rater Numbers**: Accommodates 2-6 raters
- **Confidence Interval Approach**: Focuses on expected goodness-of-fit
  interval precision rather than hypothesis testing
- **Restricted-ML Variance Adjustment**: Accounts for re-estimating
  category proportions with 3+ raters or 3-5 categories
- **Exact Minimum Sample Size**: Computes the exact integer N under the
  stated model, with arithmetic shown in the explanation panel
- **Validated Range**: The reported N is never below 11, the smallest
  design the kappaSize engines evaluate. When the closed form gives
  fewer, the explanation shows that value, says it lies below the
  validated range, and advises at least 25 subjects

### Installation and Setup

``` r

# Load required libraries

library(dplyr)
```

    ## 
    ## Attaching package: 'dplyr'

    ## The following objects are masked from 'package:stats':
    ## 
    ##     filter, lag

    ## The following objects are masked from 'package:base':
    ## 
    ##     intersect, setdiff, setequal, union

``` r

library(knitr)

# Set options for better output
options(digits = 3)
knitr::opts_chunk$set(
  fig.width = 12,
  fig.height = 8,
    dpi = 300,
  echo = TRUE,
  eval = FALSE,
  out.width = "100%"
)

# Check if required packages are available
if (!requireNamespace("kappaSize", quietly = TRUE)) {
  message("Note: kappaSize package required for sample size calculations")
  message("Install with: install.packages('kappaSize')")
}
```

## Understanding the Parameters

### Core Parameters

#### Kappa Parameters

- **kappa0**: the kappa you *anticipate observing* — the preliminary
  value the interval will be centered on. It is **not** a null
  hypothesis value. (The `kappaSizePower` analysis also takes an
  argument called `kappa0`, but there it *is* the null being tested. The
  two analyses answer different questions, so the same number means
  different things in each.)
- **kappaL**: Lower bound of desired confidence interval
- **kappaU**: Upper bound of desired confidence interval

The interval \[kappaL, kappaU\] defines the expected precision
requirement. The calculation sizes on whichever limit requires more
subjects under the goodness-of-fit model, not on the full width. This is
often, but not always, the limit nearer `kappa0`: the model is
asymmetric. For example, with `kappa0 = 0.75`, `kappaL = 0.60` and
`kappaU = 0.85`, the lower limit drives the required N even though the
upper limit is closer. With two raters, `props = "0.20, 0.80"`,
`alpha = 0.05`, `kappa0 = 0.60` and `kappaL = 0.55`, the required sample
size is 1,624 for every `kappaU` from 0.65 all the way to 0.99 —
widening the upper limit buys nothing. In one-sided mode `kappaU` is not
used at all.

Try two raters, proportions `0.50, 0.50`, anticipated kappa 0.60 and
targets 0.10 and 0.61. The upper limit governs this design. An observed
kappa just below 0.60 could still yield a lower limit well above 0.10.
The planner does not calculate the probability of attaining either
target.

Because the requirement grows roughly as one over the square of the
governing distance, tightening the binding limit is expensive: distances
of 0.20, 0.05 and 0.01 need about 118, 1,624 and 38,193 subjects
respectively. An interval narrow enough to be unsizeable is refused with
an explanation rather than left to compute indefinitely.

#### Study Design Parameters

- **outcome**: Number of outcome categories (2, 3, 4, or 5)
- **raters**: Number of raters/observers (2, 3, 4, 5, or 6)
- **props**: Proportions for each outcome category (must sum to 1.0).
  Commas, semicolons, pipes or spaces all work as separators. Use a
  decimal *point* — `0,20 0,80` is reported as a decimal separator
  problem rather than silently misread.
- **alpha**: Significance level (typically 0.05; permitted range 0.001
  to 0.20)

### Parameter Relationships

``` r

# Create parameter relationship examples
param_examples <- data.frame(
  Study_Type = c(
    "High Precision",
    "Standard Precision", 
    "Lower Precision",
    "Many Categories",
    "Few Categories",
    "Many Raters",
    "Few Raters"
  ),
  
  Precision_Width = c(0.10, 0.20, 0.40, 0.20, 0.20, 0.20, 0.20),
  Expected_Sample_Size = c("Large", "Medium", "Small", "Large", "Small", "Small", "Large"),
  
  Typical_Application = c(
    "Regulatory validation studies",
    "Standard research studies",
    "Preliminary feasibility studies", 
    "Complex diagnostic classifications",
    "Binary diagnostic decisions",
    "Multi-reader validation studies",
    "Pilot agreement studies"
  )
)

kable(param_examples, caption = "Parameter Relationships and Expected Sample Size Effects")
```

## Basic Usage Examples

### Compare the saved interval designs in jamovi

Open **Kappa Study Planning** in the jamovi Data Library. The two saved
**Confidence Interval Approach for the Number of Subjects Required**
analyses use two raters, proportions `0.20, 0.80`, anticipated kappa
`0.60`, a lower limit of `0.40`, and alpha `0.05`.

| Confidence interval type | Planning target | Required subjects |
|----|----|---:|
| Two-sided | Stay within `0.40` to `0.80` at anticipated kappa `0.60` | 118 |
| One-sided | Reach a lower limit of `0.40` at anticipated kappa `0.60` | 83 |

Select each saved analysis to inspect **Confidence Interval Type**. The
one-sided design asks only about the lower limit, so jamovi disables
**Upper confidence limit**. The two-sided design allocates the error
across both tails. In this example the lower limit drives the sample
size. A realized study interval can differ from these planning targets
because the ratings are random.

### Binary Outcomes (2 Categories)

The simplest case involves binary classifications (e.g., Disease/No
Disease):

``` r

# Example: Mammography screening agreement
# Two radiologists reviewing mammograms for suspicious findings

# Study parameters
binary_study <- list(
  description = "Mammography screening agreement study",
  outcome = "2",           # Binary: Suspicious / Not suspicious
  kappa0 = 0.75,          # Expected high agreement
  kappaL = 0.65,          # Lower confidence bound
  kappaU = 0.85,          # Upper confidence bound  
  props = "0.15, 0.85",   # 15% suspicious findings
  raters = "2",           # Two radiologists
  alpha = 0.05            # 5% significance level
)

# Display study design
cat("Study Design:\n")
cat("Purpose:", binary_study$description, "\n")
cat("Expected κ:", binary_study$kappa0, "\n") 
cat("Precision: ±", (as.numeric(binary_study$kappaU) - as.numeric(binary_study$kappaL))/2, "\n")
cat("Prevalence: 15% suspicious findings\n")
cat("Raters: 2 radiologists\n\n")

# Worked call using meddecide::kappaSizeCI():
result <- meddecide::kappaSizeCI(
  outcome = binary_study$outcome,
  kappa0 = binary_study$kappa0,
  kappaL = binary_study$kappaL,
  kappaU = binary_study$kappaU,
  props = binary_study$props,
  raters = binary_study$raters,
  alpha = binary_study$alpha
)
result$resultTable
```

#### Understanding Binary Study Results

Key considerations for binary outcomes: - **Prevalence Effects**: Rare
conditions (low prevalence) typically require larger sample sizes -
**Agreement Expectations**: The required N depends asymmetrically on the
governing limit (`kappaL` or `kappaU`) - **Clinical Context**:
Acceptable precision and reliability must be justified from the clinical
consequences of misclassification rather than a universal kappa cutoff

### Three-Category Outcomes

Many clinical assessments use three-level classifications:

``` r

# Example: Cancer grading study
# Pathologists grading tumor differentiation

three_cat_study <- list(
  description = "Pathological tumor grading agreement",
  outcome = "3",                    # Three grades
  kappa0 = 0.70,                   # substantial expected agreement
  kappaL = 0.60,                   # Lower bound
  kappaU = 0.80,                   # Upper bound
  props = "0.20, 0.50, 0.30",      # Well, Moderate, Poor differentiation
  raters = "3",                    # Three pathologists
  alpha = 0.05
)

cat("Three-Category Study Design:\n")
cat("Purpose:", three_cat_study$description, "\n")
cat("Categories: Well differentiated (20%), Moderate (50%), Poor (30%)\n")
cat("Expected κ:", three_cat_study$kappa0, "\n")
cat("Precision width:", as.numeric(three_cat_study$kappaU) - as.numeric(three_cat_study$kappaL), "\n")
cat("Raters: 3 pathologists\n\n")

# Parse proportions to show distribution
props_values <- as.numeric(strsplit(three_cat_study$props, ",")[[1]])
prop_labels <- c("Well differentiated", "Moderately differentiated", "Poorly differentiated")

prop_table <- data.frame(
  Category = prop_labels,
  Proportion = props_values,
  Percentage = paste0(props_values * 100, "%")
)

kable(prop_table, caption = "Expected Category Distributions")
```

### Four-Category Outcomes

Four-category systems are common in radiology and quality assessments:

``` r

# Example: BI-RADS assessment
# Radiologists using BI-RADS classification

four_cat_study <- list(
  description = "BI-RADS classification agreement study",
  outcome = "4",
  kappa0 = 0.75,
  kappaL = 0.65,
  kappaU = 0.85,
  props = "0.40, 0.30, 0.20, 0.10",  # BI-RADS 1, 2, 3, 4/5
  raters = "3",
  alpha = 0.05
)

cat("Four-Category Study Design:\n")
cat("Purpose:", four_cat_study$description, "\n")
cat("BI-RADS Categories:\n")

props_values <- as.numeric(strsplit(four_cat_study$props, ",")[[1]])
birads_labels <- c("BI-RADS 1 (Normal)", "BI-RADS 2 (Benign)", "BI-RADS 3 (Probably benign)", "BI-RADS 4/5 (Suspicious)")

birads_table <- data.frame(
  Category = birads_labels,
  Proportion = props_values,
  Percentage = paste0(props_values * 100, "%"),
  Clinical_Action = c("Routine screening", "Routine screening", "Short-term follow-up", "Biopsy recommended")
)

kable(birads_table, caption = "BI-RADS Category Distribution and Clinical Actions")
```

### Five-Category Outcomes

Five-category systems are often used in psychological assessments and
Likert scales:

``` r

# Example: Pain assessment study
# Nurses rating pain using behavioral indicators

five_cat_study <- list(
  description = "Pediatric pain assessment agreement",
  outcome = "5",
  kappa0 = 0.60,                   # Moderate agreement expected for subjective assessment
  kappaL = 0.45,
  kappaU = 0.75,
  props = "0.20, 0.25, 0.25, 0.20, 0.10",  # No pain to severe pain
  raters = "3",
  alpha = 0.05
)

cat("Five-Category Study Design:\n")
cat("Purpose:", five_cat_study$description, "\n")

props_values <- as.numeric(strsplit(five_cat_study$props, ",")[[1]])
pain_labels <- c("No pain (0)", "Mild pain (1-3)", "Moderate pain (4-6)", "Severe pain (7-8)", "Extreme pain (9-10)")

pain_table <- data.frame(
  Pain_Level = pain_labels,
  Proportion = props_values,
  Percentage = paste0(props_values * 100, "%"),
  Intervention = c("None", "Non-pharmacological", "Mild analgesics", "Strong analgesics", "Immediate intervention")
)

kable(pain_table, caption = "Pain Assessment Categories and Interventions")
```

## Real-World Applications

### Medical and Clinical Studies

#### Diagnostic Agreement Studies

``` r

# Collection of diagnostic agreement scenarios
diagnostic_scenarios <- list(
  
  # Radiology
  chest_xray = list(
    study = "Pneumonia Detection in Emergency Department",
    setting = "Emergency department physicians reading chest X-rays",
    outcome = "2",
    kappa0 = 0.65,
    precision = 0.20,
    props = "0.25, 0.75",  # 25% pneumonia prevalence
    raters = "3",
    rationale = "Emergency setting requires good agreement for rapid diagnosis"
  ),
  
  # Dermatology  
  skin_lesion = list(
    study = "Melanoma Risk Assessment",
    setting = "Dermatologists evaluating suspicious skin lesions",
    outcome = "2", 
    kappa0 = 0.70,
    precision = 0.20,
    props = "0.08, 0.92",  # Low melanoma prevalence
    raters = "4",
    rationale = "Critical diagnosis requires high agreement and multiple readers"
  ),
  
  # Cardiology
  ecg_abnormal = list(
    study = "ECG Abnormality Detection",
    setting = "Cardiologists interpreting ECGs for abnormalities",
    outcome = "2",
    kappa0 = 0.80,
    precision = 0.15,
    props = "0.35, 0.65",  # 35% abnormal ECGs
    raters = "2", 
    rationale = "High precision needed for cardiac diagnosis"
  )
)

# Create summary table
diagnostic_summary <- data.frame(
  Study = sapply(diagnostic_scenarios, function(x) x$study),
  Setting = sapply(diagnostic_scenarios, function(x) x$setting),
  Categories = sapply(diagnostic_scenarios, function(x) x$outcome),
  Expected_Kappa = sapply(diagnostic_scenarios, function(x) x$kappa0),
  Precision_Width = sapply(diagnostic_scenarios, function(x) x$precision),
  Raters = sapply(diagnostic_scenarios, function(x) x$raters),
  Rationale = sapply(diagnostic_scenarios, function(x) x$rationale)
)

kable(diagnostic_summary, caption = "Diagnostic Agreement Study Examples")
```

#### Multi-Category Medical Assessments

``` r

# Medical severity and staging studies
severity_scenarios <- list(
  
  cancer_stage = list(
    study = "Cancer TNM Staging",
    categories = c("T1", "T2", "T3", "T4"),
    outcome = "4",
    kappa0 = 0.75,
    props = "0.30, 0.35, 0.25, 0.10",
    raters = "3",
    clinical_impact = "Treatment planning directly depends on staging accuracy"
  ),
  
  asthma_severity = list(
    study = "Asthma Severity Classification", 
    categories = c("Mild intermittent", "Mild persistent", "Moderate persistent", "Severe persistent"),
    outcome = "4",
    kappa0 = 0.65,
    props = "0.25, 0.30, 0.30, 0.15",
    raters = "2",
    clinical_impact = "Medication choice and monitoring frequency based on severity"
  ),
  
  fracture_grade = list(
    study = "Fracture Classification",
    categories = c("Grade I", "Grade II", "Grade III"),
    outcome = "3", 
    kappa0 = 0.80,
    props = "0.40, 0.35, 0.25",
    raters = "4",
    clinical_impact = "Surgical decision making based on fracture severity"
  )
)

cat("Medical Severity Assessment Studies:\n\n")

for (scenario_name in names(severity_scenarios)) {
  scenario <- severity_scenarios[[scenario_name]]
  cat("Study:", scenario$study, "\n")
  cat("Categories:", paste(scenario$categories, collapse = ", "), "\n")
  cat("Expected κ:", scenario$kappa0, "\n")
  cat("Clinical Impact:", scenario$clinical_impact, "\n")
  cat("Recommended Raters:", scenario$raters, "\n\n")
}
```

### Psychological and Behavioral Research

#### Mental Health Assessments

``` r

# Psychological assessment scenarios
psych_scenarios <- list(
  
  depression_severity = list(
    study = "Depression Severity Rating",
    instrument = "Clinical interview with standardized criteria",
    outcome = "5",
    categories = c("None", "Mild", "Moderate", "Severe", "Extreme"),
    kappa0 = 0.60,  # Lower due to subjective nature
    props = "0.15, 0.20, 0.30, 0.25, 0.10",
    raters = "2",
    challenges = "Subjective symptoms, cultural factors, patient disclosure variability"
  ),
  
  autism_severity = list(
    study = "Autism Spectrum Disorder Severity",
    instrument = "ADOS (Autism Diagnostic Observation Schedule)",
    outcome = "4",
    categories = c("No evidence", "Mild", "Moderate", "Severe"),
    kappa0 = 0.75,  # Higher with standardized tool
    props = "0.20, 0.25, 0.30, 0.25",
    raters = "3",
    challenges = "Developmental variability, behavioral observation context"
  ),
  
  anxiety_rating = list(
    study = "Anxiety Disorder Classification", 
    instrument = "Structured clinical interview",
    outcome = "3",
    categories = c("No anxiety disorder", "Anxiety disorder present", "Severe anxiety disorder"),
    kappa0 = 0.65,
    props = "0.40, 0.40, 0.20",
    raters = "2",
    challenges = "Symptom overlap between disorders, comorbidity effects"
  )
)

# Create detailed table
psych_table <- data.frame(
  Study = sapply(psych_scenarios, function(x) x$study),
  Instrument = sapply(psych_scenarios, function(x) x$instrument),
  Categories = sapply(psych_scenarios, function(x) x$outcome),
  Expected_Kappa = sapply(psych_scenarios, function(x) x$kappa0),
  Raters = sapply(psych_scenarios, function(x) x$raters),
  Main_Challenges = sapply(psych_scenarios, function(x) x$challenges)
)

kable(psych_table, caption = "Psychological Assessment Agreement Studies")
```

#### Behavioral Observation Studies

``` r

# Behavioral observation scenarios
behavioral_scenarios <- data.frame(
  Study_Type = c(
    "Classroom Behavior Observation",
    "Clinical Behavior Assessment", 
    "Developmental Milestone Evaluation",
    "Social Interaction Coding",
    "Communication Skill Rating"
  ),
  
  Setting = c(
    "Elementary school classroom",
    "Clinical psychology office",
    "Pediatric developmental clinic", 
    "Playground observation",
    "Speech therapy session"
  ),
  
  Categories = c(3, 4, 5, 3, 4),
  
  Category_Examples = c(
    "On-task, Off-task, Disruptive",
    "Cooperative, Neutral, Resistant, Aggressive",
    "Not achieved, Emerging, Achieved, Advanced, Mastered",
    "Positive, Neutral, Negative",
    "Poor, Fair, Good, Excellent"
  ),
  
  Expected_Kappa = c(0.65, 0.70, 0.60, 0.55, 0.75),
  
  Typical_Raters = c(2, 3, 2, 4, 2),
  
  Key_Considerations = c(
    "Observer fatigue, context variability",
    "Behavioral definitions, training level",
    "Age-related variability, assessment timing",
    "Social dynamics, observation period",
    "Skill complexity, assessment criteria"
  )
)

kable(behavioral_scenarios, caption = "Behavioral Observation Agreement Studies")
```

### Quality Control and Performance Assessment

#### Manufacturing and Production

``` r

# Quality control scenarios
qc_scenarios <- list(
  
  product_inspection = list(
    study = "Manufacturing Quality Control",
    context = "Final product inspection in electronics manufacturing",
    outcome = "3",
    categories = c("Pass", "Minor defect", "Major defect"),
    kappa0 = 0.85,  # High agreement expected for objective criteria
    props = "0.80, 0.15, 0.05",
    raters = "4",
    precision_requirement = "High precision needed for quality certification"
  ),
  
  food_safety = list(
    study = "Restaurant Food Safety Inspection",
    context = "Health department restaurant inspections",
    outcome = "4", 
    categories = c("Excellent", "Good", "Fair", "Poor"),
    kappa0 = 0.75,
    props = "0.20, 0.40, 0.30, 0.10",
    raters = "2",
    precision_requirement = "Good agreement needed for regulatory compliance"
  ),
  
  service_quality = list(
    study = "Customer Service Quality Assessment",
    context = "Call center service quality evaluation",
    outcome = "5",
    categories = c("Poor", "Below average", "Average", "Good", "Excellent"),
    kappa0 = 0.70,
    props = "0.05, 0.15, 0.40, 0.30, 0.10",
    raters = "3",
    precision_requirement = "Moderate precision for performance management"
  )
)

cat("Quality Control Agreement Studies:\n\n")

for (scenario_name in names(qc_scenarios)) {
  scenario <- qc_scenarios[[scenario_name]]
  cat("Study:", scenario$study, "\n")
  cat("Context:", scenario$context, "\n")
  cat("Categories:", paste(scenario$categories, collapse = " | "), "\n")
  cat("Expected Agreement:", scenario$kappa0, "\n")
  cat("Precision Requirement:", scenario$precision_requirement, "\n")
  cat("Inspectors/Raters:", scenario$raters, "\n\n")
}
```

## Advanced Applications

### Precision Medicine and Biomarker Studies

#### Genomic Classification Studies

``` r

# Precision medicine scenarios requiring agreement studies
precision_scenarios <- list(
  
  variant_classification = list(
    study = "Genetic Variant Pathogenicity Classification",
    context = "Clinical geneticists classifying variants using ACMG guidelines",
    outcome = "5",
    categories = c("Benign", "Likely benign", "VUS", "Likely pathogenic", "Pathogenic"),
    kappa0 = 0.70,
    props = "0.25, 0.30, 0.25, 0.15, 0.05",
    raters = "3",
    clinical_significance = "Variant classification directly impacts treatment decisions"
  ),
  
  immunohistochemistry = list(
    study = "IHC Biomarker Scoring",
    context = "Pathologists scoring HER2 expression in breast cancer",
    outcome = "4",
    categories = c("0", "1+", "2+", "3+"),
    kappa0 = 0.80,
    props = "0.30, 0.25, 0.25, 0.20",
    raters = "2", 
    clinical_significance = "HER2 status determines targeted therapy eligibility"
  ),
  
  radiogenomics = list(
    study = "Imaging Biomarker Assessment",
    context = "Radiologists assessing radiomic features predictive of genomic subtypes",
    outcome = "3",
    categories = c("Low probability", "Intermediate probability", "High probability"),
    kappa0 = 0.65,
    props = "0.40, 0.35, 0.25", 
    raters = "4",
    clinical_significance = "Imaging biomarkers guide biopsy decisions and treatment planning"
  )
)

# Create precision medicine summary
precision_table <- data.frame(
  Study = sapply(precision_scenarios, function(x) x$study),
  Context = sapply(precision_scenarios, function(x) x$context),
  Categories = sapply(precision_scenarios, function(x) x$outcome),
  Expected_Kappa = sapply(precision_scenarios, function(x) x$kappa0),
  Raters = sapply(precision_scenarios, function(x) x$raters),
  Clinical_Impact = sapply(precision_scenarios, function(x) x$clinical_significance)
)

kable(precision_table, caption = "Precision Medicine Agreement Studies")
```

### Content Analysis and Communication Research

#### Qualitative Research Applications

``` r

# Content analysis scenarios
content_scenarios <- list(
  
  interview_coding = list(
    study = "Qualitative Interview Theme Identification",
    context = "Researchers coding patient interview themes about treatment experiences",
    outcome = "4",
    themes = c("Positive experience", "Mixed experience", "Negative experience", "Unclear/Ambiguous"),
    kappa0 = 0.60,  # Lower due to interpretive nature
    props = "0.30, 0.35, 0.25, 0.10",
    raters = "2",
    challenges = "Subjective interpretation, context dependency, cultural factors"
  ),
  
  media_sentiment = list(
    study = "News Media Sentiment Analysis",
    context = "Researchers coding sentiment in health news coverage",
    outcome = "3",
    categories = c("Negative", "Neutral", "Positive"),
    kappa0 = 0.75,  # Higher with clear guidelines
    props = "0.25, 0.50, 0.25",
    raters = "3",
    challenges = "Implicit bias, cultural interpretation, context effects"
  ),
  
  social_media = list(
    study = "Social Media Health Information Classification",
    context = "Analysts classifying health information accuracy in social posts",
    outcome = "4",
    categories = c("Accurate", "Partially accurate", "Misleading", "False"),
    kappa0 = 0.65,
    props = "0.40, 0.30, 0.20, 0.10",
    raters = "4",
    challenges = "Evolving information, source credibility assessment, expertise required"
  )
)

cat("Content Analysis Agreement Studies:\n\n")

for (scenario_name in names(content_scenarios)) {
  scenario <- content_scenarios[[scenario_name]]
  cat("Study:", scenario$study, "\n")
  cat("Context:", scenario$context, "\n")
  
  if ("themes" %in% names(scenario)) {
    cat("Themes:", paste(scenario$themes, collapse = " | "), "\n")
  } else {
    cat("Categories:", paste(scenario$categories, collapse = " | "), "\n")
  }
  
  cat("Expected κ:", scenario$kappa0, "\n")
  cat("Coders:", scenario$raters, "\n")
  cat("Challenges:", scenario$challenges, "\n\n")
}
```

## Sample Size Planning Guidelines

### Study Design Considerations

#### Determining Precision Requirements

``` r

# Precision requirement guidelines
precision_guide <- data.frame(
  Study_Purpose = c(
    "Regulatory validation",
    "Clinical decision support validation", 
    "Research instrument development",
    "Preliminary feasibility study",
    "Quality improvement initiative",
    "Educational assessment tool",
    "Exploratory research"
  ),
  
  Recommended_Precision = c(
    "±0.05 to ±0.10",
    "±0.10 to ±0.15", 
    "±0.10 to ±0.20",
    "±0.15 to ±0.25",
    "±0.10 to ±0.20",
    "±0.15 to ±0.25",
    "±0.20 to ±0.30"
  ),
  
  Illustrative_Planning_Target = c(
    "High precision (protocol-specific)",
    "High precision (protocol-specific)",
    "Moderate precision (protocol-specific)",
    "Moderate precision (protocol-specific)",
    "Moderate precision (protocol-specific)",
    "Moderate precision (protocol-specific)",
    "Exploratory pilot precision"
  ),
  
  Typical_Sample_Size = c(
    "Large (200-500+)",
    "Medium-Large (100-300)",
    "Medium (50-200)",
    "Small-Medium (30-100)",
    "Medium (50-150)",
    "Medium (50-150)",
    "Small (20-80)"
  ),
  
  Key_Considerations = c(
    "Regulatory standards, patient safety",
    "Clinical impact, diagnostic accuracy",
    "Psychometric properties, validity evidence",
    "Resource constraints, proof of concept",
    "Operational feasibility, cost-effectiveness",
    "Educational outcomes, assessment reliability",
    "Hypothesis generation, method development"
  )
)

kable(precision_guide, caption = "Precision Requirements by Study Purpose")
```

#### Rater Selection and Training

``` r

# Rater selection guidelines
rater_guide <- data.frame(
  Number_of_Raters = c("2", "3", "4", "5"),
  
  Advantages = c(
    "Simple design, lower cost, faster completion",
    "Tie-breaking capability, moderate cost increase",
    "Good reliability, majority decision possible", 
    "High reliability, robust against outliers"
  ),
  
  Disadvantages = c(
    "No tie-breaking, vulnerable to outliers",
    "Moderate cost increase, scheduling complexity",
    "Higher cost, scheduling challenges",
    "High cost, logistical complexity"
  ),
  
  Best_For = c(
    "Well-defined criteria, experienced raters",
    "Standard research studies, moderate complexity",
    "Complex assessments, validation studies",
    "High-stakes decisions, regulatory studies"
  ),
  
  Sample_Size_Effect = c(
    "Baseline (largest sample needed)",
    "10-20% reduction from 2-rater design",
    "20-30% reduction from 2-rater design",
    "25-35% reduction from 2-rater design"
  )
)

kable(rater_guide, caption = "Rater Number Selection Guidelines")
```

### Statistical Considerations

#### Effect of Prevalence on Sample Size

``` r

# Create examples showing prevalence effects
prevalence_examples <- data.frame(
  Condition = c(
    "Common condition",
    "Moderate prevalence",
    "Rare condition",
    "Very rare condition"
  ),
  
  Prevalence = c("50%", "25%", "10%", "2%"),
  
  Proportions = c(
    "0.50, 0.50",
    "0.25, 0.75", 
    "0.10, 0.90",
    "0.02, 0.98"
  ),
  
  Sample_Size_Effect = c(
    "Baseline (optimal)",
    "10-20% increase",
    "50-100% increase", 
    "200-400% increase"
  ),
  
  Examples = c(
    "Gender classification, coin flip outcomes",
    "Hypertension screening, common infections",
    "Cancer screening, rare genetic variants",
    "Adverse drug reactions, rare diseases"
  ),
  
  Recommendations = c(
    "Standard sample size calculations apply",
    "Plan for moderate sample size increase",
    "Consider enriched sampling strategies",
    "Multi-site collaboration often necessary"
  )
)

kable(prevalence_examples, caption = "Prevalence Effects on Sample Size Requirements")
```

#### Category Distribution Optimization

``` r

# Guidelines for optimal category distributions
distribution_guide <- data.frame(
  Scenario = c(
    "Balanced design",
    "Clinical reality",
    "Enriched sampling",
    "Natural prevalence"
  ),
  
  Strategy = c(
    "Equal proportions across categories",
    "Proportions match real-world prevalence",
    "Oversample rare categories for power",
    "Use observed prevalence from pilot data"
  ),
  
  Advantages = c(
    "Optimal statistical power, simple analysis",
    "Generalizable results, realistic estimates",
    "Adequate power for rare categories",
    "Most accurate prevalence estimates"
  ),
  
  Disadvantages = c(
    "May not reflect real prevalence",
    "May lack power for rare categories", 
    "Complex sampling, generalizability concerns",
    "May require very large samples"
  ),
  
  Best_For = c(
    "Method development, proof of concept",
    "Validation studies, clinical implementation",
    "Rare disease studies, safety assessments",
    "Epidemiological studies, surveillance"
  )
)

kable(distribution_guide, caption = "Category Distribution Strategy Guidelines")
```

## Best Practices and Recommendations

### Study Planning Checklist

#### Pre-Study Planning

``` r

# Comprehensive planning checklist
planning_checklist <- data.frame(
  Phase = c(
    rep("Design Phase", 5),
    rep("Preparation Phase", 4), 
    rep("Execution Phase", 4),
    rep("Analysis Phase", 3)
  ),
  
  Checklist_Item = c(
    "Define study objectives and research questions",
    "Specify outcome categories and operational definitions",
    "Determine precision requirements and target kappa",
    "Estimate category prevalence from literature/pilot data",
    "Calculate required sample size with appropriate precision",
    
    "Develop rater training materials and protocols",
    "Create standardized assessment procedures",
    "Establish inter-rater reliability training program", 
    "Pilot test procedures with small sample",
    
    "Recruit and train raters to criterion standard",
    "Implement quality control procedures during data collection",
    "Monitor inter-rater agreement throughout study",
    "Document any protocol deviations or issues",
    
    "Calculate achieved kappa with confidence intervals",
    "Compare achieved vs. planned precision",
    "Report methodology and results transparently"
  ),
  
  Critical_Success_Factor = c(
    "Clear, specific, measurable objectives",
    "Unambiguous category definitions with examples",
    "Realistic precision requirements for study purpose",
    "Accurate prevalence estimates or conservative assumptions",
    "Adequate sample size with 10-20% overage",
    
    "Comprehensive training until criterion reliability achieved",
    "Standardized procedures reducing rater variability",
    "Regular reliability assessments and retraining",
    "Small-scale validation before full implementation",
    
    "Consistent application of trained procedures",
    "Real-time monitoring and feedback systems",
    "Documentation of agreement levels throughout",
    "Transparent reporting of all methodological details",
    
    "Appropriate statistical methods and reporting",
    "Honest assessment of achieved vs. planned outcomes",
    "Complete methodology section enabling replication"
  )
)

kable(planning_checklist, caption = "Comprehensive Study Planning Checklist")
```

#### Common Pitfalls and Solutions

``` r

# Common pitfalls and their solutions
pitfalls_guide <- data.frame(
  Common_Pitfall = c(
    "Inadequate rater training",
    "Unclear category definitions",
    "Insufficient sample size",
    "Ignoring prevalence effects", 
    "Over-optimistic kappa expectations",
    "No pilot testing",
    "Inadequate quality control",
    "Poor documentation"
  ),
  
  Consequences = c(
    "Low agreement, unreliable results",
    "Inconsistent interpretation, poor agreement",
    "Wide confidence intervals, imprecise estimates",
    "Unexpected large sample size requirements",
    "Disappointed by achieved agreement levels",
    "Protocol problems discovered too late",
    "Agreement drift over time, inconsistent results",
    "Irreproducible methods, unclear procedures"
  ),
  
  Prevention_Strategy = c(
    "Comprehensive training to criterion standard",
    "Develop detailed decision rules with examples",
    "Conservative sample size calculations with overage",
    "Use realistic prevalence estimates in planning",
    "Base expectations on literature and pilot data",
    "Always conduct small-scale pilot testing",
    "Continuous monitoring with regular feedback",
    "Detailed protocol documentation and reporting"
  ),
  
  Detection_Method = c(
    "Monitor training agreement, regular assessments",
    "Track disagreements and confusion patterns",
    "Monitor confidence interval width during study",
    "Compare pilot vs. planned prevalence estimates",
    "Compare achieved vs. expected agreement levels",
    "Small pilot reveals procedural issues",
    "Track agreement trends over time",
    "External review and replication attempts"
  )
)

kable(pitfalls_guide, caption = "Common Pitfalls and Prevention Strategies")
```

### Interpretation Guidelines

#### Kappa Interpretation in Context

``` r

# Context-specific interpretation guidelines
interpretation_guide <- data.frame(
  Clinical_Context = c(
    "Life-threatening diagnosis",
    "Treatment selection",
    "Screening decisions", 
    "Quality improvement",
    "Research classification",
    "Educational assessment"
  ),
  
  Illustrative_Precision_Focus = c(
    "Tight lower bound defined in validation protocol",
    "Protocol-specific lower bound tied to treatment harm",
    "Balance diagnostic yield against workload",
    "Track rater drift and category-specific disagreement",
    "Align precision with study feasibility",
    "Focus on rubric clarity and rater calibration"
  ),
  
  Interpretation_Considerations = c(
    "Patient safety paramount, minimal disagreement tolerated",
    "Treatment effectiveness depends on accurate classification",
    "Balance sensitivity/specificity with resource utilization",
    "Improvement trends more important than absolute values",
    "Scientific rigor balanced with practical constraints",
    "Educational outcomes require reliable measurement"
  ),
  
  Action_If_Below_Threshold = c(
    "Additional training, refined criteria, expert consensus",
    "Protocol revision, additional validation studies",
    "Enhanced training, clearer guidelines, pilot testing",
    "Process improvement, additional training, system changes",
    "Method refinement, additional categories, expert review",
    "Rubric revision, faculty development, norm setting"
  )
)

kable(interpretation_guide, caption = "Context-Specific Kappa Interpretation Guidelines")
```

#### Reporting Standards

``` r

# Comprehensive reporting standards
reporting_elements <- data.frame(
  Report_Section = c(
    rep("Methods", 8),
    rep("Results", 5),
    rep("Discussion", 3)
  ),
  
  Required_Element = c(
    "Study design and objectives",
    "Rater selection and qualifications", 
    "Training procedures and criterion standards",
    "Assessment materials and procedures",
    "Category definitions and decision rules",
    "Sample size calculation and rationale",
    "Data collection procedures and timeline",
    "Statistical analysis plan",
    
    "Sample characteristics and representativeness",
    "Achieved sample size vs. planned",
    "Kappa coefficients with confidence intervals", 
    "Agreement by category and rater pairs",
    "Sensitivity analyses and robustness checks",
    
    "Comparison with literature values",
    "Clinical or practical significance",
    "Limitations and future directions"
  ),
  
  Reporting_Detail = c(
    "Clear research questions and hypotheses",
    "Professional background, experience level, training status",
    "Duration, methods, assessments, criterion achievement",
    "Materials used, standardization procedures, blinding",
    "Operational definitions, examples, decision algorithms",
    "Precision requirements, prevalence assumptions, power",
    "Recruitment, randomization, quality control measures",
    "Software, statistical methods, confidence interval approach",
    
    "Demographics, inclusion/exclusion, representativeness",
    "Actual vs. planned N, reasons for any differences",
    "Point estimates, confidence intervals, interpretation guidelines",
    "Category-specific agreement, patterns of disagreement", 
    "Robustness to assumptions, alternative analyses",
    
    "Literature context, benchmark comparisons",
    "Clinical impact, decision-making implications",
    "Study limitations, generalizability, future research needs"
  )
)

kable(reporting_elements, caption = "Comprehensive Reporting Standards for Agreement Studies")
```

## Troubleshooting and Problem-Solving

### Input Validation Issues

#### Common Parameter Errors

``` r

# Common parameter validation errors and solutions
validation_errors <- data.frame(
  Error_Type = c(
    "Kappa out of range",
    "Invalid confidence bounds",
    "Proportion count mismatch",
    "Proportions don't sum to 1",
    "Invalid rater count",
    "Invalid outcome categories",
    "Alpha out of range"
  ),
  
  Example_Error = c(
    "kappa0 = 1.2 or kappa0 = -0.5",
    "kappaL = 0.80, kappaU = 0.70",
    "outcome='3' but props='0.5, 0.5'",
    "props = '0.30, 0.80' (sums to 1.10)",
    "raters = '7' or raters = '1'",
    "outcome = '6' or outcome = '1'",
    "alpha = 0.50 or alpha = -0.05"
  ),
  
  Solution = c(
    "Use values between 0.01 and 0.99",
    "Ensure kappaL < kappa0 < kappaU, all in (0, 1)",
    "Provide exactly n proportions for n categories (or 1 proportion for binary)",
    "Ensure proportions sum to 1.0",
    "Use 2, 3, 4, 5, or 6 raters only",
    "Use 2, 3, 4, or 5 outcome categories only",
    "Use values between 0.001 and 0.20"
  ),
  
  Prevention = c(
    "Check literature for realistic kappa ranges",
    "Plan CI width carefully, validate bounds",
    "Count categories carefully, double-check input",
    "Verify proportions sum to 1, use decimals",
    "Review study design for practical rater numbers",
    "Confirm category system matches study needs",
    "Use standard significance levels (0.05, 0.01)"
  )
)

kable(validation_errors, caption = "Common Parameter Validation Errors and Solutions")
```

#### Proportion Specification Challenges

``` r

# Proportion specification guidance
proportion_guidance <- data.frame(
  Challenge = c(
    "Unknown true proportions",
    "Literature values unavailable",
    "Multiple possible distributions",
    "Rare category concerns",
    "Unbalanced categories"
  ),
  
  Approach = c(
    "Use pilot data or expert estimates",
    "Use balanced distribution as conservative estimate",
    "Perform sensitivity analysis with multiple scenarios",
    "Consider enriched sampling strategy",
    "Plan for increased sample size"
  ),
  
  Example_Solution = c(
    "props = '0.25, 0.75' based on 20-patient pilot",
    "props = '0.33, 0.33, 0.34' for 3-category equal distribution",
    "Calculate sample size for best/worst/most likely scenarios",
    "props = '0.15, 0.85' with targeted recruitment of rare cases",
    "props = '0.10, 0.90' with 2-3x larger sample size"
  ),
  
  Validation_Strategy = c(
    "Compare pilot to early study data, adjust if needed",
    "Monitor actual proportions, recalculate if significantly different",
    "Report sensitivity analysis results, justify chosen scenario",
    "Document enrichment strategy, discuss generalizability",
    "Plan interim analysis to confirm adequate rare category sample"
  )
)

kable(proportion_guidance, caption = "Proportion Specification Guidance and Solutions")
```

### Performance Optimization

#### Large Study Considerations

``` r

# Optimization strategies for large studies
optimization_strategies <- data.frame(
  Study_Size = c(
    "Small (N<100)",
    "Medium (N=100-500)", 
    "Large (N=500-1000)",
    "Very Large (N>1000)"
  ),
  
  Primary_Challenges = c(
    "Limited precision, recruitment",
    "Rater scheduling, quality control",
    "Data management, rater consistency", 
    "Multi-site coordination, standardization"
  ),
  
  Optimization_Strategies = c(
    "Careful planning, over-recruitment, focused training",
    "Batch processing, regular reliability checks",
    "Database systems, ongoing training, drift monitoring",
    "Central training, standardized protocols, real-time monitoring"
  ),
  
  Quality_Control = c(
    "100% double rating, immediate feedback",
    "Random subset double rating (20-30%)",
    "Systematic quality checks, quarterly retraining",
    "Automated quality metrics, central review system"
  ),
  
  Technology_Solutions = c(
    "Simple data entry, manual tracking",
    "Database with validation rules",
    "Automated workflows, dashboard monitoring",
    "Enterprise systems, real-time analytics"
  )
)

kable(optimization_strategies, caption = "Study Size Optimization Strategies")
```

## Summary and Recommendations

### Key Takeaways

The
[`kappaSizeCI()`](https://www.serdarbalci.com/meddecide/reference/kappaSizeCI.md)
function provides essential sample size planning capabilities for
interobserver agreement studies. Key benefits include:

#### Statistical Accuracy

- **Precision-Based Approach**: Focus on confidence interval width
  rather than hypothesis testing
- **Multiple Categories**: Support for 2-5 outcome categories covering
  real-world applications
- **Flexible Design**: Accommodates 2-6 raters under the stated rating
  model
- **Validated Methods**: Uses established kappaSize package algorithms

#### Practical Applications

- **Medical Research**: Diagnostic accuracy, severity assessment,
  imaging interpretation
- **Psychological Studies**: Behavioral assessment, clinical rating
  scales, symptom evaluation
- **Quality Control**: Manufacturing inspection, service evaluation,
  performance assessment
- **Content Analysis**: Qualitative coding, media analysis, educational
  assessment

#### Implementation Benefits

- **Study Planning**: Approximate sample size under the stated model and
  precision target
- **Resource Planning**: Compare anticipated precision under feasible
  subject and rater counts
- **Design Documentation**: Record assumptions; a sample-size
  calculation alone does not establish regulatory compliance
- **Publication Quality**: Satisfy journal requirements for
  methodological rigor

### Recommendations for Practice

#### Study Design Phase

1.  **Clear Objectives**: Define precise research questions and
    agreement requirements
2.  **Realistic Expectations**: Base kappa targets on literature and
    pilot data
3.  **Conservative Planning**: Add 10-20% to calculated sample sizes for
    contingencies
4.  **Pilot Testing**: Always conduct small-scale pilot to validate
    procedures

#### Implementation Phase

1.  **Comprehensive Training**: Train raters to criterion standard
    before data collection
2.  **Quality Monitoring**: Continuously monitor agreement throughout
    study
3.  **Documentation**: Maintain detailed records of procedures and
    decisions
4.  **Flexibility**: Be prepared to adjust based on interim analyses

#### Analysis and Reporting

1.  **Transparent Methods**: Report all methodological details for
    reproducibility
2.  **Clinical Context**: Interpret results within relevant clinical or
    practical context
3.  **Limitations**: Acknowledge study limitations and generalizability
    constraints
4.  **Future Directions**: Provide guidance for subsequent research or
    implementation

### Next Steps

- Explore
  [`kappaSizeCI()`](https://www.serdarbalci.com/meddecide/reference/kappaSizeCI.md)
  with sensitivity analyses over plausible `kappa0` and `props` values
- Conduct pilot studies to validate category proportions and
  rater-margin assumptions
- Use simulation to verify coverage if rater margins are unequal,
  weights are planned, or cases are clustered
- See [Choosing and interpreting an
  analysis](https://www.serdarbalci.com/meddecide/articles/17-methods-and-interpretation.md)
  for how
  [`kappaSizeCI()`](https://www.serdarbalci.com/meddecide/reference/kappaSizeCI.md),
  [`kappaSizePower()`](https://www.serdarbalci.com/meddecide/reference/kappaSizePower.md),
  and
  [`kappaSizeFixedN()`](https://www.serdarbalci.com/meddecide/reference/kappaSizeFixedN.md)
  differ

``` r

sessionInfo()
```
