# meddecide 1.2.0 release review

**26 December 2026 · Local macOS candidate · No submission or publication**

The review covered the 15 analyses in the shipping manifest. The most consequential defect was
a change in measured diagnostic accuracy caused solely by renaming a worksheet column. Use the
rebuilt candidate for local testing. Earlier files with the same version number can contain the
old calculations or cached interpretations.

The reviewed starting points were meddecide `325bfb0` and ClinicoPathJamoviModule `133b69112`.
The version and release metadata remain at 1.2.0, 23 December. The review preserved the default
estimators, clinical cutoffs and classification bands. It changed how invalid inputs, numerical
ties and out-of-range results are handled. The checks use synthetic cases and teaching datasets.

## Findings reproduced and corrected

1. **High · Column collisions could erase every false result.**
   In the 60-case example, a reference called `testVariable2` was overwritten with the test.
   Sensitivity, specificity and PPV each became 100%. With private working names, the four
   counts are 18 TP, 6 FP, 2 FN and 34 TN. The estimates return to 90%, 85% and 75%.
   A reference named `classification_group` could empty counts and `row_id` could corrupt
   case labels. The checks cover both reference-standard and comparator reporting.
   [Data preparation](../../R/decision.b.R#L731) · [Regression](../../tests/testthat/test-decision-release-1226.R)
2. **High · The outcome could be its own predictor.** The R entry points accepted overlapping
   roles. With a numeric binary outcome as its own frozen risk, AUC was 1 and Brier score was
   0 by construction. The two ROC analyses and the decision-curve rule now reject this input.
   This was reproduced through the R interface. Separate columns containing copied outcomes
   or information from after the outcome still require study-level review.
   [Clinical ROC](../../R/enhancedROC.b.R#L456) · [Advanced ROC](../../R/psychopdaROC.b.R#L6517) ·
   [Decision curves](../../R/decisioncurve.b.R#L1460)
3. **High · Incompatible reader coverage produced a reversed interval.** When many cases had
   only one rating, the observed and expected terms of multi-reader kappa used different
   information. The test panel of 12 multiply rated and 48 singly rated cases gave −4.357.
   Simply bounding an interval could put its lower limit above its upper limit. The estimate
   and its inference are withheld with an explanation when the result falls outside the
   conventional range beyond rounding tolerance. The complete subset still gives −0.5.
   A repeated column within either panel is also rejected. Review coverage even when the
   estimate is in range. The guard cannot correct informative missingness.
   [Coverage](../../R/agreement.b.R#L9939) · [Repeated readers](../../R/agreement.b.R#L16437) ·
   [Regression and repeated runs](../../tests/testthat/test-agreement-reporting.R)
4. **High · Restoration of calculator arguments could change exported R syntax.**
   The sibling now includes the existing canonical safeguards. It checks argument names and
   scalar types and quotes restored strings. The regression parses exported expressions
   and verifies literal values without evaluating the test strings.
   [Exporter](../../R/decisioncalculator.b.R#L15) · [Regression](../../tests/testthat/test-decisioncalculator-daily-20261226.R)
5. **Moderate · A rounding difference became a clinical advantage.** At a threshold of 0.05,
   14 events among 41 cases and identical treat-all decisions produced an apparent advantage
   of 5.55 × 10⁻¹⁷. The summary and grid now allow 10⁻¹⁰ for numerical ties. A fitted slope
   indistinguishable from zero no longer triggers a direction claim. The intervention plot
   shows net interventions avoided per 100. Its units are counts, and it does not monetize harms.
   [Decision comparison](../../R/psychopdaROC.b.R#L6230) · [Regression](../../tests/testthat/test-psychopdaROC-release-fixes.R)
6. **Moderate · Agreement inference and language.** The two-sided normal tail at z = 10
   now retains a small positive probability. A negative sample kappa of −0.02 with p ≈ 0.78
   did not establish systematic disagreement. With 82% observed agreement and kappa zero,
   agreement equals the chance estimate. The revised summary distinguishes the two measures.
   The weighting note allows either direction of change when a grade is unused. Fisher's z
   uses the inverse hyperbolic tangent.
   [Test calculation](../../R/agreement.b.R#L10131) · [Summary](../../R/agreement.b.R#L691) ·
   [Zero-kappa regression](../../tests/testthat/test-meddecide-release-1-1-8-agreement.R#L124)
7. **Moderate · Rare classes appeared absent or universal.** For 1 and 2,499 positives among
   2,500 cases, the combination analysis now displays 0.04% and 99.96% in the prevalence notes.
   [Formatting](../../R/decisioncombine.b.R#L168) · [Regression](../../tests/testthat/test-decisioncombine-release-1226.R)
8. **Teaching material · Empty example results and missing datasets.** Intensive Advanced ROC
   examples explicitly run and request the relevant plots. The class help now creates paired
   synthetic scores instead of relying on four unavailable datasets. The workbook guide includes
   observed numerical checkpoints and explains which results should stay fixed.
   [Examples](../../man/psychopdaROCClass.Rd) · [Workbook guide](../../vignettes/20-workbook-guide.Rmd)

## What the numerical checks cover

The numerical review included **123 passing checks**. Of these, 96 compare estimates with independent calculations
(`EXEC-IND`) and 27 check a property such as order invariance, a refused input or retention of
case identities (`EXEC-PROP`). One row can check several numbers. These counts are separate from
the package's testthat expectations. The matrices include observed and expected values and the
scripts specify the tolerances. Repeated runs gave identical matrices.

| Analysis | Selected evidence and interpretation boundary |
|---|---|
| decision | Counts, exact sensitivity limits, supplied prevalence, reverse and symmetric agreement. A comparator alone does not establish disease status. |
| decisioncalculator | Rates, F1, MCC, post-negative disease probability and zero cells. MCC here uses observed counts. |
| decisioncompare | Per-test and paired denominators, missing observations, mid-p and asymptotic tests. Discordances of 1 and 7 give two-sided mid-p 0.0390625. |
| decisioncombine | Empirical AND and OR counts, paired differences and joint exclusions. Both tests must be observed for the joint analysis. |
| cotest | Post-test odds and probabilities with and without conditional independence. Dependence parameters are assumptions. |
| sequentialtests | Both serial strategies and parallel testing, projected counts, predictive values and testing costs. Workload depends on the specified pathway. |
| agreement | Cohen, weighted and Fleiss examples, unanimity, sparse panels, duplicates and inference. Agreement and accuracy have different targets. |
| nogoldstandard | Known two-class mixture, predictive values, rule-based references and circular results. The three-test fit cannot demonstrate conditional independence. |
| kappaSizeCI | One- and two-sided targets for two balanced binary raters at two alpha levels. These are planning expectations. |
| kappaSizeFixedN | Independent inversion for the lower bound at N = 135 and invalid margins. Realized precision varies. |
| kappaSizePower | Integer search for the first sample size meeting 80% power under the balanced binary model and invalid power inputs. |
| decisioncurve | Treat-all, treat-none and model net benefit, exact threshold inclusions, workload, avoided interventions and invalid probabilities. |
| enhancedROC | Ties, reversed direction, Brier score, calibration in the large, fixed decision utility, workload and frozen scores. |
| psychopdaROC | Rank AUC, reversed direction, ties with default strategies, paired AUC output and explicitly triggered analyses. A selected cutpoint needs independent evaluation. |
| lassologistic | Both lambda rules, fitted probabilities, case alignment and exclusions, training AUC, Brier score, plotted AUC and duplicate patient IDs. Internal assessment cannot establish external validity. |

[Diagnostic checks](evidence/20261226/diagnostics-matrix.csv) ·
[Agreement and design checks](evidence/20261226/agreement-matrix.csv) ·
[Prediction checks](evidence/20261226/prediction-matrix.csv)

For the distinction between diagnostic accuracy and comparator agreement, see the
[FDA guidance on diagnostic test reporting](https://www.fda.gov/regulatory-information/search-fda-guidance-documents/statistical-guidance-reporting-results-studies-evaluating-diagnostic-tests-guidance-industry-and-fda).
The paired checks use [Fagerland and colleagues' discussion of McNemar methods](https://pmc.ncbi.nlm.nih.gov/articles/PMC3716987/).
The decision checks compare against both default strategies at the same threshold, following the
[decision curve technical note](https://pmc.ncbi.nlm.nih.gov/articles/PMC6123195/).

## Installed Data Library

All nine workbooks were edited and saved in jamovi Desktop. Each was then reopened through
**File → Open → Data Library → meddecide** from the final local installation. The table records
the rows, analysis headings excluding the introduction, and plotted images observed on reopening.
Each exercise was visible, including the revised explanation of the paired imaging comparisons.

| Workbook | Rows | Analyses | Plots | What to change or compare |
|---|---:|---:|---:|---|
| Histopathology Diagnostic and Agreement Examples | 250 | 9 | 4 | Weights, prevalence, cutoffs, dependence, serial and parallel strategies |
| Imaging Tests Comparison | 220 | 1 | 1 | Explanations enabled, target prevalence and discordant pairs |
| Screening and Confirmatory Testing | 400 | 1 | 1 | About enabled, observed AND and OR rules |
| Three Imperfect Tests Without a Gold Standard | 190 | 2 | 2 | Latent class with 1,000 resamples and the all-positive rule |
| Thyroid Cytology Agreement (Bethesda) | 200 | 1 | 0 | Five-reader unanimity versus the ten pairs |
| Cardiac Biomarker ROC | 180 | 3 | 5 | Youden and smoothed cutoffs, high-specificity partial AUC |
| Cardiac Risk Models | 800 | 2 | 3 | Shared thresholds, uncertainty and avoided interventions |
| PanNEN Classification | 200 | 2 | 6 | Two penalty rules on 194 complete cases with the same folds |
| Kappa Study Planning | 1 | 4 | 0 | Expected limits, power and a fixed study size |

Early saves exposed missing plot resources and a still-running bootstrap. Recalculation and
resaving restored all 22 plots. The latent-class diagnostics showed 1,000 resamples with seed
42 and zero failures. Both histopathology summaries and the thyroid summary were recomputed
after reloading the repaired R backend. Reopening counts cached outputs. Only selected options
were changed and rerun interactively.

The [archive check](../../scripts/check-workbooks.py) independently verifies the two module
manifests, saved roles and settings, completion status, output presence, selected numerical
cells, image resources and editable notes. The [results](evidence/20261226/workbooks.txt)
confirm that worksheet data and metadata hashes match the originals and that packaged files
match the source workbooks. The installed copies were also compared byte for byte.

## Release checks

| Check | Local result |
|---|---|
| Installed package with source tree available | [2,925 expectations](evidence/20261226/installed-tests.csv) in 54 files. Zero failures, errors, warnings or skips. |
| R 4.6.0 on Apple Silicon | [R CMD check without the PDF manual](evidence/20261226/package-check.txt) finished OK. 2,575 expectations passed. The 39 source-dependent tests skipped in the tarball ran in the preceding suite. |
| Repository access | The first package check could not reach remote package indexes. A [second check with network access](evidence/20261226/dependency-check.txt) verified dependencies, with tests and examples omitted in that second run only. |
| Module integration | [Release gate](evidence/20261226/release-gate.txt) reported 0 blocking and 0 advisory findings. Installed namespace smoke scan found 0 issues in 1,906 functions. Test namespace scan found no foreign resolutions in 59 R files. |
| API and documentation | Parsed 305 R fences. Checked 249 Markdown calls, 16 help example calls and 15 usage signatures. No argument mismatches. Both README Quick Starts yielded identical tables. |
| ROC documentation | Ran all 75 comprehensive examples, including optional data exercises, plus ten calls in the introductory guide. Checked the two replacement help examples against manual counts and rank-based AUCs. |
| Site | Built pkgdown in a clean copy. Checked 101 HTML pages for missing local targets. Source links now point to meddecide. Pandoc reported deprecated math flags. The site has not been deployed. |
| jamovi Desktop 28.19.0 | Compiled using the local R 4.6.0 arm64 macOS dependency cache. Installed locally, verified all 2,738 ZIP entries and both translation files. The three probe scripts also produced identical matrices under R with the installed module library first. |
| Localization | English and Turkish runtime checks included the 82% raw agreement example. The Turkish catalog retains 1,471 untranslated entries. No Turkish desktop walkthrough was performed. |

**Local artifact** — `meddecide_1.2.0.jmo`

**SHA-256** — `4ef7c9f06d0e46c3fd467009abeb8799284acae91d160ce19df4d5524d095eec`

The [checksums](evidence/20261226/artifacts.sha256) identify this build and its nine teaching
files. A fresh build can have a different hash. The local binary is ignored by Git.

The changed analysis backends and option definitions match the canonical checkout. The
submodule dry run found the same 15 analyses and proposed regeneration of the three translation
catalogs. No full module synchronization was applied.

## Reproduction

Run the following from the meddecide root using the [recorded R environment](evidence/20261226/session.txt).
The numerical scripts write CSVs to the working directory. Run them in a scratch folder to
keep the reference files intact. The documentation check executes the trusted local README
Quick Start and skips the separate installation command.

```sh
root="$PWD"
ev="$root/docs/audit/evidence/20261226"
work="$(mktemp -d)"
mkdir -p "$work/lib"
R CMD INSTALL -l "$work/lib" .
R_LIBS="$work/lib" Rscript --vanilla -e 'library(meddecide)
  testthat::test_dir("tests/testthat", package = "meddecide", load_package = "installed")'
(
  set -e
  cd "$work"
  for group in agreement diagnostics prediction
  do
    LANG=en_US.UTF-8 Rscript --vanilla "$ev/$group.R" "$work/lib"
  done
  Rscript --vanilla "$ev/documentation.R" "$root" "$work/lib"
  R CMD build --no-build-vignettes "$root"
  R CMD check --no-manual meddecide_1.2.0.tar.gz
)
python3 scripts/check-workbooks.py --jmo meddecide_1.2.0.jmo
```

The workbook script needs the jamovi protobuf definitions, Python protobuf, PyYAML and Pillow.
To verify unchanged worksheet contents, add `--baseline` pointing at the original nine files
from meddecide `325bfb0`. The R source tarball excludes the site, jamovi definitions and
workbooks, so its package check does not cover those artifacts.

## Remaining release decisions

- This review covers specific calculations and workflows. It does not establish every optional
  method, subgroup, translation or combination of settings. Assess sampling design, reference
  quality, independent validation, harms and intended use before making clinical claims.
- Desktop acceptance covers this Mac. Windows, Linux, Intel Macs and other jamovi versions
  were not exercised. For distribution follow the [jamovi module guide](https://dev.jamovi.org/tutorial/tuts0111-distributing-modules).
- The local [release workflow](../../.github/workflows/release.yaml) watches changes to
  `DESCRIPTION` or `jamovi/0000.yaml` on main or master and also supports manual dispatch.
  Neither trigger file was changed by this review. Verify the remote tag and build identity
  before publishing. No release, tag, remote push or library submission was performed.
