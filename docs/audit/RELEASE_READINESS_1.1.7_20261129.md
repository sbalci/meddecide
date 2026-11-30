# meddecide 1.1.7 release review — 2026-11-29

## Decision

`meddecide` **1.1.7** passes all local statistical, schema, compiler, static release-gate,
package check (`R CMD check`), unit/regression test, UI rendering, documentation, and
native jamovi 28.17.0 Data Library (`.omv`) checks reported below.

This report documents local technical verification and statistical remediation. It does
**not** constitute clinical validation or unconditional jamovi library acceptance. Before
or alongside jamovi library submission:

1. **Retained transitive license advisory (`epiR` -> `pander`, AGPL-3 | OSL-3.0):**
   By maintainer policy decision, `epiR` is retained in `meddecide` 1.1.7 (with its
   32-bit integer overflow mitigated by passing `double` counts). The jamovi build tree
   consequently bundles `pander` (AGPL-3 | OSL-3.0). Disclose this to the jamovi library
   reviewers when submitting `1.1.7`.
2. **Rewritten `meddecide` git history (copyrighted PDF removal):**
   `vignettes/literature/agreement-cluster/modpathol2011220.{pdf,png,md}` was purged from
   local `meddecide` git history via `git filter-repo` and added to `.gitignore`
   (`vignettes/literature/` and `*.pdf`). Pushing `master` to `origin` will require
   `git push --force-with-lease origin master` (a pre-filter bundle backup was preserved
   outside the repository).
3. **Interactive desktop / cross-platform acceptance:**
   All 15 `.u.yaml` UI panels were compiled and visually verified in headless Chrome via
   the jamovi UI harness (`tools/ui_harness`), and all 8 bundled `.omv` Data Library files
   were cleaned, recalculated, and saved through jamovi 28.17.0's native `jamovi-engine`
   and `formatio` pipeline. Live interactive Chrome DevTools verification against the
   desktop web client was blocked locally because Chrome remote debugging
   (`chrome://inspect/#remote-debugging`) was not enabled; perform a final visual pass in
   jamovi Desktop on macOS/Windows/Linux as part of library submission.

Changes in both `meddecide` and canonical umbrella `ClinicoPathJamoviModule` remain
uncommitted for maintainer review. No commit, push, tag, or jamovi library submission
was made.

---

## Scope and provenance

- **Target module:** `/Users/serdarbalci/Documents/GitHub/meddecide` (`1.1.7`, `Date: 2026-11-29`).
- **Canonical source:** `/Users/serdarbalci/Documents/GitHub/ClinicoPathJamoviModule` — all
  35 shared backend, helper, YAML, JS, and regression-test files verified byte-identical
  (`cmp`: 0 diffs).
- **Inventory (`jamovi/0000.yaml`):** 15 production analyses (12 under `meddecide` plus 3
  sample-size planners under `Power -> Power Analysis by meddecide`), 8 bundled `.omv`
  Data Library examples, 13 executable `.Rmd` vignettes + 9 reference/guide articles
  (22 pkgdown articles total).
- **Version policy:** Bumped from pushed `1.1.6` to `1.1.7` so tag `v1.1.6` remains
  immutable.

---

## Verification summary

| Check | Result | Scope / Notes |
|---|---|---|
| Full installed-package `testthat` suite (`Rscript --vanilla`, isolated temp library, `load_package = "installed"`) | **1,837 passed**, 0 failed, 0 errors, 0 warnings, 0 skipped (41 test files; `ClinicoPath` loaded: `FALSE`) | Includes 4 new 1.1.7 regression suites (599 new assertions) |
| `R CMD build` + `R CMD check --no-manual --no-build-vignettes --no-tests` | **Status: OK** (0 errors, 0 warnings, 0 notes) | Tarball `meddecide_1.1.7.tar.gz` (2.2 MB), R 4.6.0 aarch64-apple-darwin23 |
| `tools/release_gate.py --root meddecide` | **0 blocking, 3 advisory** | Advisories: `pander` (AGPL-3/OSL-3.0), `agreement::specificPositiveCategory`, 30 prose helpers; HTML `<table>` = 0 |
| `tools/submodule_smoke.R meddecide` | **PASS** (0 findings, 1,897 functions scanned) | Standalone namespace hygiene |
| `tools/check_test_namespaces.R meddecide` | **PASS** (45 R test files; 0 foreign umbrella resolutions) | No `ClinicoPath:::` leakage |
| `node --test tests/js/agreement-hint.test.js` | **8 / 8 PASS** | Dynamic category hint & null-guard coverage |
| Jamovi compiler & install (`jmvtools::install`, jamovi 28.17.0) | **PASS** (`meddecide_1.1.7.jmo` built & installed cleanly) | All 15 `.h.R` and `.js` UI bundles rebuilt |
| Headless Chrome UI harness (`tools/ui_harness`) | **15 / 15 PASS** (`placeholder present = false ; errors = undefined`) + all 15 panel screenshots visually inspected | Caught and fixed clipped label in `agreement.u.yaml` |
| Native jamovi 28.17.0 engine `.omv` refresh (`data/*.omv`) | **8 / 8 PASS** (0 errors, 0 blank duplicate analyses, plots visually verified) | Caught and fixed `nogoldstandard` x-label bottom margin and `lassologistic` subtitle width; triggered `psychopdaROC` Run action cleanly |
| Executable vignettes + `README.Rmd` | **13 / 13 vignettes + README knitted** (0 errors against installed 1.1.7) | Includes 3 new vignettes (`14`, `18`, `19`) |
| Clean `pkgdown::build_site(lazy = FALSE)` | **PASS** (22 articles + index, 0 problems, 188 orphaned legacy files and `docs/CLAUDE.md` removed) | `docs/audit/` preserved |
| Turkish i18n (`jamovi/i18n/tr.po` & `inst/i18n/tr.json`) | **0 to carry, 0 to review, 0 obsolete duplicates** (`msgfmt --check --check-format` exit 0 in both repos) | All new/updated 1.1.7 UI and diagnostic strings translated |
| Git history hygiene (`vignettes/literature/`) | **0 matching blobs/paths across all refs** | Purged via `git filter-repo`; `.gitignore` blocks `vignettes/literature/` and `*.pdf` |

---

## Logical, mathematical, statistical, and clinical fixes in 1.1.7

### 1. Diagnostic tests (`decision`, `decisioncalculator`, `decisioncombine`, `decisioncompare`, `sequentialtests`, `utils-nomogrammer`)
- **32-bit integer overflow in `epiR::epi.tests()` (`decision`, `decisioncalculator`, `decisioncompare`):** Cast 2×2 cell counts to `double` before calling `epiR::epi.tests()` so large screening cohorts (`TP*TN` or `(TP+FP)*(FN+TN) > 2^31 - 1`) no longer overflow to `NA`.
- **McNemar mid-p at exact ties (`decisioncombine`):** Corrected exact tie case (`gained == lost > 0`) to `1 - 0.5 * dbinom(gained, gained + lost, 0.5)` per Fagerland et al. (2013, eq. 6), keeping mid-p strictly `< 1` and bounded by exact McNemar p.
- **Exact `0/n` and `n/n` Wilson CIs (`decisioncombine`):** Clamped floating-point boundaries so `0/n` has exact lower bound `0` and `n/n` has exact upper bound `1`.
- **Comparator-mode zero-margin tests (`decision`):** Allowed valid zero-margin 2×2 tables in comparator (`referenceType = "comparator"`) mode without falsely rejecting them.
- **3-test disjoint summary/report guard (`decisioncompare`):** Fixed dead `length(rowKeys) == 0` branch so 3-test summaries and reports populate accurately when subsets differ.
- **IEEE 754 half-up rounding & p-value formatting (`decisioncompare`):** Added `+1e-11` tolerance in `.halfUp()` / `.formatP()` so boundary decimals (e.g. `1.005`) round deterministically.
- **Heatmap zero vs `NA` & forest-plot notices (`decisioncombine`):** Distinguished exact-zero ratios from `NA` in heatmap coloring and split forest-plot notices cleanly.
- **Haldane-Anscombe disclosure, prevalence notes & typos (`decision`, `decisioncalculator`, `decisioncompare`):** Fixed `{analyzed}` interpolation typo in `decision`, qualified positive Youden prose when the 95% CI includes 0, conditioned Haldane-Anscombe assumptions text on actual `.diagRatioRules()` application, disclosed `sample_accuracy` under `pp = TRUE`, and added a chance-diagonal `INFO` notice.
- **Sequential sensitivity plot & Fagan nomogram (`sequentialtests`, `utils-nomogrammer`):** Extended sensitivity-analysis prevalence sweep to `[0.001, 0.999]`, added `!is.null()` guards, and computed post-test odds via direct base-10 log-odds arithmetic.

### 2. ROC analyses (`psychopdaROC`, `enhancedROC`)
- **S1 crash on `oc_cost_ratio`, `oc_equal_sens_spec`, `oc_closest_01` (`psychopdaROC`):** Fixed `tol_metric = NULL` crash (`subscript out of bounds` / `cutpointr` failure), aligned subgroup handling, added fallback footnotes, and broke flat-plateau ties by maximizing the complementary metric.
- **Obuchowski-McClish (1997) ROC power (`psychopdaROC`):** Computed distinct null (`se0`) and alternative (`se1`) AUC standard errors rather than reusing a single variance under both hypotheses.
- **Brier score under reversed direction (`psychopdaROC`):** Withheld Brier score with an explicit notice when `direction = "<="` (where higher scores denote non-events rather than event probabilities).
- **`0/0` PPV/NPV under `usePriorPrev` (`psychopdaROC`):** Guarded indeterminate `0/0` ratios cleanly and attached DCA scope note.
- **Calibration stability & discretization (`enhancedROC`):** Used discrete calibration strata when predictions take `2..n_groups` unique values; centered/scaled markers in `.riskProbabilities()` and `.slopeSign()` to prevent logistic-fit breakdown on large-offset biomarkers; clamped extreme probabilities to `[1e-6, 1 - 1e-6]` while preserving rank order and disclosing `calibration_in_large` impact.
- **Validation & NRI/IDI robustness (`enhancedROC-validation`, `psychopdaROC-inputs`, `psychopdaROC-nri-idi`):** Converted factor outcomes safely via `jmvcore::toNumeric()`, warned on invalid `prevalenceScenarios`, removed `K×` metric duplication in single-pass bootstrap, unified conflicting-outcome checks across `rows` vs `patientMean`/`patientMedian`, deduplicated NRI thresholds, and returned event/non-event NRI CIs.
- **UI/schema wiring & HTML escaping (`psychopdaROC`, `enhancedROC`):** Enabled `bootstrapReps` for `bayesianAnalysis`, added missing `clearWith` keys (including `hosmerLemeshow` on `calibrationSummary`), gated binary-only panels in multi-class-only mode, escaped HTML in `.rocLabel(..., note = FALSE)`, compacted `decisionCurvePlot$state`, clamped LOESS SE ribbons, and fixed `sensSpecTable` visibility/Inf-cutpoint lifecycle.

### 3. Decision curve, LASSO logistic, and no-gold-standard LCA (`decisioncurve`, `lassologistic`, `nogoldstandard`)
- **DCA CI ribbons, reference label & scale warnings (`decisioncurve`):** Matched CI ribbon `fill` to curve `colour`, gated `scale_fill_manual()` on ribbon presence (eliminating ggplot2 scale warnings when CIs are disabled), placed `"Treat All"` inside visible `ylim`, cleared stale `"none"`/`"holm"` adjustment notes, added adaptive `%` x-axis ticks across all 4 plots, normalized `addNA()` factor levels, and retained the rightmost threshold when thinning.
- **Ridge noise & stale notes (`lassologistic`):** Gated Ridge point promotion on `usable` so `~1e-18` numerical noise remains `0` (`"None (0)"`), cleared all conditional table notes on re-runs, captured raw `glmnet` C++ convergence warnings in `.cvFit()`, fixed manual-cut handling on 2-valued predictors, and centered the coefficient plot subtitle across the full canvas width to avoid right-edge clipping.
- **Bootstrap label-switching alignment & constant-test guards (`nogoldstandard`):** Aligned per-replicate bootstrap latent class labels against the full-sample response profile with explicit `WARNING`/`STRONG_WARNING` notices when label-switching occurs, marked constant tests non-estimable in `bayesian` mode for all `K >= 3`, included PPV/NPV in the `< 20` finite bootstrap guard, added multi-start unpenalized BVR companion fits, aligned `alpha` enable conditions in `nogoldstandard.u.yaml`, and increased bottom plot margin on the Test Agreement Matrix heatmap so rotated x-axis labels do not clip.

### 4. Agreement & kappa sample-size planners (`agreement`, `kappaSizeFixedN`, `kappaSizeCI`)
- **Mixed factor + numeric rater corruption (`agreement`, S1):** Added `.normalizeCategoricalFrame()` so combining factor and numeric columns no longer invokes `as.matrix()` whitespace padding (e.g. `" 1"` vs `"1"`), which previously inflated apparent disagreement.
- **Shared ordered scale in Finn's `r` (`agreement`, S1):** Computed Finn's `r` on the unified rater category scale rather than per-column factor integer codes.
- **Gwet's AC1/AC2 domain & CI integrity (`agreement`, S1/S3):** Guarded zero-overlap pairs and `NaN` SEs, downgraded AC2 to AC1 when inputs are unordered nominal factors, and computed `t`-intervals from unrounded estimates/SEs.
- **Bhapkar, continuous guards, Fleiss bootstrap & clustering (`agreement`, S2/S3):** Tightened Bhapkar zero-marginal check (`sm < n * (1 - 1e-10)`), guarded `confusionMatrix` and `concordanceF1` against continuous variables and zero sums (`NA_real_`), omitted unweighted Fleiss bootstrap when weights are requested, guarded non-finite `dist()` in Euclidean/Manhattan clustering, respected `exct` in `pairedAgreementTest`, computed PABAK `q = max(scale, observed)`, added non-positive domain note for `krippMethod = "ratio"` and continuous refusal note for `loaTable`, and cleared `computedVariablesInfo` on `< 2` raters.
- **UI, JS & theme-safe markup (`agreement`):** Replaced `.createAboutPanel()` HTML `<table>` with theme-safe `<div>` cards (bringing shipped HTML `<table>` count to `0`), added `if (!hint)` null guard in `jamovi/js/agreement.events.js`, fixed `krippMethod` and `ssNCategories` enable rules, added `requiresData: false` to 8 state-only plots, and shortened `"Prediction Rater (Concordance)"` in `jamovi/agreement.u.yaml` so it fits cleanly inside jamovi's default panel width.
- **`kappaSizeFixedN` & `kappaSizeCI`:** Passed normalized/sorted `props_used` directly to the `kappaSize` engine, gated the `"slightly lower"` note accurately, and standardized `Enroll`/`enroll` terminology.

---

## Documentation, Data Library (`.omv`), and packaging updates

- **Bundled Data Library (8 `.omv` files):** Removed accidental unconfigured blank trailing duplicate analyses and redundant empty blocks across all 8 `.omv` archives, fixed British `"analysed"` -> `"analyzed"` in teaching annotations, recalculated every analysis through jamovi 28.17.0 (`meddecide` 1.1.7) with 0 errors, visually inspected rendered plots, and rebuilt `meddecide_1.1.7.jmo`.
- **Vignettes & website:** Added 3 new executable vignettes (`14-decision-compare-combine.Rmd`, `18-decision-curve-analysis.Rmd`, `19-lasso-logistic.Rmd`), updated existing vignettes, `README.Rmd`/`README.md`, `NEWS.md`, `CITATION.cff`, `R/meddecide-package.R`, and `_pkgdown.yml`, removed stale internal dev notes (`vignettes/AGREEMENT-IMPROVEMENTS.md`, `vignettes/agreement_turkish_translations.md`, `vignettes/images/README.md`), and rebuilt `docs/` from scratch (removing 188 orphaned files and `docs/CLAUDE.md`).
- **Advisories carried transparently (non-blocking):**
  1. `pander` (AGPL-3 | OSL-3.0) via retained `epiR` — document in jamovi library submission note.
  2. `agreement::specificPositiveCategory` (`String` option naming a factor level, backed by dynamic JS available-categories hint).
  3. 30 helper/prose functions with untranslated English sentences outside `.()`.

---

## Next steps for maintainer submission

1. Review `git status` and `git diff` in `/Users/serdarbalci/Documents/GitHub/meddecide` and `/Users/serdarbalci/Documents/GitHub/ClinicoPathJamoviModule`.
2. Commit changes in both repositories.
3. Because copyrighted PDF files were purged from `meddecide` git history via `git filter-repo`, push `meddecide` with `git push --force-with-lease origin master`, tag `v1.1.7`, and push the tag (`git push origin v1.1.7`).
4. Open one or two updated `.omv` files in jamovi Desktop for a quick final visual confirmation, then submit `meddecide` `1.1.7` to the jamovi library (`https://dev.jamovi.org/submit` / jamovi library channel), noting the retained `epiR` -> `pander` (AGPL-3 | OSL-3.0) dependency explicitly.
