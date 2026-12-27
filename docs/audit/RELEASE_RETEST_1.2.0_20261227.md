# meddecide 1.2.0 — audit repairs and release retest

**27 December 2026 · Local candidate for jamovi 28.19.0 on macOS arm64**

The [audit](MODULE_AUDIT_REPORT_20261227-0853.md) identified 22 correctness
and interpretation findings plus one defensive rendering issue. All 23 have
a code or content correction and a targeted check. The four high-priority
regressions pass. The release gate and R package check passed on this system.

The local archive is `meddecide_1.2.0.jmo`. Its SHA-256 is
`dc23bb32156f0babfdb3875850c34ccac45f4824325fbbacc75aa061a95c67e2`.
Use the [current archive and workbook hashes](evidence/20261227-retest/artifacts.sha256)
to distinguish it from the [earlier 1.2.0 build](RELEASE_READINESS_1.2.0_20261227.md).
The version, package date of 23 December, production menu and statistical
defaults are unchanged.

**Release status.** This candidate has been installed and checked locally.
The working changes are uncommitted. A push to the default branch touching
`DESCRIPTION` or `jamovi/0000.yaml` can trigger the
[release workflow](../../.github/workflows/release.yaml). Include the fixes,
tests, guided workbooks and documentation together when preparing a release
commit. No tag, publication, website deployment or library submission occurred.

## What changed

| Audit ID | Problem and correction | Regression evidence |
|---|---|---|
| **A1**, A2, A3, A4 | Removed an unsupported Ki-67 calibration instruction and its promised improvement. The example now separates Pearson correlation, ranks and absolute agreement. The balanced two-way ICC(A,1) rounds to 0.9950. The guide distinguishes copy number from the HER2/CEP17 ratio and avoids inferring equivalence. Setup counts selected readers, large designs retain their totals and the simulation note identifies binary outcomes. | [Agreement guides and planning](../../tests/testthat/test-agreement-audit-1227.R) |
| **D1** | Repeating a prediction column under different display names could create three comparisons from two models. The source names are now checked before comparisons. A failed run clears both tables and a corrected selection restores the original pair. | [Model identity and recovery](../../tests/testthat/test-decisioncurve-audit-1227.R) |
| **E1**, E2, E3 | With two cases and no controls, a previously perfect-looking PPV is blank. Counts that can be calculated remain visible, including 100 projected true positives per 1,000 at 10% prevalence. Quantities needing specificity stay blank. True zero denominators receive their own explanation. Pair counts use double precision for rank AUC. Multiple retained partitions trigger a pooling notice. A partition ID does not filter rows. | [Workload, pooling and ties](../../tests/testthat/test-enhancedROC-audit-1227.R) |
| **R1**, R2, R3, S1 | Paired DeLong tests require at least two common observations from each class, separately in each stratum. Individual curves remain available. Failed full or partial AUC intervals identify the affected metric. Small p-values retain meaningful precision. Marker names in notices use the shared plain-text handling. | [Common observations, failed intervals and labels](../../tests/testthat/test-psychopdaROC-audit-1227.R) |
| C1 | A neutral parallel rule can combine an informative test and an inverted one. The message now describes the rule. The two discordant patterns in the fixture have posterior probabilities 0.9 and 0.1. | [Co-testing](../../tests/testthat/test-cotest-audit-1227.R) |
| M1, M2 | The calculator compares at least two estimable Youden indices and identifies ties. Rescaling protects the Matthews coefficient and related diagnostic ratios. Equivalent fractional rates avoid spurious inversion notices. Nonfinite totals are rejected. At totals of 2^53 or more, adjacent integer counts cannot always be represented. The calculator explains why it omits intervals and retains estimable point values. | [Calculator](../../tests/testthat/test-decisioncalculator-audit-1227.R) and [42 scale checks](evidence/20261227-retest/calculator-scale.txt) |
| K1, F1, F2, P1 | The precision planner identifies which target determines the sample size and checks restricted expected counts. Fixed-N text uses normalized proportions and reports a conditional planning result. The power search discloses its stopping reason, estimated power and any shortfall. Rare stopping paths were exercised with controlled simulation returns. | [Kappa regression checks](../../tests/testthat/test-agreement-audit-1227.R) |
| L1, L2 | The predictor screen distinguishes zero, one and multiple identical observations. Calibration output reports usable bootstrap slopes and separates constant predictions, separation and fitting failure. | [LASSO](../../tests/testthat/test-lassologistic-audit-1227.R) |
| N1, N2 | Equal percentile limits no longer imply every bootstrap draw was identical. The instructions identify which methods require three tests and which require two. | [Analysis without a gold standard](../../tests/testthat/test-nogoldstandard-audit-1227.R) |

The standalone package also incorporates the existing umbrella correction for
[Medical Decision Comparison syntax](../../tests/testthat/test-decisioncompare-daily-20261227.R).
The updater synchronized it with the restored-option regression checks. The
three older test files that expected prior wording or rejected explanatory
labels now check the revised text and placement.

## Teaching examples and documentation

The [workbook guide](../../vignettes/20-workbook-guide.Rmd) maps all nine
lessons to their arguments. Four workbooks failed the new checks for stale
results before the GUI pass. They were recalculated and saved in jamovi.
Both manual Advanced ROC panels were run explicitly. All nine lessons were
then opened from the installed Data Library in the running desktop session.
The [workbook checks](evidence/20261227-retest/workbooks.txt) cover 25 analyses,
15 analysis types, selected arguments, annotations, populated tables and 22
cached plots. Worksheet data and metadata match their pre-repair hashes.
The five unaffected files were retained byte for byte.

| Refreshed lesson | What to check |
|---|---|
| Histopathology Diagnostic and Agreement Examples | The calculator explains eligibility for comparing cutoffs. The diagnostic example has 70 true positives, 37 false positives, 28 false negatives and 115 true negatives. Changing the assumed prevalence to 30% moves PPV from 65.4% to 55.7%. |
| Cardiac Biomarker ROC | The paired comparison uses 55 positive and 125 negative cases. The troponin AUC is 0.896. The empirical and smoothed cutoffs give 11 and 19 false positives respectively, with 39 true positives in either case. |
| PanNEN Classification | Compare the two penalty choices on the same 194 complete records. The saved explanation specifies which slopes contribute to calibration correction. |
| Kappa Study Planning | In the installed copy, changing N from 100 to 200 moved the expected lower limit from 0.419 to 0.475. Returning to 100 restored 0.419. The original search uses a grid of 0.001 and displays 0.418 and 0.474 in the formula summary. |

The [README](../../README.md), [NEWS](../../NEWS.md), help and tutorials
reflect the revised behavior. The agreement example now compares Fleiss and
Conger on the same 249 cases. The ROC tutorial reports observed event counts
from the example files. The [documentation checks](evidence/20261227-retest/documentation.txt)
cover both README quick starts, R block parsing, argument names, usage
signatures, selected calculations and local website targets. All 24 articles
rendered. The 101 newly generated HTML pages had no missing local links or
fragment targets. Pandoc issued deprecation messages for MathML and MathJax flags. Several tutorials
use external example CSVs or explicitly hypothetical data.

## Evidence

These checks overlap. Their counts should be read separately.

| Check | Result |
|---|---|
| Targeted before and after | The unchanged 26 test blocks in eight files recorded 99 failed expectations, eight blocks with errors and 44 warnings on the [pre-repair installation](evidence/20261227-retest/pre-repair.csv). All [228 assertions](evidence/20261227-retest/embed-tests.csv) passed in jamovi's R environment with no skips or warnings. |
| Full installed package | [4,137 assertions in 386 blocks across 69 files](evidence/20261227-retest/rc-installed.csv), with zero failures, errors, warnings or skips. |
| Umbrella | [1,031 assertions in nine files](evidence/20261227-retest/umbrella-tests.csv) passed, including 803 comparison syntax assertions. Loading the umbrella in a headless process emitted an XQuartz display warning. |
| R package | [R CMD check --no-manual](evidence/20261227-retest/package-check.txt) finished OK with 3,784 passes and 39 source-dependent skips. Those checks ran in the full suite. The package build excludes site vignettes and jamovi files. |
| Independent calculations | The [agreement](evidence/20261227-retest/agreement-matrix.csv), [diagnostic](evidence/20261227-retest/diagnostics-matrix.csv) and [prediction](evidence/20261227-retest/prediction-matrix.csv) comparisons passed 96 independent and 27 property checks. The [39 boundary checks](evidence/20261227-retest/checks.csv) passed. The four CSVs matched byte for byte between R installations. [Further checks](evidence/20261227-retest/comparisons.txt) included 7,225 joint distributions and a 103,500-row tied-score cohort. The higher and lower AUCs were 0.7206461 and 0.2793539. |
| State and reruns | [Protocol buffer tests](evidence/20261227-retest/verify-state.txt) changed the LASSO penalty, ROC meta-analysis interval method and no-gold-standard bootstrap option. Changed options prevented reuse of the affected table. With unchanged options, initialization notes on two tables reappeared on recomputation. No persistent stale result was observed. |
| Integration | [Zero blocking or advisory findings](evidence/20261227-retest/release-gate.txt). [Integration checks](evidence/20261227-retest/integration.txt) covered 1,914 functions, 74 test and helper files, output wiring, image state and UI names. All [60 production source files](evidence/20261227-retest/paired.json) matched the umbrella. The dry run listed only the customary three catalog refreshes. |
| Archive | [2,738 archive members](evidence/20261227-retest/artifact-validation.txt) passed integrity checks. All 2,312 installed files matched. Both manifests list 15 analyses and nine lessons. The bundled README, NEWS and compiled catalogs match source. |

## Reproduce the checks

The base revisions were ClinicoPathJamoviModule `133b69112` and meddecide
`325bfb0`, both with local changes. The [input hashes](evidence/20261227-retest/release-inputs.sha256)
identify the reviewed files. From the meddecide root, use the candidate as
the first installed R package of this name. The workbook checker requires
the Python packages and jamovi protocol bindings listed in its header.

```sh
set -e
root="$PWD"
ev="$root/docs/audit/evidence"
shasum -a 256 -c "$ev/20261227-retest/release-inputs.sha256"
shasum -a 256 -c "$ev/20261227-retest/artifacts.sha256"
python3 scripts/check-workbooks.py --jmo meddecide_1.2.0.jmo
Rscript --vanilla -e 'testthat::test_dir("tests/testthat", package="meddecide", load_package="installed")'
scratch=$(mktemp -d)
cd "$scratch"
for name in agreement diagnostics prediction
do
  Rscript --vanilla "$ev/20261226/$name.R"
done
for name in diagnostic-boundaries lr verify-prediction verify-turkish
do
  Rscript --vanilla "$ev/20261227/$name.R"
done
for name in large-cohort calculator-scale verify-state
do
  Rscript --vanilla "$ev/20261227-retest/$name.R"
done
```

## Limits

- The local build reused cached dependencies on Apple Silicon with R 4.6.0.
  A clean dependency build, other platforms, the minimum supported jamovi
  version and a cold application restart remain unverified.
- The GUI pass checked lesson opening and saved content, recalculated the
  four affected books and exercised the fixed-N option. It did not exercise
  every control or assess every figure visually. The three state transitions
  were tested in R with jmvcore and RProtoBuf.
- All 109 new messages have Turkish translations. Of 8,130 active entries,
  1,405 remain untranslated. [Selected Turkish output checks](evidence/20261227-retest/verify-turkish.txt)
  passed. A complete language review and long-method refactoring remain separate work.
- These checks establish behavior on the tested fixtures. Independent clinical
  review, external validation in the intended population and jamovi library
  acceptance remain outside this local retest.
