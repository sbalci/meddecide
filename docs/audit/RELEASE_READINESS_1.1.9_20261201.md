# meddecide 1.1.9 release review, 2026-12-01

The review used the 15 analyses in the release checkout's `jamovi/0000.yaml` and
the tagged 1.1.8 source and module archive as baselines. The analysis definitions
and backends initially matched the canonical ClinicoPath sources. Changes to
shared calculation code, regression tests and the kappa warning were synchronized
between the two checkouts. The 1.1.9 version and workbook catalogue belong to
the standalone meddecide release.

## Findings and corrections

| Severity | Finding on 1.1.8 | Correction and evidence |
| --- | --- | --- |
| Major | Agreement could include an explicit missing factor level in complete-case counts. One seven-pair fixture with an eighth incomplete row reported N = 8 and blank exact agreement. A three-rater fixture shifted kappa from 0.49 to 0.29. | Normalize missing factor codes in the local rating data before computing counts and rebuilding scales. Literal `NA` categories, level order and the source data are preserved. Coverage includes paired, subgroup and multi-rater paths. See `R/agreement.b.R` and `tests/testthat/test-agreement-explicit-factor-na.R`. |
| Major | Clinical ROC used a formatted character representation to match numeric patient, site and partition IDs. A fixture with 40 distinct numeric patient IDs reported 16 and could refuse frozen evaluation for supposed inconsistent outcomes. | Match by native numeric identity and keep distinct display labels when formats collide. The repaired 40-patient report and seeded bootstrap intervals matched the same data with distinct factor IDs. Genuine within-ID inconsistencies still raise an input error. See `R/enhancedROC-validation.R` and `R/enhancedROC.b.R`. |
| Moderate | The diagnostic comparison's confidence interval note displayed target prevalences of 0.04% and 99.96% as 0.0% and 100.0%. | Reuse the adaptive percentage formatting from the comparison table. Both per-test notes now report the same nonzero prior used by that table. Four assertions failed on the baseline and passed on the repair. See `R/decisioncompare.b.R`. |
| Moderate | Kappa power planning described a lower alternative as a test of worse agreement and recommended swapping the null and alternative. The implementation runs a two-sided goodness-of-fit test. | State that power is evaluated at the supplied alternative and that the null remains the prespecified benchmark. The calculation stayed the same. English and Turkish catalogs were refreshed. See `R/kappaSizePower.b.R`. |
| Documentation | The methods guide said target prevalence and confidence intervals were mutually exclusive in Compare Medical Decision Tests. Some co-testing examples suggested patient actions from illustrative numbers and sequential testing implied an outcome-based cost measure. | Explain the different prevalence denominators, distinguish conditional independence from measuring different phenomena, and describe the sequential output as expected testing costs. Update the analysis guides and workbook notes accordingly. |

## Statistical checks

- **One-test accuracy, comparison, combination and testing strategies.** Six
  analyses passed 42 independent comparisons covering 158 cells. The checks
  covered 2 × 2 counts, predictive-value transport, binomial intervals,
  mid-p McNemar and Holm, Cochran Q, paired AND/OR/majority, conditional phi and
  Bayes posteriors, and stage volumes and costs. The largest absolute
  difference was 3.64e-12 cost units.
- **Agreement and planning.** Independent comparisons matched 58.8% exact
  agreement and quadratic kappa 0.400507263 on the workbook's two ordinal
  raters. On the binary design, two-sided and one-sided precision require
  118 and 83 subjects, the power calculation gives 241, and the fixed-N
  calculation reports a lower bound of 0.419 at N = 100. Multicategory
  checks included a constrained maximum-likelihood calculation.
- **ROC, decisions and prediction.** Five analyses passed 44 independent
  comparisons covering 82 values. Pair-count AUC, cutpointr and pROC checks
  reproduced the cardiac workbook AUC of 0.8961, empirical and LOESS cutpoints
  of 2.14 and 1.95, and high-specificity raw partial AUC of 0.132. Direct
  counts reproduced net benefit for three models and the reference strategies.
  Independent cv.glmnet fits reproduced both LASSO penalties and coefficients.
  Latent-class moment inversion and observed reference-rule counts agreed with
  the outputs for the simulated three-test example.

## Teaching examples

The Data Library includes nine workbooks with 25 saved analyses covering all
15 module entry points. Each opens with a note about the selected variables,
options and interpretation. The first eight workbooks reuse the published
teaching data. The umbrella source describes the histopathology data as
fictional. The R dataset is byte-identical to the canonical copy, and the
workbook's data and string payloads match its canonical counterpart.
[Canonical data documentation](https://github.com/sbalci/ClinicoPathJamoviModule/blob/master/data-raw/meddecide-data.R)

The new Kappa Study Planning workbook has one instruction row
and all study inputs are entered in the analysis settings. See
[the workbook catalogue](../../README.md#teaching-workbooks-in-jamovi).

## Release verification

| Check | Result |
| --- | --- |
| jamovi compiler | Built all 15 schemas and analysis UIs in a disposable source copy. The 15 generated R header changes only advance the analysis version. |
| Source suite | 48 files, 274 test blocks, 2,081 passed expectations, zero failures or warnings, and two context-dependent skips. |
| Installed R package | `R CMD check --no-manual` finished with `Status: OK`. Installed namespace smoke scanned 1,908 functions with zero findings. The sibling test-namespace audit found no foreign umbrella resolutions. |
| Native analysis and GUI | All 25 teaching analyses recalculated on jamovi 28.17.0. All nine worksheets were saved through the GUI and reopened from the final archive. The checks verified unchanged input data and saved options, nine top notes and 22 cached plot resources. |
| Documentation | Rendered the README and updated vignettes and rebuilt the pkgdown articles, NEWS and search index. |
| Release gate (rerun 2026-12-02) | Zero blockers and two advisories. The gate recognizes the bundled OSL-3.0 option for `pander`. The English and Turkish catalog entries match the updated Data Library metadata. |

The local artifact `meddecide_1.1.9.jmo` targets macOS Apple Silicon and
jamovi 28.17. Its ZIP integrity check passed, and all nine embedded workbook
files are byte-identical to the GUI saves. Kappa Study Planning also opened
through the installed meddecide folder in the Data Library.

SHA-256 `8ac81c0a54028e50c4f5afb23d77ab7bed3666f10b7e13890b18c2fff829a377`

## jamovi library submission

On 2026-12-02 the maintainer confirmed that jamovi accepts OSL-3.0 for
submission. The 1.1.9 archive ships `pander` 0.6.6 through `epiR`. Its
`DESCRIPTION` declares `AGPL-3 | file LICENSE`, and the referenced file in the
archive contains the Open Software License 3.0. Identify that OSL-3.0 option in
the submission comments. The license check passed on metadata from all 71
packages in the archive.
[jamovi library requirements](https://dev.jamovi.org/tutorial/tuts0111-distributing-modules/) ·
[Open Software License 3.0](https://opensource.org/license/OSL-3.0)

The jamovi team builds and reviews the platform variants from the submitted
source repository. [Submission instructions](https://dev.jamovi.org/submit)

## Remaining limitations

- Medical Decision currently requires two observed levels of the index test.
  For an always-negative or always-positive test with both reference classes
  present, use the four-count Medical Decision Calculator with explicit zeros.
  One-class index tests are a deliberate input guard in the row-level analysis.
- The three-test latent-class notice uses equality of parameter and frequency
  counts as shorthand for saturation. Its fit table and revised vignette explain
  that constraints can prevent exact fit and three-test residuals are descriptive.
  Additional tests can make some fit diagnostics possible without proving
  conditional independence. See `R/nogoldstandard.b.R:652` and
  [the latent-class guide](../../vignettes/12-nogoldstandard.Rmd).
- The static gate also flags one free-text factor level control in agreement
  and English prose outside translation catalogs. Agreement lists the
  available levels next to the field.
- The numerical comparisons establish agreement on the tested inputs. They
  provide no clinical validation of a cutpoint, test, grading scale or model.
  Platform testing is scoped to macOS Apple Silicon, jamovi 28.17.0.
