# meddecide 1.2.0 release review and repairs

**27 December 2026 · Local macOS Apple Silicon candidate**

The four findings that put the earlier build on hold and the three additional
numerical issues passed their regression checks. The corrected module is installed
locally. Use the [checksums](evidence/20261227/artifacts.sha256) to distinguish
this file from the [26 December build](RELEASE_READINESS_1.2.0_20261226.md).
Both carry version 1.2.0 and the release date 23 December 2026.

**Current file** · `meddecide_1.2.0.jmo`

**SHA-256** · `13c24cd18981de963af570516018235eebd672fc416eb10bdde60619046148d7`

**Before publishing**, include the repaired sources, generated files, tests,
documentation and teaching data in the release commit. At review time the remote
`master` was at `0ed8d42` (1.1.9), eight commits behind local `325bfb0` (1.2.0).
Neither `v1.2.0` nor `1.2.0` was present on the remote. The eight commits already
touch both paths watched by the [release workflow](../../.github/workflows/release.yaml).
Pushing them alone could publish a tag without the repairs in the working tree.
The local workflow's extraction step selected just the 1.2.0 section of NEWS.
No commit, push, tag, site deployment or library submission was made in this pass.

## Reproduced problems and corrections

| Analysis | What went wrong | What the repaired candidate does |
|---|---|---|
| [Advanced ROC](../../tests/testthat/test-meddecide-predictor-inputs.R) | Repeating a marker in R added a self-comparison and counted one pair twice. In 200 simulated observations the adjusted p-value rose from 0.01871427 to 0.05614281. | Rejects repeated names before constructing any pairs or strata. The unique pair gives 0.01871427 and agrees with the independent calculation. |
| [LASSO Logistic](../../tests/testthat/test-meddecide-predictor-inputs.R) | A repeated predictor could satisfy the two-predictor minimum by itself. Duplicating one term changed some ridge predictions by up to 3.20 percentage points in the test data. | Checks distinct source columns before fitting all three penalties. Failed reruns clear old results and predictions. The collinearity message explains the limitation. |
| [Analysis Without Gold Standard](../../tests/testthat/test-nogoldstandard-denominators.R) | Two tests giving opposite results left the all-positive and strict two-test majority groups empty. The any-positive group included everyone. Blank cells were described as guaranteed 100% agreement. | Checks the group needed for each measure. The notice, table note and summary identify undefined agreement. Predictive values use each individual test's denominator. Repeating the analysis restores the correct note after the group becomes nonempty. |
| [Interrater Reliability](../../tests/testthat/test-agreement-specific-reporting.R) | A reader covering nine out of 60 cases disappeared from the pair results. A category never selected by either reader could disappear too. The guide tied clinical actions to display bands. | Names each pair below the existing ten-case minimum with its shared count. Retains an undefined category with blank estimate and limits. The guide describes the observed ratings and leaves clinical decisions to the study context. |
| [Co-Testing](../../tests/testthat/test-cotest-release-1227.R) | Tiny positive probabilities were rounded to structural zeros. | Interpolates to the feasible joint-probability boundary. With prevalence 0.1, sensitivities 0.9 and specificities 0.8, both discordant patterns give a posterior of 1/17 at correlation 0.9999999999 in both groups. At exactly 1 both are impossible. |
| [Medical Decision Calculator](../../tests/testthat/test-decisioncalculator-release-1227.R) | Four frequencies of 0.0000001 were treated as counts and given a binomial interval. | Preserves the point estimates and withholds count-based intervals for fractional inputs, including values near whole numbers. |
| [Sequential Testing](../../tests/testthat/test-sequentialtests-release-1227.R) | Infinite unit costs and finite costs that overflowed during multiplication or addition produced infinite totals. | Stops active cost analysis with a specific error. Zero costs remain valid, and hidden cost settings do not block probability calculations. |

The duplicate-input problems were reproduced through the R API. Desktop entry
of duplicate names was not established. The [paired comparison and prediction
checks](evidence/20261227/verify-prediction.txt) cover three sample sizes, three
strata, all 300 fitted ridge risks and valid → invalid → valid reruns. The
comparison check calculates [paired DeLong](https://pubmed.ncbi.nlm.nih.gov/3203132/)
placements directly with half credit for ties. The number of comparisons matters
for [Holm adjustment](https://stat.ethz.ch/R-manual/R-devel/library/stats/html/p.adjust.html).
Columns with different names can still leak outcome information or encode the same
measurement. Study design and predictor selection need independent review.

### Labels, intervals and clinical interpretation

- The description in the R package and both jamovi manifests distinguishes
  exact binomial intervals for observed proportions from approximate log-scale
  intervals for likelihood ratios. For 18 true positives, 6 false positives,
  2 false negatives and 34 true negatives, [a direct calculation](evidence/20261227/lr.R)
  reproduced LR+ of 6 with a 95% interval of 2.82845 to 12.72780.
  See [Simel, Samsa and Matchar](https://pubmed.ncbi.nlm.nih.gov/1941027/).
- Agreement and no-gold-standard output preserve fractional confidence levels.
  Co-test labels match the bounds of 0.01–0.99 for sensitivity and specificity
  and 0.001–0.999 for prevalence. Elastic net allows 0.01–0.99. Ridge and LASSO
  have separate choices.
- Clinical ROC labels its one-vs-rest row to cover both macro and weighted
  averages. Both remain visible under either selection. One-vs-one continues
  to report the unweighted mean across pairs and warns on the weighted choice.
- The default estimators, clinical cutoffs, interpretation bands and menu
  locations were preserved. The checks use constructed data and teaching examples.
  They cannot establish clinical validity, calibration in a target population,
  or the benefit of acting on a particular threshold.

## Data Library and teaching material

In jamovi Desktop 28.19.0, open **Data Library → meddecide → Three Imperfect
Tests Without a Gold Standard**. The first analysis fits a latent class model.
The second requires three positive tests. Exactly 44 of 190 observations meet
that rule (23.2%). Each test participates in defining the rule, so 44/44 follows
by construction. If no cases qualified the fraction would instead be 0/0.
The blank positive-agreement cells need the adjacent explanation.

In the second analysis, changing alpha from 0.05 to 0.055 displayed 94.5% Wilson
intervals. Alpha was restored to 0.05 before saving. The revised introduction
contains both exercises. After rebuilding and installing the module, reopening
the lesson from the Data Library showed 190 rows, 23.2%, the exercise, the
95% interval note and the qualification about tests with no negative results.
The [workbook checker](../../scripts/check-workbooks.py) rejected the stale copy.

The other eight files retain the [preceding desktop review](RELEASE_READINESS_1.2.0_20261226.md#installed-data-library).
The [current archive check](evidence/20261227/workbooks.txt) covers all nine
workbooks, 25 saved analyses, all 15 analysis types and 22 cached plots. Worksheet
data and metadata match the original files. The packaged files match the checked
copies. Only the affected workbook was edited and reopened in this pass.
The [workbook guide](../../vignettes/20-workbook-guide.Rmd) maps lessons to settings.

## Verification

These checks overlap. Each row reports its own scope.

| Check | Result |
|---|---|
| Six new regression files | [Previous installation](evidence/20261227/baseline-tests.csv) had 71 passes, 102 failures and four warnings. [Packaged code](evidence/20261227/packaged-tests.csv) passed all 173 expectations across the same 17 test blocks, with no skips or warnings. |
| Full installed R package using the source tests | [3,098 passes](evidence/20261227/installed-tests.csv) in 356 test blocks across 60 files. Zero failures, errors, warnings or skips. |
| Canonical module | [437 passes](evidence/20261227/umbrella-tests.csv) in eight targeted files. [All 60 files](evidence/20261227/paired.json) matched between the two repositories across 15 backends and their option, UI and result definitions. |
| Package build | [R CMD check --no-manual](evidence/20261227/package-check.txt) finished OK with 2,748 passes. The 39 source-dependent skips in the tarball ran in the full suite. Vignettes are checked separately. |
| Numerical checks | The fresh installation and jamovi's embedded R produced identical [agreement](evidence/20261227/agreement-matrix.csv), [diagnostic](evidence/20261227/diagnostics-matrix.csv) and [prediction](evidence/20261227/prediction-matrix.csv) results. All 96 independent comparisons and 27 property checks passed. |
| Additional diagnostic checks | [39 of 39 passed](evidence/20261227/checks.csv), up from 35. All 7,225 joint distributions matched the bounded covariance calculation within 2.23 × 10⁻¹⁶ per cell. |
| Module integration | [Release gate](evidence/20261227/release-gate.txt) reported zero blocking or advisory findings. All 140 citations resolved. [Integration checks](evidence/20261227/module-checks.txt) covered 1,909 functions, test namespaces, saved outputs, state guards and duplicate controls. A dry run planned zero added, changed or removed analyses and listed three catalogs for refresh. |
| Documentation | Scanned 28 Markdown files and parsed 305 R blocks. Checked 249 Markdown calls, 16 help calls and 15 usage signatures. Both README quick starts gave identical results. The pkgdown build finished and 101 HTML pages had no missing local targets. Pandoc warned about a deprecated MathML flag. |
| Local installation | [All 2,738 archive members](evidence/20261227/artifact-validation.txt) passed integrity checks. All 2,312 installed files matched. Both manifests list the 15 analyses and nine lessons. English and Turkish catalogs, README and NEWS match the source. |
| Translation | [Turkish runtime checks](evidence/20261227/verify-turkish.txt) verified the three rule methods and both omitted pairs. The Turkish catalog has 1,433 untranslated entries out of 8,087. There was no full Turkish desktop walkthrough. |

## Reproduction and limits

The working trees started at ClinicoPathJamoviModule `133b69112` and meddecide
`325bfb0` with local changes. Use the [322 input hashes](evidence/20261227/release-inputs.sha256)
to identify the reviewed module files. Start in the meddecide root with the candidate
first in the R library search path and the jamovi Python bindings available.
The commands create a scratch directory for the numerical results.

```sh
set -e
root="$PWD"
ev="$root/docs/audit/evidence"
shasum -a 256 -c "$ev/20261227/artifacts.sha256"
shasum -a 256 -c "$ev/20261227/release-inputs.sha256"
python3 scripts/check-workbooks.py --jmo meddecide_1.2.0.jmo
scratch=$(mktemp -d)
cd "$scratch" || exit 1
for name in agreement diagnostics prediction
do
  Rscript --vanilla "$ev/20261226/$name.R"
done
for name in diagnostic-boundaries lr verify-prediction verify-turkish
do
  Rscript --vanilla "$ev/20261227/$name.R"
done
```

The three numerical scripts from 26 December were reused unchanged. The packaged
run used jamovi's embedded R 4.6.0, the extracted module and jamovi libraries.
The regression run additionally used the local testthat installation. The local
build reused the macOS arm64 dependency cache. A fresh dependency build, other
operating systems, Intel Macs, the minimum declared jamovi version and external
library acceptance remain unverified.
