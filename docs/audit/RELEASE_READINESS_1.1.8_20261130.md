# meddecide 1.1.8 release review (2026-11-30)

## Decision

meddecide **1.1.8** is ready to submit to the jamovi library, subject to the three maintainer items
at the end. It supersedes 1.1.7, which was tagged and released on GitHub earlier on 2026-11-30;
`v1.1.7` is left unchanged.

This review checked logical, mathematical, statistical and clinical-reporting correctness against
independent references. It is not a clinical validation of any test, marker or model.

## How the review was done

- **Six independent reviewers**, one per analysis group. Each read the options, results and backend,
  recomputed every displayed number with an independent oracle, and probed option × data-coding
  combinations rather than defaults: positive level first or last, Yes/No and 1/2 codings, labels
  with `( + / <` and spaces, missing values, empty levels, ties and ROC plateaus, separation, a
  single class, very large counts, and every non-default method.
  - Oracles: irr, irrCAC, DescTools, vcd, psych, lme4, pROC, cutpointr, PRROC, epiR, exact2x2,
    ResourceSelection, rms, dcurves, glmnet, poLCA and kappaSize, plus closed forms and simulation.
  - Groups: agreement; psychopdaROC; enhancedROC; decision, decisioncalculator, decisioncombine and
    decisioncompare; decisioncurve, lassologistic and nogoldstandard; cotest, sequentialtests and
    the three kappa planners.
- **Engine-order harness.** jamovi calls `.init()` with zero data rows and then `.run()` with the
  data; testthat never does. Every data-driven analysis was run both ways under defaults, under
  "all switches on", and under every non-default value of every List option: 196 option sets
  across 9 analyses. Every visible table cell was scanned for a double `NA` (which jamovi prints as
  "NaN") and for unsubstituted `{placeholders}`.
- **jamovi app** (28.17, headless server driven with Playwright):
  - all 8 Data Library examples opened and rendered;
  - the LOESS cutpoint method was run on the installed 1.1.8 build;
  - the re-saved Decision Curve example was checked.
- **Independent code review** of the fix diff. It found two follow-up issues, both fixed: stale
  decisioncompare advice, and blank-interval cells that still rendered "NaN".

## Findings and fixes

No headline estimate (kappa, AUC, sensitivity, specificity, net benefit, LASSO coefficient,
latent-class estimate or sample size) was wrong. One displayed p-value was wrong.

S1 = wrong headline result on ordinary input; S2 = wrong in a realistic non-default case;
S3 = reporting.

| Severity | Analysis | Finding | Status |
| :-: | :--- | :--- | :--- |
| S1 | agreement | Stuart-Maxwell and Bhapkar p-values used df = k instead of k − 1 (an absolute eigenvalue tolerance counted rounding noise as a dimension). It changed the verdict in a 3-grade example: p 0.063 → 0.026. | Fixed; df and p match DescTools and irr |
| S2 | agreement | With missing ratings, Iota matched neither form of Conger's kappa | Fixed (complete cases + note) |
| S2 | agreement | PABAK called a biased rater a "prevalence paradox" | Fixed |
| S2 | psychopdaROC | The LOESS cutpoint methods never ran in jamovi (`fANCOVA` was not in Imports) and silently fell back to Youden | Fixed (`fANCOVA` in Imports; confirmed in the app) |
| S2 | psychopdaROC | "Bootstrap iterations" did not control the bootstrapped cutpoint | Fixed (`boot_cut`) |
| S2 | nogoldstandard | 34 cells showed "NaN" on default settings, where the notes promised blanks | Fixed |
| S3 | all groups | 32 reporting items (plus the 2 code-review follow-ups): more "NaN" cells, stale or contradictory notes, wording, band edges at floating-point boundaries, a missing tie-breaking rule, seed printed as 1e+05, kappaSizeCI n below the method's floor, decisioncompare refusing prevalence + CI, decision-curve colours inconsistent across plots | Fixed; see `NEWS.md` |

Added after the review: psychopdaROC no longer refuses DeLong together with a subgroup variable.
It compares the markers within each subgroup level, with Holm adjustment within each level. A level
that listwise deletion leaves with one outcome class is skipped and named in a note.
Its notes now name a subgroup marker as "marker (level)" rather than the internal "marker ::: level" key,
and the DeLong below-0.5 warning agrees in number. A test asserts that no prose output contains ":::".
- In R the per-level differences and p-values match `pROC::roc.test(paired = TRUE)`.
- In the jamovi app (histopathology example, MeasurementA vs B by Sex) the values match pROC:
  Male −0.111, p 0.130; Female −0.034, p 0.641.
- The engine-order harness covers it in psychopdaROC's "all on" set (48/50 clean; the other 2 are
  the intended Patient ID refusals).

Two cross-cutting fixes:

- **agreement** now blanks every number cell still `NA` at the end of `.run()`, keeping its
  footnotes.
- **decisioncompare** allows a supplied prevalence together with CIs, matching decision.

## Verification

| Check | Result |
| :--- | :--- |
| New regression tests: `test-meddecide-release-1-1-8-{agreement,roc,enhancedroc,diagnostic,models,calculators}.R` | Every block fails on 1.1.7 and passes on 1.1.8 |
| Full meddecide suite (`Rscript --vanilla`, per-file) | 47 files, 269 tests, 2,057 expectations, **0 failed, 0 errors**, 1 skip |
| Engine-order harness, final code | 196 option sets; **0** errors, **0** zero-row-init vs full-init differences, **0** "NaN" cells, **0** placeholders. The only refusals are intended validation messages (frozen-model prerequisites; Patient ID needed for patient-level summaries). |
| `R CMD check --no-manual` (built 1.1.8 tarball) | **Status: OK** |
| `tools/release_gate.py --root meddecide` | 0 blocking. Three advisories carried from 1.1.7 (see below) |
| `tools/submodule_smoke.R` / `check_test_namespaces.R` | PASS (1,907 functions) / 0 foreign resolutions |
| `_updateModules.R meddecide` | OK; `meddecide_1.1.8.jmo` built and installed in jamovi |
| Turkish catalogue | 57 new or reworded messages translated, and the same entries appended to the umbrella `tr.po`. `msgfmt -c --check-format` OK in both repositories; json rebuilt. |
| jamovi app | All 8 examples render without error text. LOESS gives its own cutpoint (troponin 1.95, J 0.557) instead of the Youden fallback (2.14). Decision Curve example re-saved with the 1.1.8 notice; data byte-identical. |

## Carried advisories (unchanged from 1.1.7)

1. `epiR` brings in `pander` (AGPL-3 | OSL-3.0). Disclose this in the submission note, as for 1.1.7.
2. `agreement::specificPositiveCategory` is a String option that names a factor level. A JS hint
   lists the available categories.
3. 30 helper functions build English sentences outside the translation catalogue.

## Known limitations, not changed

- `kappaSizePower` reports the published-formula N as its headline, with the simulated N in the
  notes. `kappaSizeCI` reports the corrected N. Both are labelled.
- Three umbrella-only agreement test files (`fixes-2026-09-25` D1, `release-2026-09-25-panels`
  L442/L445, `security-2026-09-25` homogeneity escaping) fail identically on 1.1.7 and 1.1.8. They
  do not ship with meddecide.

## Maintainer steps

1. Review and commit `ClinicoPathJamoviModule` and `meddecide`. Both are uncommitted, and the
   umbrella also carries regenerated OncoPath/jsurvival headers and `.Rd` files from earlier commits.
2. Tag `v1.1.8` in meddecide and push.
3. Tell the jamovi team. Library updates are published weekly on Mondays, and a push alone
   publishes nothing.
