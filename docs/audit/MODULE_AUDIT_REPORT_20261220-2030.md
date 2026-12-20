# Module Audit Report — meddecide 1.2.0

**Audited:** 2026-12-20 20:30
**Module root:** `/Users/serdarbalci/Documents/GitHub/meddecide` (`HEAD f730c4d` + 13 local working-tree entries; `0` source diffs vs. umbrella `ClinicoPathJamoviModule`)
**Metadata:** `DESCRIPTION` `Version: 1.2.0`, `Date: 2026-12-20` · `jamovi/0000.yaml` `version: 1.2.0`, `minApp: '2.7.27'`, `date: '2026-12-05'`
**Profile:** `standard`
**Functions:** 15 (15 shipped, 0 unshipped) · READY 15 · NEEDS WORK 0 · PLACEHOLDER 0 · MISSING 0 · ORPHANED 0
**Security findings:** HIGH 0 · MEDIUM 0 · LOW 1
**Skill:** audit-module v0.1.0

---

## Executive Dashboard

| Function | Status | HIGH-Sec | MEDIUM-Sec | Integration | Notices | i18n | Readiness |
|---|:---:|:---:|:---:|:---:|:---:|:---:|---|
| agreement | ✅ | 0 | 0 | ✅ | ✅ | ⚠ | READY |
| cotest | ✅ | 0 | 0 | ✅ | ✅ | ⚠ | READY |
| decision | ✅ | 0 | 0 | ✅ | ✅ | ⚠ | READY |
| decisioncalculator | ✅ | 0 | 0 | ✅ | ✅ | ⚠ | READY |
| decisioncombine | ✅ | 0 | 0 | ✅ | ✅ | ⚠ | READY |
| decisioncompare | ✅ | 0 | 0 | ✅ | ✅ | ⚠ | READY |
| decisioncurve | ✅ | 0 | 0 | ✅ | ✅ | ⚠ | READY |
| enhancedROC | ✅ | 0 | 0 | ✅ | ✅ | ⚠ | READY |
| kappaSizeCI | ✅ | 0 | 0 | ✅ | ✅ | ⚠ | READY |
| kappaSizeFixedN | ✅ | 0 | 0 | ✅ | ✅ | ⚠ | READY |
| kappaSizePower | ✅ | 0 | 0 | ✅ | ✅ | ⚠ | READY |
| lassologistic | ✅ | 0 | 0 | ✅ | ✅ | ⚠ | READY |
| nogoldstandard | ✅ | 0 | 0 | ✅ | ✅ | ⚠ | READY |
| psychopdaROC | ✅ | 0 | 0 | ✅ | ✅ | ⚠ | READY |
| sequentialtests | ✅ | 0 | 0 | ✅ | ✅ | ⚠ | READY |

*Notes:* All 15 analyses are in production `menuGroup`s (12 `meddecide` + 3 `Power #meddecide`). i18n is marked `⚠` (`PARTIAL`) at the module catalog level because `jamovi/i18n/tr.po` currently has `6,611 / 8,095` (`81.7%`) entries translated and `1,484` empty `msgstr ""` entries (clean English fallback; `0` missing `.()` keys, `0` format errors, `0` fuzzy entries).

### Module-Wide Release Gates (Shipped vs. Unshipped)

| Gate | Shipped (n = 15) | Unshipped (n = 0) | Status |
|---|---:|---:|---|
| `DESCRIPTION` `Version` >= 1.0.0 (`1.2.0`) | 0 failing | 0 | PASS |
| Umbrella ↔ sibling source drift (60 analysis files + helpers) | 0 diffs | 0 | PASS |
| Citations (`jamovi/00refs.yaml`: 140 defined, 140 cited) | 0 dangling / mis-cased / incomplete / crash years | 0 | PASS |
| `clearWith` completeness & dangling entries | 0 gaps / dangling | 0 | PASS |
| `type: Output` wired to same-name option (4 analyses) | 0 unwired | 0 | PASS |
| Duplicate control names in `.u.yaml` (15 files) | 0 duplicates | 0 | PASS |
| Action-verb / Title-Case control label deviations | 0 off-convention | 0 | PASS |
| Named HTML symbol entities in R output | 0 sites | 0 | PASS |
| `Imports` unused (30 checked) / dead `Remotes` | 0 unused / 0 dead | 0 | PASS |
| Undeclared `requireNamespace()` deps (12 guarded pkgs) | 0 undeclared | 0 | PASS |
| Orphaned non-analysis helper R files (18 files) | 0 orphaned | 0 | PASS |
| Unguarded `image$state` reads (`check_state_guards.py`) | 0 unguarded | 0 | PASS |
| Dark-theme HTML safety (`theme_safe_html.py`) | 0 pale bg / 0 chips | 0 | PASS |
| Notice channels (15/15 native `jmvcore::Notice`) | 0 dual-channel / 0 bare prefixes | 0 | PASS |
| Non-ASCII chars across 65 R files | 0 sites | 0 | PASS |
| `release_gate.py --root` | 0 blocking, 0 advisory | 0 | PASS |
| `submodule_smoke.R` (1,902 functions scanned) | 0 findings | 0 | PASS |
| `check_test_namespaces.R` (54 R test files) | 0 foreign umbrella resolutions | 0 | PASS |
| Turkish i18n catalog (`jamovi/i18n/tr.po`, `inst/i18n/tr.json`) | 1,484 empty `msgstr` (0 errors / 0 drift / 0 fuzzy) | 0 | PARTIAL |

**Top cross-cutting issues:**

1. **i18n translation backlog (15 functions, LOW):** `1,484 / 8,095` entries in `jamovi/i18n/tr.po` are empty `msgstr ""` (clean fallback to English; zero missing keys, zero format-specifier mismatches, zero fuzzy markers).
2. **Long `.run()` methods (7 functions > 400 lines, LOW):** `psychopdaROC` (1,895), `agreement` (1,648), `decisioncalculator` (1,279), `decision` (1,141), `sequentialtests` (1,080), `decisioncurve` (883), and `enhancedROC` (479).
3. **Generated `jamovi/0000.yaml` header date (module metadata, INFO):** Top-level `date: '2026-12-05'` lags `DESCRIPTION` `Date: 2026-12-20` because `jmvtools::prepare()` does not overwrite it automatically (not hand-edited per repo policy).
4. **Defensive scalar `!is.null()` filter (1 function, LOW):** `[I-LOW]` [`R/decisioncompare.b.R:1362`](R/decisioncompare.b.R#L1362).
5. **Internal untranslated `stop()` string (1 function, LOW):** [`R/lassologistic.b.R:839`](R/lassologistic.b.R#L839) inside `.stratifiedFolds()` (guarded upstream and caught in bootstrap `tryCatch`).

---

## Methodology

**Profile:** `standard`

**Checks run:**

- [x] Function discovery from `jamovi/0000.yaml` + filesystem (`scripts/discover-functions.sh`, `scripts/parse-check.sh`, `scripts/count-metrics.sh`)
- [x] Umbrella ↔ sibling byte-identity diff (60 analysis files + shared helpers)
- [x] Security pattern scan (catalog A–I across all 15 `.b.R`, 18 helper `.R`, and 6 `jamovi/js/*.events.js` files) — see `references/security-patterns.md`
- [x] jmvcore migration scan (6 groups: `formula`, `na`, `numeric`, `error`, `term`, `source`) — see `references/jmvcore-migration.md`
- [x] Integration audit (9 checks + `clearWith` + `00refs.yaml` + companion static validators) — see `references/integration-checks.md`
- [x] Notices coverage audit (native `jmvcore::Notice` channels, severity ordering, plain-text sanitization) — see `references/notices-checklist.md`
- [x] Code review checklist (8 areas including UI label conventions, dark-theme HTML safety, i18n catalog & format specifiers) — see `references/code-review-checks.md`
- [x] Companion module gates (`release_gate.py`, `submodule_smoke.R`, `check_test_namespaces.R`, `check_output_items_wired.py`, `check_uyaml_duplicate_names.py`, `check_refs_years.py`, `check_state_guards.py`, `theme_safe_html.py`)

**Checks skipped:**

- External documentation comparison (CRAN/GitHub) — run `/check-function-full <name>` per function if needed
- Deep R6/vignette cross-reference pass — not requested (`--profile standard`)
- R CMD check, `devtools::document()`, `jmvtools::prepare()` — out of scope for audit-only skill

**Audit-only.** No source files under `R/`, `jamovi/`, or package root were modified.

---

## Per-Function Sections

### agreement

**Status:** READY
**Files:** [`R/agreement.b.R`](R/agreement.b.R) · [`jamovi/agreement.a.yaml`](jamovi/agreement.a.yaml) · [`jamovi/agreement.u.yaml`](jamovi/agreement.u.yaml) · [`jamovi/agreement.r.yaml`](jamovi/agreement.r.yaml) · [`jamovi/js/agreement.events.js`](jamovi/js/agreement.events.js)
**Metrics:** .b.R LOC 17,885 (13,030 non-blank) · `.run()` 1,648 · options 160 · outputs 121 · JS LOC 100 (87 non-blank) · helpers 1 (`agreement-latent.R`)

#### Security
*No findings in profile `standard`.* (`agreement.events.js`: 0 security hits, 0 dead `ui.<opt>` bindings; HTML escaping present; `0` non-ASCII chars.)

#### jmvcore migration
- **[numeric / informational]** [`R/agreement.b.R:1849`](R/agreement.b.R#L1849) — `as.numeric(as.factor(x))` intentionally encodes unordered character ratings as `1..k` for Finn's `r`; leave as-is unless jamovi value attributes should be preserved.
- **[na / skip]** `stats::na.omit()` / `na.omit()` sites operate on plain numeric/cluster vectors (not data frames carrying jamovi attributes).

#### Integration
**Arguments declared:** 160 · **used in logic:** 160 · **dead:** 0
**Outputs declared:** 121 · **populated:** 121 · **unpopulated:** 0

#### Notices coverage
| Trigger | Type | Present? | Quantified? | Notes |
|---|---|:---:|:---:|---|
| Missing required / invalid inputs | ERROR | Yes | Yes | Uses `jmvcore::reject()` |
| Sub-analysis failures / caveats | WARNING | Yes | Yes | Direct `jmvcore::Notice$new()` (no dual channel) |

#### Code review
- **Overall quality:** 4/5 stars
- **Architecture:** Long `.run()` (1,648 lines); consider incremental helper extraction
- **Mathematical/statistical correctness:** NOT_EVALUATED (deep review performed separately in 1.2.0 release review)
- **Clinical readiness:** READY
- **i18n coverage:** PARTIAL (catalog-level untranslated Turkish entries)

#### Recommended remediation
- `/prepare-translation agreement` (backlog translation coverage)
- Optional refactor: split `.run()` helper blocks

---

### cotest

**Status:** READY
**Files:** [`R/cotest.b.R`](R/cotest.b.R) · [`jamovi/cotest.a.yaml`](jamovi/cotest.a.yaml) · [`jamovi/cotest.u.yaml`](jamovi/cotest.u.yaml) · [`jamovi/cotest.r.yaml`](jamovi/cotest.r.yaml) · [`jamovi/js/cotest.events.js`](jamovi/js/cotest.events.js)
**Metrics:** .b.R LOC 1,454 (978 non-blank) · `.run()` 299 · options 15 · outputs 7 · JS LOC 159 (143 non-blank) · helpers 0

#### Security
*No findings in profile `standard`.* (Scanner match at line 69 is literal HTML prose `"viral load"`, not `load()`. `cotest.events.js`: 0 hits, 0 dead `ui.<opt>` bindings.)

#### jmvcore migration
*No migration opportunities found.*

#### Integration
**Arguments declared:** 15 · **used in logic:** 15 · **dead:** 0
**Outputs declared:** 7 · **populated:** 7 · **unpopulated:** 0

#### Notices coverage
| Trigger | Type | Present? | Quantified? | Notes |
|---|---|:---:|:---:|---|
| Invalid inputs | ERROR | Yes | Yes | Uses `jmvcore::reject()` |
| Method / dependence advisories | WARNING/INFO | Yes | Yes | Via `.renderNativeNotices()` |

#### Code review
- **Overall quality:** 5/5 stars
- **Architecture:** OK
- **Mathematical/statistical correctness:** NOT_EVALUATED
- **Clinical readiness:** READY
- **i18n coverage:** PARTIAL

#### Recommended remediation
- `/prepare-translation cotest` (catalog backlog only)

---

### decision

**Status:** READY
**Files:** [`R/decision.b.R`](R/decision.b.R) · [`jamovi/decision.a.yaml`](jamovi/decision.a.yaml) · [`jamovi/decision.u.yaml`](jamovi/decision.u.yaml) · [`jamovi/decision.r.yaml`](jamovi/decision.r.yaml)
**Metrics:** .b.R LOC 3,309 (2,175 non-blank) · `.run()` 1,141 · options 29 · outputs 27 · JS LOC 0 · helpers 0

#### Security
*No findings in profile `standard`.* (HTML escaping present; 0 non-ASCII chars.)

#### jmvcore migration
*No migration opportunities found.* (`stop(e)` calls at lines 2587 and 2769 only rethrow internal restart signals.)

#### Integration
**Arguments declared:** 29 · **used in logic:** 29 · **dead:** 0
**Outputs declared:** 27 · **populated:** 27 · **unpopulated:** 0 (`referenceDefinition` populated in [`R/utils-diagnostic-comparator.R:75`](R/utils-diagnostic-comparator.R#L75))

#### Notices coverage
| Trigger | Type | Present? | Quantified? | Notes |
|---|---|:---:|:---:|---|
| Validation / invalid inputs | ERROR | Yes | Yes | Via `.renderNativeNotices()` |
| Extreme prevalence / sparse cells | STRONG_WARNING/WARNING | Yes | Yes | Native banners |
| Summary / completion | INFO | Yes | Yes | Native banners |

#### Code review
- **Overall quality:** 4/5 stars
- **Architecture:** Long `.run()` (1,141 lines)
- **Mathematical/statistical correctness:** NOT_EVALUATED
- **Clinical readiness:** READY
- **i18n coverage:** PARTIAL

#### Recommended remediation
- `/prepare-translation decision` (catalog backlog only)

---

### decisioncalculator

**Status:** READY
**Files:** [`R/decisioncalculator.b.R`](R/decisioncalculator.b.R) · [`jamovi/decisioncalculator.a.yaml`](jamovi/decisioncalculator.a.yaml) · [`jamovi/decisioncalculator.u.yaml`](jamovi/decisioncalculator.u.yaml) · [`jamovi/decisioncalculator.r.yaml`](jamovi/decisioncalculator.r.yaml)
**Metrics:** .b.R LOC 1,849 (1,330 non-blank) · `.run()` 1,279 · options 29 · outputs 15 · JS LOC 0 · helpers 0

#### Security
*No findings in profile `standard`.* (Free-text options `cutoff1`, `cutoff2`, and `analysisUnit` are routed through `private$.richText()` before table/HTML rendering; `prevalenceScenarios` is parsed numerically via `.dvNumbers()`.)

#### jmvcore migration
*No migration opportunities found.*

#### Integration
**Arguments declared:** 29 · **used in logic:** 29 · **dead:** 0
**Outputs declared:** 15 · **populated:** 15 · **unpopulated:** 0

#### Notices coverage
| Trigger | Type | Present? | Quantified? | Notes |
|---|---|:---:|:---:|---|
| Invalid frequencies / inputs | ERROR | Yes | Yes | Via `.renderNativeNotices()` |
| Extreme prevalence / assumptions | STRONG_WARNING/WARNING | Yes | Yes | Native banners |
| Summary / completion | INFO | Yes | Yes | Native banners |

#### Code review
- **Overall quality:** 4/5 stars
- **Architecture:** Long `.run()` (1,279 lines)
- **Mathematical/statistical correctness:** NOT_EVALUATED
- **Clinical readiness:** READY
- **i18n coverage:** PARTIAL

#### Recommended remediation
- `/prepare-translation decisioncalculator` (catalog backlog only)

---

### decisioncombine

**Status:** READY
**Files:** [`R/decisioncombine.b.R`](R/decisioncombine.b.R) · [`jamovi/decisioncombine.a.yaml`](jamovi/decisioncombine.a.yaml) · [`jamovi/decisioncombine.u.yaml`](jamovi/decisioncombine.u.yaml) · [`jamovi/decisioncombine.r.yaml`](jamovi/decisioncombine.r.yaml)
**Metrics:** .b.R LOC 3,951 (2,699 non-blank) · `.run()` 99 · options 24 · outputs 24 · JS LOC 0 · helpers 0

#### Security
*No findings in profile `standard`.* (Line 3017 `do.call(paste, ...)` uses hardcoded literal `paste`.)

#### jmvcore migration
*No migration opportunities found.* (`stats::na.omit()` calls at lines 756, 1208, 1347 operate on plain `as.character()` vectors.)

#### Integration
**Arguments declared:** 24 · **used in logic:** 24 · **dead:** 0
**Outputs declared:** 24 · **populated:** 24 · **unpopulated:** 0

#### Notices coverage
| Trigger | Type | Present? | Quantified? | Notes |
|---|---|:---:|:---:|---|
| Invalid inputs | ERROR | Yes | Yes | Via `.renderNativeNotices()` |
| Sparse cells / continuity correction | STRONG_WARNING/WARNING | Yes | Yes | Verified visually on refreshed `.omv` |
| Summary / completion | INFO | Yes | Yes | Native banners |

#### Code review
- **Overall quality:** 5/5 stars
- **Architecture:** OK (modular 99-line `.run()`)
- **Mathematical/statistical correctness:** NOT_EVALUATED
- **Clinical readiness:** READY
- **i18n coverage:** PARTIAL

#### Recommended remediation
- `/prepare-translation decisioncombine` (catalog backlog only)

---

### decisioncompare

**Status:** READY
**Files:** [`R/decisioncompare.b.R`](R/decisioncompare.b.R) · [`jamovi/decisioncompare.a.yaml`](jamovi/decisioncompare.a.yaml) · [`jamovi/decisioncompare.u.yaml`](jamovi/decisioncompare.u.yaml) · [`jamovi/decisioncompare.r.yaml`](jamovi/decisioncompare.r.yaml)
**Metrics:** .b.R LOC 4,466 (3,282 non-blank) · `.run()` 193 · options 41 · outputs 33 · JS LOC 0 · helpers 0

#### Security
- **[I-LOW]** [`R/decisioncompare.b.R:1362`](R/decisioncompare.b.R#L1362) — scalar `!is.null(testVariables)` inside vector indexing expression:
  ```r
  .getTestVariables = function() {
      testVariables <- c(self$options$test1, self$options$test2, self$options$test3)
      testVariables <- testVariables[!is.null(testVariables) & testVariables != ""]
      return(testVariables)
  }
  ```
  Benign in practice because `c()` drops `NULL` entries before indexing, and `testVariables != ""` filters empty strings; checking `if (length(testVariables) == 0L) return(character(0))` before `testVariables[nzchar(testVariables)]` is clearer.

#### jmvcore migration
*No migration opportunities found.* (`stop(jmvcore::.("Validation failed"), call. = FALSE)` lines are internal aborts thrown immediately after an ERROR notice and caught cleanly.)

#### Integration
**Arguments declared:** 41 · **used in logic:** 41 · **dead:** 0
**Outputs declared:** 33 · **populated:** 33 · **unpopulated:** 0 (`referenceDefinition` populated in [`R/utils-diagnostic-comparator.R:75`](R/utils-diagnostic-comparator.R#L75))

#### Notices coverage
| Trigger | Type | Present? | Quantified? | Notes |
|---|---|:---:|:---:|---|
| Validation / invalid inputs | ERROR | Yes | Yes | Via `.renderNativeNotices()` |
| Sparse cells / prevalence warnings | STRONG_WARNING/WARNING | Yes | Yes | Native banners |
| Prevalence source / completion | INFO | Yes | Yes | Verified visually on refreshed `.omv` |

#### Code review
- **Overall quality:** 4.5/5 stars
- **Architecture:** OK (modular 193-line `.run()`)
- **Mathematical/statistical correctness:** NOT_EVALUATED
- **Clinical readiness:** READY
- **i18n coverage:** PARTIAL

#### Recommended remediation
- Minor cleanup at [`R/decisioncompare.b.R:1362`](R/decisioncompare.b.R#L1362) (`nzchar()` filter)
- `/prepare-translation decisioncompare` (catalog backlog only)

---

### decisioncurve

**Status:** READY
**Files:** [`R/decisioncurve.b.R`](R/decisioncurve.b.R) · [`jamovi/decisioncurve.a.yaml`](jamovi/decisioncurve.a.yaml) · [`jamovi/decisioncurve.u.yaml`](jamovi/decisioncurve.u.yaml) · [`jamovi/decisioncurve.r.yaml`](jamovi/decisioncurve.r.yaml)
**Metrics:** .b.R LOC 3,561 (2,387 non-blank) · `.run()` 883 · options 43 · outputs 17 · JS LOC 0 · helpers 0

#### Security
*No findings in profile `standard`.* (`do.call(rbind, ...)` uses hardcoded literal `rbind`; HTML escaping present.)

#### jmvcore migration
*No migration opportunities found.*

#### Integration
**Arguments declared:** 43 · **used in logic:** 43 · **dead:** 0
**Outputs declared:** 17 · **populated:** 17 · **unpopulated:** 0

#### Notices coverage
| Trigger | Type | Present? | Quantified? | Notes |
|---|---|:---:|:---:|---|
| Missing / invalid inputs | ERROR | Yes | Yes | Via `jmvcore::reject()` and `.renderNativeNotices()` |
| Optimism bias / threshold warnings | STRONG_WARNING/WARNING | Yes | Yes | Verified visually on refreshed `.omv` |
| Completion summary | INFO | Yes | Yes | Native banners |

#### Code review
- **Overall quality:** 4/5 stars
- **Architecture:** Long `.run()` (883 lines)
- **Mathematical/statistical correctness:** NOT_EVALUATED
- **Clinical readiness:** READY
- **i18n coverage:** PARTIAL

#### Recommended remediation
- `/prepare-translation decisioncurve` (catalog backlog only)

---

### enhancedROC

**Status:** READY
**Files:** [`R/enhancedROC.b.R`](R/enhancedROC.b.R) · [`jamovi/enhancedROC.a.yaml`](jamovi/enhancedROC.a.yaml) · [`jamovi/enhancedROC.u.yaml`](jamovi/enhancedROC.u.yaml) · [`jamovi/enhancedROC.r.yaml`](jamovi/enhancedROC.r.yaml)
**Metrics:** .b.R LOC 6,987 (5,159 non-blank) · `.run()` 479 · options 90 · outputs 43 · JS LOC 0 · helpers 2 (`enhancedROC-errors.R`, `enhancedROC-validation.R`)

#### Security
*No findings in profile `standard`.* (`do.call(rbind, ...)` uses hardcoded literal `rbind`; HTML escaping present.)

#### jmvcore migration
*No migration opportunities found.*

#### Integration
**Arguments declared:** 90 · **used in logic:** 90 · **dead:** 0
**Outputs declared:** 43 · **populated:** 43 · **unpopulated:** 0

#### Notices coverage
| Trigger | Type | Present? | Quantified? | Notes |
|---|---|:---:|:---:|---|
| Missing / invalid inputs | ERROR | Yes | Yes | Via `.renderNativeNotices()` |
| Separation / calibration / low n | STRONG_WARNING/WARNING | Yes | Yes | Native banners |
| Summary / completion | INFO | Yes | Yes | Native banners |

#### Code review
- **Overall quality:** 4.5/5 stars
- **Architecture:** OK (logic well split across helper files; `.run()` 479 lines)
- **Mathematical/statistical correctness:** NOT_EVALUATED
- **Clinical readiness:** READY
- **i18n coverage:** PARTIAL

#### Recommended remediation
- `/prepare-translation enhancedROC` (catalog backlog only)

---

### kappaSizeCI

**Status:** READY
**Files:** [`R/kappaSizeCI.b.R`](R/kappaSizeCI.b.R) · [`jamovi/kappaSizeCI.a.yaml`](jamovi/kappaSizeCI.a.yaml) · [`jamovi/kappaSizeCI.u.yaml`](jamovi/kappaSizeCI.u.yaml) · [`jamovi/kappaSizeCI.r.yaml`](jamovi/kappaSizeCI.r.yaml) · [`jamovi/js/kappaSizeCI.events.js`](jamovi/js/kappaSizeCI.events.js)
**Metrics:** .b.R LOC 1,249 (665 non-blank) · `.run()` 138 · options 10 · outputs 4 · JS LOC 35 (31 non-blank) · helpers 0

#### Security
*No findings in profile `standard`.* (`gsub("[,;|[:space:]]+", ",", props_str)` at line 86 uses a constant regex pattern, not user input as regex. `kappaSizeCI.events.js`: 0 hits, 0 dead `ui.<opt>` bindings.)

#### jmvcore migration
*No migration opportunities found.* (`stop()` at line 513 is an internal category guard.)

#### Integration
**Arguments declared:** 10 · **used in logic:** 10 · **dead:** 0
**Outputs declared:** 4 · **populated:** 4 · **unpopulated:** 0

#### Notices coverage
| Trigger | Type | Present? | Quantified? | Notes |
|---|---|:---:|:---:|---|
| Invalid inputs | ERROR | Yes | Yes | 7 `jmvcore::reject()` calls |
| Sparse cells / planning warnings | STRONG_WARNING/WARNING | Yes | Yes | Via `.renderNativeNotices()` |

#### Code review
- **Overall quality:** 5/5 stars
- **Architecture:** OK (clean 138-line `.run()`)
- **Mathematical/statistical correctness:** NOT_EVALUATED
- **Clinical readiness:** READY
- **i18n coverage:** PARTIAL

#### Recommended remediation
- `/prepare-translation kappaSizeCI` (catalog backlog only)

---

### kappaSizeFixedN

**Status:** READY
**Files:** [`R/kappaSizeFixedN.b.R`](R/kappaSizeFixedN.b.R) · [`jamovi/kappaSizeFixedN.a.yaml`](jamovi/kappaSizeFixedN.a.yaml) · [`jamovi/kappaSizeFixedN.u.yaml`](jamovi/kappaSizeFixedN.u.yaml) · [`jamovi/kappaSizeFixedN.r.yaml`](jamovi/kappaSizeFixedN.r.yaml) · [`jamovi/js/kappaSizeFixedN.events.js`](jamovi/js/kappaSizeFixedN.events.js)
**Metrics:** .b.R LOC 826 (492 non-blank) · `.run()` 198 · options 8 · outputs 4 · JS LOC 35 (31 non-blank) · helpers 0

#### Security
*No findings in profile `standard`.* (`kappaSizeFixedN.events.js`: 0 hits, 0 dead `ui.<opt>` bindings.)

#### jmvcore migration
*No migration opportunities found.* (`stop("fit failed")` at line 272 is an internal `uniroot` signal caught cleanly.)

#### Integration
**Arguments declared:** 8 · **used in logic:** 8 · **dead:** 0
**Outputs declared:** 4 · **populated:** 4 · **unpopulated:** 0

#### Notices coverage
| Trigger | Type | Present? | Quantified? | Notes |
|---|---|:---:|:---:|---|
| Invalid inputs | ERROR | Yes | Yes | 12 `jmvcore::reject()` calls |
| Sparse cells / lower-bound advisories | STRONG_WARNING/WARNING | Yes | Yes | Via `.renderNativeNotices()` |

#### Code review
- **Overall quality:** 5/5 stars
- **Architecture:** OK (clean 198-line `.run()`)
- **Mathematical/statistical correctness:** NOT_EVALUATED
- **Clinical readiness:** READY
- **i18n coverage:** PARTIAL

#### Recommended remediation
- `/prepare-translation kappaSizeFixedN` (catalog backlog only)

---

### kappaSizePower

**Status:** READY
**Files:** [`R/kappaSizePower.b.R`](R/kappaSizePower.b.R) · [`jamovi/kappaSizePower.a.yaml`](jamovi/kappaSizePower.a.yaml) · [`jamovi/kappaSizePower.u.yaml`](jamovi/kappaSizePower.u.yaml) · [`jamovi/kappaSizePower.r.yaml`](jamovi/kappaSizePower.r.yaml) · [`jamovi/js/kappaSizePower.events.js`](jamovi/js/kappaSizePower.events.js)
**Metrics:** .b.R LOC 728 (411 non-blank) · `.run()` 287 · options 7 · outputs 4 · JS LOC 35 (31 non-blank) · helpers 0

#### Security
*No findings in profile `standard`.* (`kappaSizePower.events.js`: 0 hits, 0 dead `ui.<opt>` bindings.)

#### jmvcore migration
*No migration opportunities found.*

#### Integration
**Arguments declared:** 7 · **used in logic:** 7 · **dead:** 0
**Outputs declared:** 4 · **populated:** 4 · **unpopulated:** 0

#### Notices coverage
| Trigger | Type | Present? | Quantified? | Notes |
|---|---|:---:|:---:|---|
| Invalid inputs | ERROR | Yes | Yes | 17 `jmvcore::reject()` calls |
| Planning caveats | WARNING | Yes | Yes | Via `.renderNativeNotices()` |

#### Code review
- **Overall quality:** 5/5 stars
- **Architecture:** OK
- **Mathematical/statistical correctness:** NOT_EVALUATED
- **Clinical readiness:** READY
- **i18n coverage:** PARTIAL

#### Recommended remediation
- `/prepare-translation kappaSizePower` (catalog backlog only)

---

### lassologistic

**Status:** READY
**Files:** [`R/lassologistic.b.R`](R/lassologistic.b.R) · [`jamovi/lassologistic.a.yaml`](jamovi/lassologistic.a.yaml) · [`jamovi/lassologistic.u.yaml`](jamovi/lassologistic.u.yaml) · [`jamovi/lassologistic.r.yaml`](jamovi/lassologistic.r.yaml)
**Metrics:** .b.R LOC 3,251 (2,200 non-blank) · `.run()` 245 · options 29 · outputs 20 · JS LOC 0 · helpers 0

#### Security
*No findings in profile `standard`.* (HTML escaping present; 0 non-ASCII chars.)

#### jmvcore migration
- **[error / LOW]** [`R/lassologistic.b.R:839`](R/lassologistic.b.R#L839) — internal `stop("Too few independent cases per class for stratified cross-validation.")` inside `.stratifiedFolds()` is unwrapped English (guarded upstream and caught inside bootstrap resampling; wrap in `.()` if surfaced directly).

#### Integration
**Arguments declared:** 29 · **used in logic:** 29 · **dead:** 0
**Outputs declared:** 20 · **populated:** 20 · **unpopulated:** 0

#### Notices coverage
| Trigger | Type | Present? | Quantified? | Notes |
|---|---|:---:|:---:|---|
| Missing / invalid inputs | ERROR | Yes | Yes | 17 `jmvcore::reject()` calls |
| Missing-case exclusion / EPV / clustering | STRONG_WARNING/WARNING | Yes | Yes | Verified visually on refreshed `.omv` |
| Completion summary | INFO | Yes | Yes | Native banners |

#### Code review
- **Overall quality:** 4.5/5 stars
- **Architecture:** OK (clean 245-line `.run()`)
- **Mathematical/statistical correctness:** NOT_EVALUATED
- **Clinical readiness:** READY
- **i18n coverage:** PARTIAL

#### Recommended remediation
- `/prepare-translation lassologistic` (catalog backlog + internal message at line 839)

---

### nogoldstandard

**Status:** READY
**Files:** [`R/nogoldstandard.b.R`](R/nogoldstandard.b.R) · [`jamovi/nogoldstandard.a.yaml`](jamovi/nogoldstandard.a.yaml) · [`jamovi/nogoldstandard.u.yaml`](jamovi/nogoldstandard.u.yaml) · [`jamovi/nogoldstandard.r.yaml`](jamovi/nogoldstandard.r.yaml)
**Metrics:** .b.R LOC 2,600 (1,929 non-blank) · `.run()` 360 · options 19 · outputs 11 · JS LOC 0 · helpers 1 (`nogoldstandard-mixture.R`)

#### Security
*No findings in profile `standard`.* (HTML escaping present; 0 non-ASCII chars.)

#### jmvcore migration
*No migration opportunities found.*

#### Integration
**Arguments declared:** 19 · **used in logic:** 19 · **dead:** 0
**Outputs declared:** 11 · **populated:** 11 · **unpopulated:** 0

#### Notices coverage
| Trigger | Type | Present? | Quantified? | Notes |
|---|---|:---:|:---:|---|
| Missing / invalid inputs | ERROR | Yes | Yes | 13 `jmvcore::reject()` calls |
| Unlabeled latent classes / conditional independence | STRONG_WARNING | Yes | Yes | Verified visually on refreshed `.omv` |
| Bootstrap / small sample | WARNING | Yes | Yes | Native banners |
| Case count summary | INFO | Yes | Yes | Native banners |

#### Code review
- **Overall quality:** 4.5/5 stars
- **Architecture:** OK (mixture solver extracted to `nogoldstandard-mixture.R`)
- **Mathematical/statistical correctness:** NOT_EVALUATED
- **Clinical readiness:** READY
- **i18n coverage:** PARTIAL

#### Recommended remediation
- `/prepare-translation nogoldstandard` (catalog backlog only)

---

### psychopdaROC

**Status:** READY
**Files:** [`R/psychopdaROC.b.R`](R/psychopdaROC.b.R) · [`jamovi/psychopdaROC.a.yaml`](jamovi/psychopdaROC.a.yaml) · [`jamovi/psychopdaROC.u.yaml`](jamovi/psychopdaROC.u.yaml) · [`jamovi/psychopdaROC.r.yaml`](jamovi/psychopdaROC.r.yaml)
**Metrics:** .b.R LOC 7,105 (4,863 non-blank) · `.run()` 1,895 · options 84 · outputs 36 · JS LOC 0 · helpers 2 (`psychopdaROC-inputs.R`, `psychopdaROC-nri-idi.R`)

#### Security
*No findings in profile `standard`.* (`do.call(rbind, ...)` uses hardcoded literal `rbind`; HTML escaping present; 0 non-ASCII chars.)

#### jmvcore migration
*No migration opportunities found.*

#### Integration
**Arguments declared:** 84 · **used in logic:** 84 · **dead:** 0
**Outputs declared:** 36 · **populated:** 36 · **unpopulated:** 0

#### Notices coverage
| Trigger | Type | Present? | Quantified? | Notes |
|---|---|:---:|:---:|---|
| Missing / invalid inputs | ERROR | Yes | Yes | 14 `jmvcore::reject()` calls |
| Pooling / cohort / AUC warnings | STRONG_WARNING/WARNING | Yes | Yes | Direct `jmvcore::Notice$new()` (no dual channel) |
| Summary / completion | INFO | Yes | Yes | Native banners |

#### Code review
- **Overall quality:** 4/5 stars
- **Architecture:** Long `.run()` (1,895 lines); good helper extraction in `psychopdaROC-inputs.R` and `psychopdaROC-nri-idi.R`
- **Mathematical/statistical correctness:** NOT_EVALUATED
- **Clinical readiness:** READY
- **i18n coverage:** PARTIAL

#### Recommended remediation
- `/prepare-translation psychopdaROC` (catalog backlog only)
- Optional refactor: split `.run()` helper blocks

---

### sequentialtests

**Status:** READY
**Files:** [`R/sequentialtests.b.R`](R/sequentialtests.b.R) · [`jamovi/sequentialtests.a.yaml`](jamovi/sequentialtests.a.yaml) · [`jamovi/sequentialtests.u.yaml`](jamovi/sequentialtests.u.yaml) · [`jamovi/sequentialtests.r.yaml`](jamovi/sequentialtests.r.yaml) · [`jamovi/js/sequentialtests.events.js`](jamovi/js/sequentialtests.events.js)
**Metrics:** .b.R LOC 1,980 (1,465 non-blank) · `.run()` 1,080 · options 16 · outputs 13 · JS LOC 132 (119 non-blank) · helpers 0

#### Security
*No findings in profile `standard`.* (`sequentialtests.events.js`: 0 hits, 0 dead `ui.<opt>` bindings; HTML escaping present.)

#### jmvcore migration
*No migration opportunities found.*

#### Integration
**Arguments declared:** 16 · **used in logic:** 16 · **dead:** 0
**Outputs declared:** 13 · **populated:** 13 · **unpopulated:** 0

#### Notices coverage
| Trigger | Type | Present? | Quantified? | Notes |
|---|---|:---:|:---:|---|
| Low Youden / implausible test parameters | STRONG_WARNING/WARNING | Yes | Yes | Via `.renderNativeNotices()` |
| Strategy summary | INFO | Yes | Yes | Native banners |

#### Code review
- **Overall quality:** 4/5 stars
- **Architecture:** Long `.run()` (1,080 lines)
- **Mathematical/statistical correctness:** NOT_EVALUATED
- **Clinical readiness:** READY
- **i18n coverage:** PARTIAL

#### Recommended remediation
- `/prepare-translation sequentialtests` (catalog backlog only)

---

## Cross-Cutting Issues

### i18n-catalog (LOW) — 15 functions
`jamovi/i18n/tr.po` contains `8,095` message IDs with `0` missing `.()` keys, `0` po/json drift, `0` format-specifier errors, and `0` fuzzy entries. However, `1,484` entries (`18.3%`) remain untranslated (`msgstr ""`) and fall back to English at runtime.

**Affected functions:** all 15 shipped analyses.
**Run per function:** `/prepare-translation <name>` (or batch-translate empty `msgstr` entries in `jamovi/i18n/tr.po` and rebuild `inst/i18n/tr.json`).

### Architecture / `.run()` length (LOW) — 7 functions
Seven analyses have `.run()` bodies exceeding 400 lines (`psychopdaROC` 1,895; `agreement` 1,648; `decisioncalculator` 1,279; `decision` 1,141; `sequentialtests` 1,080; `decisioncurve` 883; `enhancedROC` 479). This is a maintainability note only; no functional defects were observed.

### I-LOW / Defensive vector check (LOW) — 1 function
[`R/decisioncompare.b.R:1362`](R/decisioncompare.b.R#L1362) writes `!is.null(testVariables) & testVariables != ""` inside `.getTestVariables()`. Benign because `c()` strips `NULL` elements before indexing, but `nzchar()` after a `length()` check is cleaner.

### jmvcore/error (LOW) — 1 function
[`R/lassologistic.b.R:839`](R/lassologistic.b.R#L839) raises an untranslated internal `stop()` inside `.stratifiedFolds()`. Guarded upstream and caught inside bootstrap resampling.

### Metadata (INFO) — module level
`jamovi/0000.yaml` top-level `date: '2026-12-05'` differs from `DESCRIPTION` `Date: 2026-12-20` because `jmvtools::prepare()` does not rewrite that field automatically (`version: 1.2.0` matches in both files and `CITATION.cff`).

---

## Remediation Playbook

**Priority 1 — HIGH security findings:** None (`0 HIGH`, `0 MEDIUM`).

**Priority 2 — Critical statistical/clinical issues:** None flagged in `standard` audit (1.2.0 release review findings already applied and verified).

**Priority 3 — Optional LOW hygiene & i18n backlog:**
- Replace `!is.null(testVariables) & testVariables != ""` in [`R/decisioncompare.b.R:1362`](R/decisioncompare.b.R#L1362) with a `length()` guard + `nzchar()`.
- Translate remaining `1,484` empty `msgstr` entries in `jamovi/i18n/tr.po` and wrap the internal message at [`R/lassologistic.b.R:839`](R/lassologistic.b.R#L839).
- Consider incremental extraction of helpers from the longest `.run()` methods (`psychopdaROC`, `agreement`, `decisioncalculator`, `decision`, `sequentialtests`).

**Priority 4 — Placeholders to triage:** None (`0 PLACEHOLDER`, `0 MISSING`, `0 ORPHANED`).

---

## Appendix: Guides Referenced

- `references/security-patterns.md` — Category A–I security scan across all `.b.R`, helper `.R`, and `.events.js` files
- `references/jmvcore-migration.md` — 6-group `jmvcore` helper migration scan
- `references/integration-checks.md` — 9 integration checks, `clearWith`, `00refs.yaml`, and companion validator checks
- `references/notices-checklist.md` — native `jmvcore::Notice` coverage and channel consistency
- `references/code-review-checks.md` — 8 review areas, UI label conventions, HTML symbol entities, and i18n checks

---

*Generated by the `audit-module` skill (report-only; no source files modified).*
