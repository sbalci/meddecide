# Module Audit Report: meddecide 1.2.0

**Audited:** 2026-12-23 21:26
**Source:** `HEAD f406994` plus uncommitted release changes (33 changed or new paths besides this report)
**Metadata:** version 1.2.0 in `DESCRIPTION`, `jamovi/0000.yaml` and `CITATION.cff`; `minApp` 2.7.27
**Profile:** standard, extended with executed checks
**Functions:** 15 · READY 15 · NEEDS WORK 0 · PLACEHOLDER 0 · MISSING 0 · ORPHANED 0
**Security findings:** HIGH 0 · MEDIUM 0 · LOW 0
**Other findings:** 4 LOW, 1 INFO. None blocks the release. Issue 1 (labels containing `<`) was fixed after the audit;
the rest of this report describes the source as audited, so line numbers may have moved by a few lines.

---

## Executive Dashboard

| Function | Status | HIGH-Sec | MEDIUM-Sec | Integration | Notices | i18n | LOW findings | Readiness |
|---|:---:|:---:|:---:|:---:|:---:|:---:|:---:|---|
| [agreement](#agreement) | ✅ | 0 | 0 | ✅ | ✅ | ⚠️ | 3 | READY |
| [cotest](#cotest) | ✅ | 0 | 0 | ✅ | ✅ | ⚠️ | 0 | READY |
| [decision](#decision) | ✅ | 0 | 0 | ✅ | ✅ | ⚠️ | 0 | READY |
| [decisioncalculator](#decisioncalculator) | ✅ | 0 | 0 | ✅ | ✅ | ⚠️ | 0 | READY |
| [decisioncombine](#decisioncombine) | ✅ | 0 | 0 | ✅ | ✅ | ⚠️ | 0 | READY |
| [decisioncompare](#decisioncompare) | ✅ | 0 | 0 | ✅ | ✅ | ⚠️ | 1 | READY |
| [decisioncurve](#decisioncurve) | ✅ | 0 | 0 | ✅ | ✅ | ⚠️ | 0 | READY |
| [enhancedROC](#enhancedroc) | ✅ | 0 | 0 | ✅ | ✅ | ⚠️ | 0 | READY |
| [kappaSizeCI](#kappasizeci) | ✅ | 0 | 0 | ✅ | ✅ | ⚠️ | 0 | READY |
| [kappaSizeFixedN](#kappasizefixedn) | ✅ | 0 | 0 | ✅ | ✅ | ⚠️ | 0 | READY |
| [kappaSizePower](#kappasizepower) | ✅ | 0 | 0 | ✅ | ✅ | ⚠️ | 0 | READY |
| [lassologistic](#lassologistic) | ✅ | 0 | 0 | ✅ | ✅ | ⚠️ | 1 | READY |
| [nogoldstandard](#nogoldstandard) | ✅ | 0 | 0 | ✅ | ✅ | ⚠️ | 0 | READY |
| [psychopdaROC](#psychopdaroc) | ✅ | 0 | 0 | ✅ | ✅ | ⚠️ | 2 | READY |
| [sequentialtests](#sequentialtests) | ✅ | 0 | 0 | ✅ | ✅ | ⚠️ | 0 | READY |

The i18n column is ⚠️ for every function because 1,471 of 8,106 Turkish catalog entries are empty and
appear in English. The catalog counts are not split by function.

### Cross-cutting issues, most important first

1. **Labels containing `<` can disappear (3 functions, LOW). Fixed after the audit.** A category such as `<LOD` or a marker
   such as `<Negative>` shows blank in some tables and titles.
2. **Fixed English text in plots and method names (2 functions, LOW).** 25 plot strings and titles, and
   10 method names in `agreement` tables, bypass translation.
3. **Untranslated catalog entries (module-wide, LOW).** 1,471 of 8,106 (18%).
4. **Long `.run()` methods (7 functions, LOW).** Maintainability only.
5. **Two inactive hidden options in `psychopdaROC` (INFO).** Kept so older files open.

### Release gates

All 15 analyses in this repository ship, so there is no unshipped column. Draft and parked analyses in the
umbrella repository were not audited.

| Gate | Result |
|---|---|
| Version at least 1.0.0 and consistent | Pass |
| Analysis files and helpers identical to the umbrella source | Pass, 60 files, 0 differences |
| `release_gate.py --root` | Pass, 0 blocking, 0 advisory |
| Citations | Pass, 140 defined, 140 cited, 0 incomplete |
| `clearWith` entries resolve; plots do not go stale | Pass |
| Named HTML symbol entities | Pass, 0 |
| Checkbox and heading label conventions | Pass, 0 deviations |
| Unused `Imports` / dead `Remotes` | Pass, 0 of 30 / 0 |
| Installed-package check (undeclared packages, unresolved names) | Pass, 0 findings |
| Orphaned helper files | Pass, 0 |
| Unguarded `image$state` reads / theme-unsafe HTML | Pass, 0 / 0 |
| Notice channel | Pass, native in all 15 |
| Turkish catalog | Partial, 1,471 empty, 0 fuzzy, 0 format errors |

---

## Methodology

**Static checks**

- [x] Function discovery and parse check
- [x] Security patterns A to I, over the analysis files, helpers and `jamovi/js`
- [x] jmvcore migration, 6 groups
- [x] Integration, notices, UI and i18n checks, with `release_gate.py` and its companion scripts

**Executed checks**, run against the installed 1.2.0 package

- [x] **Hostile labels:** column names and levels containing `<img onerror>`, quotes, a backslash,
  backticks and braces, with default options and with every checkbox on. Titles, cells, notes, notices
  and HTML were scanned, and the generated R syntax was parsed.
- [x] **Edge data:** nothing selected, partial selection, 3 rows, 8 rows, all-missing, constant and
  one-class data, for the 9 analyses that take data.
- [x] **Option effects:** checkbox, list and number options changed one at a time (same evening).
- [x] **Stale plots:** wherever an option changed a plot's stored data without being in its `clearWith`,
  both versions were drawn and compared. A listed option was used as a control and did change the drawing.
- [x] **Pseudo-translation:** output that bypasses `.()`.

**Not done**

- The analysis files were not read line by line in this pass (61,328 lines). Statistical correctness was
  examined in the release review of the same day, `RELEASE_READINESS_1.2.0_20261223.md`, not here.
- Comparison with external package documentation, and the deep-profile R6 and vignette pass.
- `R CMD check` is outside this audit. It passed earlier the same evening on the same code.
- The label finding was not reproduced on screen in jamovi 28.19. See issue 1 for the evidence.

**Audit only.** No source file was changed.

---

## Per-Function Sections

### agreement

**Status:** ✅ READY
**Files:** [`R/agreement.b.R`](../../R/agreement.b.R) · [`jamovi/agreement.a.yaml`](../../jamovi/agreement.a.yaml) · [`jamovi/agreement.u.yaml`](../../jamovi/agreement.u.yaml) · [`jamovi/agreement.r.yaml`](../../jamovi/agreement.r.yaml) · [`jamovi/js/agreement.events.js`](../../jamovi/js/agreement.events.js)
**Metrics:** 17,941 lines · `.run()` 1,651 lines · 160 options · 121 result items

- **Security:** no findings. Hostile labels did not reach notices, notes or HTML unescaped, and the generated R syntax parsed.
- **jmvcore migration:** none needed.
- **Integration:** no dead options and no unfilled results; 8 plots checked, none goes stale.
- **Notices:** Empty and partial selections stay quiet. With 3, 8, all-missing or constant ratings, the sub-analyses that cannot run say why.
- **Statistical correctness:** NOT EVALUATED here; see the release review.
- **Clinical readiness:** READY, on the evidence of the release review.
- **Architecture:** `.run()` is long (1,651 lines). Optional refactor.

**Findings**

- **[label display, LOW]** **Fixed after this audit, 2026-12-23** (issue 1). User labels reach 17 tables without `.rocLabel()`: `ratingCombinationsTable`, `contingencyTable`, `categoryDistributionTable`, `pathologistTable`, `boundaryTable`, `allPairsKappaTable`, `itemModalAgreementTable`, `confusionMatrixTable`, `perClassMetricsTable`, `specificAgreementTable`, `levelInfoTable`, `loaDetailTable`, `raterClusterTable`, `linCCCTable`, `tdiTable`, `clusterSpecificTable`, `subgroupAgreementTable`. See cross-cutting issue 1.
- **[i18n, LOW]** 18 plot strings are fixed English: Bland-Altman plot ([`R/agreement.b.R:998`](../../R/agreement.b.R#L998) to 1015), rater profile axes ([`R/agreement.b.R:5822`](../../R/agreement.b.R#L5822), 5840, 5860) and the subgroup forest plot ([`R/agreement.b.R:5993`](../../R/agreement.b.R#L5993)).
- **[i18n, LOW]** Method names in table cells are fixed English: Finn ([`R/agreement.b.R:1955`](../../R/agreement.b.R#L1955)), Spearman ([`R/agreement.b.R:2827`](../../R/agreement.b.R#L2827), 2829), Pearson ([`R/agreement.b.R:3150`](../../R/agreement.b.R#L3150)) and the six ICC models ([`R/agreement.b.R:11025`](../../R/agreement.b.R#L11025)).

### cotest

**Status:** ✅ READY
**Files:** [`R/cotest.b.R`](../../R/cotest.b.R) · [`jamovi/cotest.a.yaml`](../../jamovi/cotest.a.yaml) · [`jamovi/cotest.u.yaml`](../../jamovi/cotest.u.yaml) · [`jamovi/cotest.r.yaml`](../../jamovi/cotest.r.yaml) · [`jamovi/js/cotest.events.js`](../../jamovi/js/cotest.events.js)
**Metrics:** 1,454 lines · `.run()` 299 lines · 14 options · 7 result items

- **Security:** no findings. The generated R syntax parsed.
- **jmvcore migration:** none needed.
- **Integration:** no dead options and no unfilled results; 1 plots checked, none goes stale.
- **Notices:** native notices; invalid input is rejected with a message (option-effect run).
- **Statistical correctness:** NOT EVALUATED here; see the release review.
- **Clinical readiness:** READY, on the evidence of the release review.

**Findings**

None.

### decision

**Status:** ✅ READY
**Files:** [`R/decision.b.R`](../../R/decision.b.R) · [`jamovi/decision.a.yaml`](../../jamovi/decision.a.yaml) · [`jamovi/decision.u.yaml`](../../jamovi/decision.u.yaml) · [`jamovi/decision.r.yaml`](../../jamovi/decision.r.yaml)
**Metrics:** 3,309 lines · `.run()` 1,141 lines · 29 options · 27 result items

- **Security:** no findings. Hostile labels did not reach notices, notes or HTML unescaped, and the generated R syntax parsed.
- **jmvcore migration:** none needed.
- **Integration:** no dead options and no unfilled results; 1 plots checked, none goes stale.
- **Notices:** Partial selection asks for the missing level. Fewer than 4 cases, or an empty class, stops with a reason.
- **Statistical correctness:** NOT EVALUATED here; see the release review.
- **Clinical readiness:** READY, on the evidence of the release review.
- **Architecture:** `.run()` is long (1,141 lines). Optional refactor.

**Findings**

None.

### decisioncalculator

**Status:** ✅ READY
**Files:** [`R/decisioncalculator.b.R`](../../R/decisioncalculator.b.R) · [`jamovi/decisioncalculator.a.yaml`](../../jamovi/decisioncalculator.a.yaml) · [`jamovi/decisioncalculator.u.yaml`](../../jamovi/decisioncalculator.u.yaml) · [`jamovi/decisioncalculator.r.yaml`](../../jamovi/decisioncalculator.r.yaml)
**Metrics:** 1,849 lines · `.run()` 1,279 lines · 28 options · 15 result items

- **Security:** no findings. The generated R syntax parsed.
- **jmvcore migration:** none needed.
- **Integration:** no dead options and no unfilled results; 1 plots checked, none goes stale.
- **Notices:** native notices; invalid input is rejected with a message (option-effect run).
- **Statistical correctness:** NOT EVALUATED here; see the release review.
- **Clinical readiness:** READY, on the evidence of the release review.
- **Architecture:** `.run()` is long (1,279 lines). Optional refactor.

**Findings**

None.

### decisioncombine

**Status:** ✅ READY
**Files:** [`R/decisioncombine.b.R`](../../R/decisioncombine.b.R) · [`jamovi/decisioncombine.a.yaml`](../../jamovi/decisioncombine.a.yaml) · [`jamovi/decisioncombine.u.yaml`](../../jamovi/decisioncombine.u.yaml) · [`jamovi/decisioncombine.r.yaml`](../../jamovi/decisioncombine.r.yaml)
**Metrics:** 3,956 lines · `.run()` 99 lines · 24 options · 24 result items

- **Security:** no findings. Hostile labels did not reach notices, notes or HTML unescaped, and the generated R syntax parsed.
- **jmvcore migration:** none needed.
- **Integration:** no dead options and no unfilled results; 4 plots checked, none goes stale.
- **Notices:** Partial selection asks for the missing level. Too few or no complete cases stops with a reason; a test with no positive results is named.
- **Statistical correctness:** NOT EVALUATED here; see the release review.
- **Clinical readiness:** READY, on the evidence of the release review.

**Findings**

None.

### decisioncompare

**Status:** ✅ READY
**Files:** [`R/decisioncompare.b.R`](../../R/decisioncompare.b.R) · [`jamovi/decisioncompare.a.yaml`](../../jamovi/decisioncompare.a.yaml) · [`jamovi/decisioncompare.u.yaml`](../../jamovi/decisioncompare.u.yaml) · [`jamovi/decisioncompare.r.yaml`](../../jamovi/decisioncompare.r.yaml)
**Metrics:** 4,498 lines · `.run()` 193 lines · 41 options · 33 result items

- **Security:** no findings. Hostile labels did not reach notices, notes or HTML unescaped, and the generated R syntax parsed.
- **jmvcore migration:** none needed.
- **Integration:** no dead options and no unfilled results; 3 plots checked, none goes stale.
- **Notices:** Partial selection stays quiet. A test with no usable cases stops the run and is named in a notice.
- **Statistical correctness:** NOT EVALUATED here; see the release review.
- **Clinical readiness:** READY, on the evidence of the release review.

**Findings**

- **[label display, LOW]** **Fixed after this audit, 2026-12-23** (issue 1). Test names reach `comparisonTable`, `opaTable`, `mcnemarTable` and `diffTable` without `.rocLabel()` ([`R/decisioncompare.b.R:1829`](../../R/decisioncompare.b.R#L1829), [`R/decisioncompare.b.R:2007`](../../R/decisioncompare.b.R#L2007), [`R/decisioncompare.b.R:2634`](../../R/decisioncompare.b.R#L2634), [`R/decisioncompare.b.R:2967`](../../R/decisioncompare.b.R#L2967)). The same file already uses the helper at [`R/decisioncompare.b.R:1278`](../../R/decisioncompare.b.R#L1278).

### decisioncurve

**Status:** ✅ READY
**Files:** [`R/decisioncurve.b.R`](../../R/decisioncurve.b.R) · [`jamovi/decisioncurve.a.yaml`](../../jamovi/decisioncurve.a.yaml) · [`jamovi/decisioncurve.u.yaml`](../../jamovi/decisioncurve.u.yaml) · [`jamovi/decisioncurve.r.yaml`](../../jamovi/decisioncurve.r.yaml)
**Metrics:** 3,565 lines · `.run()` 887 lines · 43 options · 17 result items

- **Security:** no findings. Hostile labels did not reach notices, notes or HTML unescaped, and the generated R syntax parsed.
- **jmvcore migration:** none needed.
- **Integration:** no dead options and no unfilled results; 5 plots checked, none goes stale.
- **Notices:** Partial selection stays quiet. Fewer than 10 complete cases, or a one-level outcome, stops with a reason.
- **Statistical correctness:** NOT EVALUATED here; see the release review.
- **Clinical readiness:** READY, on the evidence of the release review.
- **Architecture:** `.run()` is long (887 lines). Optional refactor.

**Findings**

None.

### enhancedROC

**Status:** ✅ READY
**Files:** [`R/enhancedROC.b.R`](../../R/enhancedROC.b.R) · [`jamovi/enhancedROC.a.yaml`](../../jamovi/enhancedROC.a.yaml) · [`jamovi/enhancedROC.u.yaml`](../../jamovi/enhancedROC.u.yaml) · [`jamovi/enhancedROC.r.yaml`](../../jamovi/enhancedROC.r.yaml)
**Metrics:** 6,987 lines · `.run()` 479 lines · 90 options · 43 result items

- **Security:** no findings. Hostile labels did not reach notices, notes or HTML unescaped, and the generated R syntax parsed.
- **jmvcore migration:** none needed.
- **Integration:** no dead options and no unfilled results; 12 plots checked, none goes stale.
- **Notices:** Partial selection lists what is missing. Too few cases, or a one-level outcome, stops with a reason; a constant predictor is named.
- **Statistical correctness:** NOT EVALUATED here; see the release review.
- **Clinical readiness:** READY, on the evidence of the release review.
- **Architecture:** `.run()` is long (479 lines). Optional refactor.

**Findings**

None.

### kappaSizeCI

**Status:** ✅ READY
**Files:** [`R/kappaSizeCI.b.R`](../../R/kappaSizeCI.b.R) · [`jamovi/kappaSizeCI.a.yaml`](../../jamovi/kappaSizeCI.a.yaml) · [`jamovi/kappaSizeCI.u.yaml`](../../jamovi/kappaSizeCI.u.yaml) · [`jamovi/kappaSizeCI.r.yaml`](../../jamovi/kappaSizeCI.r.yaml) · [`jamovi/js/kappaSizeCI.events.js`](../../jamovi/js/kappaSizeCI.events.js)
**Metrics:** 1,249 lines · `.run()` 138 lines · 9 options · 4 result items

- **Security:** no findings. The generated R syntax parsed.
- **jmvcore migration:** none needed.
- **Integration:** no dead options and no unfilled results; no plots.
- **Notices:** native notices; invalid input is rejected with a message (option-effect run).
- **Statistical correctness:** NOT EVALUATED here; see the release review.
- **Clinical readiness:** READY, on the evidence of the release review.

**Findings**

None.

### kappaSizeFixedN

**Status:** ✅ READY
**Files:** [`R/kappaSizeFixedN.b.R`](../../R/kappaSizeFixedN.b.R) · [`jamovi/kappaSizeFixedN.a.yaml`](../../jamovi/kappaSizeFixedN.a.yaml) · [`jamovi/kappaSizeFixedN.u.yaml`](../../jamovi/kappaSizeFixedN.u.yaml) · [`jamovi/kappaSizeFixedN.r.yaml`](../../jamovi/kappaSizeFixedN.r.yaml) · [`jamovi/js/kappaSizeFixedN.events.js`](../../jamovi/js/kappaSizeFixedN.events.js)
**Metrics:** 834 lines · `.run()` 198 lines · 7 options · 4 result items

- **Security:** no findings. The generated R syntax parsed.
- **jmvcore migration:** none needed.
- **Integration:** no dead options and no unfilled results; no plots.
- **Notices:** native notices; invalid input is rejected with a message (option-effect run).
- **Statistical correctness:** NOT EVALUATED here; see the release review.
- **Clinical readiness:** READY, on the evidence of the release review.

**Findings**

None.

### kappaSizePower

**Status:** ✅ READY
**Files:** [`R/kappaSizePower.b.R`](../../R/kappaSizePower.b.R) · [`jamovi/kappaSizePower.a.yaml`](../../jamovi/kappaSizePower.a.yaml) · [`jamovi/kappaSizePower.u.yaml`](../../jamovi/kappaSizePower.u.yaml) · [`jamovi/kappaSizePower.r.yaml`](../../jamovi/kappaSizePower.r.yaml) · [`jamovi/js/kappaSizePower.events.js`](../../jamovi/js/kappaSizePower.events.js)
**Metrics:** 736 lines · `.run()` 291 lines · 6 options · 4 result items

- **Security:** no findings. The generated R syntax parsed.
- **jmvcore migration:** none needed.
- **Integration:** no dead options and no unfilled results; no plots.
- **Notices:** native notices; invalid input is rejected with a message (option-effect run).
- **Statistical correctness:** NOT EVALUATED here; see the release review.
- **Clinical readiness:** READY, on the evidence of the release review.

**Findings**

None.

### lassologistic

**Status:** ✅ READY
**Files:** [`R/lassologistic.b.R`](../../R/lassologistic.b.R) · [`jamovi/lassologistic.a.yaml`](../../jamovi/lassologistic.a.yaml) · [`jamovi/lassologistic.u.yaml`](../../jamovi/lassologistic.u.yaml) · [`jamovi/lassologistic.r.yaml`](../../jamovi/lassologistic.r.yaml)
**Metrics:** 3,251 lines · `.run()` 245 lines · 29 options · 20 result items

- **Security:** no findings. Hostile labels did not reach notices, notes or HTML unescaped, and the generated R syntax parsed.
- **jmvcore migration:** none needed.
- **Integration:** no dead options and no unfilled results; 3 plots checked, none goes stale.
- **Notices:** Partial selection stays quiet. Too few cases, or a one-level outcome, stops with a reason; an empty model is explained.
- **Statistical correctness:** NOT EVALUATED here; see the release review.
- **Clinical readiness:** READY, on the evidence of the release review.

**Findings**

- **[i18n, LOW]** An internal `stop()` at [`R/lassologistic.b.R:839`](../../R/lassologistic.b.R#L839) is untranslated. It is guarded before the call and caught by the bootstrap.

### nogoldstandard

**Status:** ✅ READY
**Files:** [`R/nogoldstandard.b.R`](../../R/nogoldstandard.b.R) · [`jamovi/nogoldstandard.a.yaml`](../../jamovi/nogoldstandard.a.yaml) · [`jamovi/nogoldstandard.u.yaml`](../../jamovi/nogoldstandard.u.yaml) · [`jamovi/nogoldstandard.r.yaml`](../../jamovi/nogoldstandard.r.yaml)
**Metrics:** 2,600 lines · `.run()` 360 lines · 19 options · 11 result items

- **Security:** no findings. Hostile labels did not reach notices, notes or HTML unescaped, and the generated R syntax parsed.
- **jmvcore migration:** none needed.
- **Integration:** no dead options and no unfilled results; 1 plots checked, none goes stale.
- **Notices:** Partial selection asks for the missing level. No complete cases, or a constant test, stops with a reason.
- **Statistical correctness:** NOT EVALUATED here; see the release review.
- **Clinical readiness:** READY, on the evidence of the release review.

**Findings**

None.

### psychopdaROC

**Status:** ✅ READY
**Files:** [`R/psychopdaROC.b.R`](../../R/psychopdaROC.b.R) · [`jamovi/psychopdaROC.a.yaml`](../../jamovi/psychopdaROC.a.yaml) · [`jamovi/psychopdaROC.u.yaml`](../../jamovi/psychopdaROC.u.yaml) · [`jamovi/psychopdaROC.r.yaml`](../../jamovi/psychopdaROC.r.yaml)
**Metrics:** 7,119 lines · `.run()` 1,908 lines · 84 options · 36 result items

- **Security:** no findings. Hostile labels did not reach notices, notes or HTML unescaped, and the generated R syntax parsed.
- **jmvcore migration:** none needed.
- **Integration:** no dead options and no unfilled results; 14 plots checked, none goes stale.
- **Notices:** Partial selection stays quiet. Too few cases per class stops with a reason that names the marker.
- **Statistical correctness:** NOT EVALUATED here; see the release review.
- **Clinical readiness:** READY, on the evidence of the release review.
- **Architecture:** `.run()` is long (1,908 lines). Optional refactor.

**Findings**

- **[label display, LOW]** **Fixed after this audit, 2026-12-23** (issue 1). Marker names reach item titles unprotected: `title: $key` ([`jamovi/psychopdaROC.r.yaml:113`](../../jamovi/psychopdaROC.r.yaml#L113), 173, 545, 577, 613) and the plot titles set at [`R/psychopdaROC.b.R:3156`](../../R/psychopdaROC.b.R#L3156), 3210, 3220, 3232, 3245, 3323 and 4012.
- **[i18n, LOW]** Seven strings are fixed English: titles at [`R/psychopdaROC.b.R:3210`](../../R/psychopdaROC.b.R#L3210), [`R/psychopdaROC.b.R:3245`](../../R/psychopdaROC.b.R#L3245), [`R/psychopdaROC.b.R:4012`](../../R/psychopdaROC.b.R#L4012) and [`R/psychopdaROC.b.R:4029`](../../R/psychopdaROC.b.R#L4029); plot text at [`R/psychopdaROC.b.R:4644`](../../R/psychopdaROC.b.R#L4644), [`R/psychopdaROC.b.R:4983`](../../R/psychopdaROC.b.R#L4983) and [`R/psychopdaROC.b.R:5037`](../../R/psychopdaROC.b.R#L5037).
- **[schema, INFO]** `correlationROCs` and `heterogeneityTest` are hidden, documented as inactive, and kept only so older files open.

### sequentialtests

**Status:** ✅ READY
**Files:** [`R/sequentialtests.b.R`](../../R/sequentialtests.b.R) · [`jamovi/sequentialtests.a.yaml`](../../jamovi/sequentialtests.a.yaml) · [`jamovi/sequentialtests.u.yaml`](../../jamovi/sequentialtests.u.yaml) · [`jamovi/sequentialtests.r.yaml`](../../jamovi/sequentialtests.r.yaml) · [`jamovi/js/sequentialtests.events.js`](../../jamovi/js/sequentialtests.events.js)
**Metrics:** 1,980 lines · `.run()` 1,080 lines · 15 options · 13 result items

- **Security:** no findings. The generated R syntax parsed.
- **jmvcore migration:** none needed.
- **Integration:** no dead options and no unfilled results; 5 plots checked, none goes stale.
- **Notices:** native notices; invalid input is rejected with a message (option-effect run).
- **Statistical correctness:** NOT EVALUATED here; see the release review.
- **Clinical readiness:** READY, on the evidence of the release review.
- **Architecture:** `.run()` is long (1,080 lines). Optional refactor.

**Findings**

None.

---

## Cross-Cutting Issues

### 1. Labels containing `<` can disappear (LOW, 3 functions)

**Affected:** `agreement`, `decisioncompare`, `psychopdaROC`

jamovi reads table cells, column titles and item titles as HTML and keeps only `em`, `i`, `sub` and
`sup`. This is safe, because no script can run. But a label whose `<` is followed by a letter is read as
a tag, so `<LOD` or `<Negative>` shows blank. Labels such as `<1%` or `<5 mm` are not affected.

**Evidence:** the hostile-label run found the raw text in the tables and titles listed above. The tag
list and the title handling were confirmed in the jamovi 28.19 client code. The blank display itself was
measured on the 28.3 client, not repeated on 28.19.

**Existing safe pattern:** `.rocLabel(x, note = FALSE)` at [`R/utils.R:318`](../../R/utils.R#L318), used by
the other analyses. Apply it only where the label is displayed, never to a value used for matching.
For the `$key` titles, set the title in R.

**Correction, 2026-12-23:** `.safeResultLabels()` in `R/utils.R` applies `.rocLabel()` to every item title,
column title and text cell when `.run()` ends, in all three analyses. Labels stay unchanged while the
analysis computes with them. The hostile-label run now finds no raw label. Regression tests are in
`tests/testthat/test-meddecide-release-1-2-0-review-2.R`.

### 2. Fixed English text in plots and method names (LOW, 2 functions)

**Affected:** `agreement`, `psychopdaROC`

These strings are not wrapped in `.()`, so they stay English in a Turkish session even after the catalog
is complete. `release_gate.py` reports 0 for untranslated prose because it does not look at plot labels,
`setTitle(paste(...))` or short method names.

### 3. Untranslated catalog entries (LOW, module-wide)

1,471 of 8,106 entries are empty in `jamovi/i18n/tr.po`, mostly guide panels in `agreement`. They fall back
to English. There are no fuzzy entries and no placeholder mismatches.

### 4. Long `.run()` methods (LOW, 7 functions)

`psychopdaROC` 1,908 · `agreement` 1,651 · `decisioncalculator` 1,279 · `decision` 1,141 ·
`sequentialtests` 1,080 · `decisioncurve` 887 · `enhancedROC` 479 lines. Do not refactor these just before a release.

---

## Remediation Playbook

**Before release:** nothing is required.

**Next version**

- Issue 1: done.
- Issues 2 and 3: `/prepare-translation agreement`, `/prepare-translation psychopdaROC`

Make changes in the umbrella repository and regenerate meddecide; edits made here are overwritten.

---

## Appendix: Guides Referenced

The skill's condensed checklists were used: `security-patterns.md`, `jmvcore-migration.md`,
`integration-checks.md`, `notices-checklist.md` and `code-review-checks.md`.

*Generated by the `audit-module` skill.*
