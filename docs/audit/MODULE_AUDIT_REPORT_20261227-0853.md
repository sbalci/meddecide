# meddecide 1.2.0 module audit

**2026-12-27 08:53 +0300** · standard profile · audit-module 0.1.0 · 15 production analyses
Package date [DESCRIPTION:5](../../DESCRIPTION#L5) · 2026-12-23 · [jamovi/0000.yaml](../../jamovi/0000.yaml) · minimum jamovi 2.7.27

## Executive dashboard

**Hold the library submission for targeted correction and retesting.** The automated release gate reports zero blockers and zero advisories. It does not test the meaning of a clinical interpretation or whether a comparison remains estimable after filtering. Four analyses have high-priority findings. They are [agreement](#agreement), [decisioncurve](#decisioncurve), [enhancedROC](#enhancedroc), [psychopdaROC](#psychopdaroc). These include conditional risks found in source. They have different levels of evidence, detailed below.

**First priorities**

1. Protect the paired DeLong comparison and frozen validation results when a class disappears. Exercise valid, invalid and restored data in the desktop client.
2. Verify the R interface with repeated prediction columns and sparsely observed predictors. Check which models enter the comparison family and which predictors reach the fit.
3. Correct the agreement teaching examples and clinical advice. Make the kappa planning statements conditional on their assumptions.
4. Reconcile failed intervals, warnings and workbook explanations. Repeat the release tests, rebuild the candidate and reopen the teaching examples after repairs.

### Scope and status

| Classification or check | Shipped | Unshipped D/P/T |
| --- | --- | --- |
| READY, bounded static review | 5 | 0 |
| NEEDS WORK | 10 | 0 |
| PLACEHOLDER | 0 | 0 |
| MISSING-IMPLEMENTATION | 0 | 0 |
| ORPHANED-IMPLEMENTATION | 0 | 0 |
| Security HIGH | 0 | 0 |
| Security MEDIUM, defensive review | 1 | 0 |
| Security LOW | 0 | 0 |
| Analyses with a notice or guidance gap | 9 | 0 |
| Analyses with direct untranslated Turkish entries | 10 | 0 |

The shipped column refers to the production menu in this local candidate. The sibling contains no development, pending or test menu groups. Zeros in the unshipped column describe this package only. They say nothing about other groups in the umbrella repository. READY means no consequential defect identified in the paths reviewed. NEEDS WORK includes a consequential misleading explanation even where the estimator appears sound. Neither rating certifies clinical validity.

| Analysis | Status | Integration or interpretation | Security H/M | Notices | Turkish gaps | Main observation |
| --- | --- | --- | --- | --- | --- | --- |
| [agreement](#agreement) | NEEDS WORK | Review | 0/0 | Review | 1340 | Incorrect ICC example and unsupported calibration advice |
| [cotest](#cotest) | NEEDS WORK | Review | 0/0 | Review | 2 | Parallel-rule result attributed to both tests |
| [decision](#decision) | READY | Pass | 0/0 | Covered | 20 | Reference and comparator paths separated |
| [decisioncalculator](#decisioncalculator) | NEEDS WORK | Review | 0/0 | Review | 6 | Incomplete alternatives can still receive a ranking |
| [decisioncombine](#decisioncombine) | READY | Pass | 0/0 | Covered | 0 | Available and common case sets distinguished |
| [decisioncompare](#decisioncompare) | READY | Pass | 0/0 | Covered | 5 | Paired case counts and dynamic result slots accounted for |
| [decisioncurve](#decisioncurve) | NEEDS WORK | Review | 0/0 | Covered | 2 | Repeated risk columns can enter the comparison family |
| [enhancedROC](#enhancedroc) | NEEDS WORK | Review | 0/0 | Review | 7 | One-class workload explanations and AUC overflow |
| [kappaSizeCI](#kappasizeci) | NEEDS WORK | Review | 0/0 | Review | 0 | Lower-limit assurance claim ignores the binding limit |
| [kappaSizeFixedN](#kappasizefixedn) | NEEDS WORK | Review | 0/0 | Review | 0 | Planning bounds described as observed evidence |
| [kappaSizePower](#kappasizepower) | READY | Pass | 0/0 | Covered | 0 | Binary simulation is approximate and seed controlled |
| [lassologistic](#lassologistic) | NEEDS WORK | Review | 0/0 | Review | 8 | Missing predictors and calibration failures can be misdescribed |
| [nogoldstandard](#nogoldstandard) | NEEDS WORK | Review | 0/0 | Review | 0 | Degenerate percentile limits overinterpreted |
| [psychopdaROC](#psychopdaroc) | NEEDS WORK | Review | 0/1 | Review | 22 | Paired DeLong eligibility and missing optional intervals |
| [sequentialtests](#sequentialtests) | READY | Pass | 0/0 | Covered | 1 | Conditional independence and retesting costs are explicit |

### Module release checks

| Check | Shipped | Unshipped D/P/T | Disposition |
| --- | --- | --- | --- |
| Version below 1.0.0 | 0 | 0 | Pass. DESCRIPTION, 0000.yaml, CITATION.cff and NEWS agree on 1.2.0. |
| Citation errors | 0 | 0 | 140 keys defined and used. No undefined, wrong-case, incomplete, or apparent option-name references. |
| Dangling clearWith names or unresolved render functions | 0 | 0 | No confirmed missing data-filter dependency. |
| Possible missing clearWith entries for notes and labels | 3 | 0 | Trace a penalty, seed and method change in the client. No stale display demonstrated. |
| Action-verb or case convention failures | 0 | 0 | No flagged individual controls or heading labels. Layout and collapsed-panel checks passed. |
| Files with named symbol entities | 0 | 0 | No nonstructural entities identified. |
| Declared unused Imports | 0 | 0 | 30 checked. A quoted package mention was excluded from call counts. |
| Undeclared guarded dependencies identified | 0 | 0 | Static namespace and guard review. |
| Orphan non-analysis R files | 0 | 0 | No entirely unused helper file identified by the static reference scan. |
| Unsupported options or output formats | 0 | 0 | No File, Text or vector plots. No malformed column formats or dangling renderers. |
| Unresolved AGPL declarations in inspected build | 0 | 0 | The gate records an OSL-3.0 alternative for pander. This is a metadata check only. |
| Workbook or catalog registration defects detected | 0 | 0 | 9 registered datasets. Every bundled workbook matched its source. |

### Ten recurring review priorities

Counts below are affected analyses. Categories overlap. The last two rows concern maintainability or translation coverage.

| Finding class | Shipped | Unshipped D/P/T |
| --- | --- | --- |
| High-priority clinical, input or statistical concerns | 4 | 0 |
| Denominators or eligibility after filtering | 3 | 0 |
| Planning or calibration claims beyond the evidence | 3 | 0 |
| Statistical examples or interpretation of a combined rule | 2 | 0 |
| Missing or inaccurate status or explanatory notices | 9 | 0 |
| Optional inference failures or ambiguous reasons | 3 | 0 |
| Arithmetic range or precision risks | 4 | 0 |
| Potential note or label invalidation gaps | 3 | 0 |
| Direct Turkish catalog gaps | 10 | 0 |
| Large .run methods, over 120 physical lines | 14 | 0 |

## Methodology

- The audit used the working tree of the standalone package `meddecide` (HEAD `325bfb0`) and compared it with `ClinicoPathJamoviModule` (HEAD `133b69112`). Both had existing local changes. The manifest and exact production menu membership agree. All 45 analysis YAML files, 15 backends, six event scripts and 18 shared R sources match byte for byte. Generated headers agree after accounting for package namespace and comments. Module-specific registry, data and import scaffolding were assessed separately.
- The skill inventory, parse and metrics scripts were supplemented with structured YAML traversal, R parse data, call and identifier searches and targeted source tracing. The 15 backends parse. They contain 61,091 physical lines. The review covered 604 non-Data options, 601 named UI nodes, 250 root results, 392 result nodes including groups and templates, and 60 image declarations. Nodes are not independent estimates. Four options are hidden for compatibility. UI counts include repeated bindings. Dynamic names, shared writers, display-only options and inherited methods were checked before treating a missing literal name as a defect.
- The integration matrices summarize the notable paths in each analysis. The screen looked for a use, display dependency or writer. It excludes documented legacy options that are intentionally inactive. This does not guarantee the output appears for every option combination. State and clearing checks include missing dependencies as well as invalid names. All 15 use native notices. Small-sample and assumption messages were assessed against their specific methods.
- The security review used categories A–I and followed relevant inputs to their use. No exploit testing was performed. Migration checks covered formulas, missingness, numeric conversion, errors, terms and source export. Keep existing identifier handling and generated syntax safeguards where a replacement could change semantics. No mandatory migration was identified.
- Quality scores are reviewer judgments on a 1–5 scale. They cover design, implementation, robustness, interface and documentation, performance, statistical reasoning, clinical interpretation and translation. A long method indicates review cost. The arithmetic examples use isolated expressions or algebra. Suggested fixtures describe source-derived paths unless an isolated calculation is explicitly reported. No module analysis was run in this audit.
- Local checks included the umbrella `tools/release_gate.py --root ../meddecide` and [scripts/check-workbooks.py](../../scripts/check-workbooks.py) with the local archive. All 322 input hashes and ten recorded artifacts matched the [previous release evidence](RELEASE_READINESS_1.2.0_20261227.md). The inspected `meddecide_1.2.0.jmo` SHA-256 is `13c24cd18981de963af570516018235eebd672fc416eb10bdde60619046148d7`. Archive verification covered nine workbooks, 25 analyses, 15 types and 22 cached plots. This pass did not repeat the earlier 3,098 test expectations, compile, install, run R CMD check, edit or reopen workbooks, or submit the module.
- The standard profile excludes a full deep R6 and package-style audit, systematic vignette cross-reference, external documentation parity and live differential execution. Selected methods references and a relevant vignette passage were consulted for specific claims. No external patient data were used.
- Skill references used were `security-patterns.md`, `jmvcore-migration.md`, `integration-checks.md`, `notices-checklist.md` and `code-review-checks.md` under `references/`.

## Per-analysis findings

### agreement

**NEEDS WORK** · Incorrect ICC example and unsupported calibration advice

[R/agreement.b.R](../../R/agreement.b.R) · [jamovi/agreement.a.yaml](../../jamovi/agreement.a.yaml) · [jamovi/agreement.u.yaml](../../jamovi/agreement.u.yaml) · [jamovi/agreement.r.yaml](../../jamovi/agreement.r.yaml) · [jamovi/js/agreement.events.js](../../jamovi/js/agreement.events.js)

17,733 backend lines · 160 non-Data options · 160 named UI nodes · 40 root results · 121 nodes with templates · 9 images · 100 JS lines

#### Security

No reportable finding in the standard A–I screen.

#### jmvcore migration

No mandatory change identified across the six groups. Optional **[na]** cleanup at [R/agreement.b.R:16383](../../R/agreement.b.R#L16383). Replace `if (nrow(na.omit(ratings)) > 0)` with `if (any(stats::complete.cases(ratings)))` after checking equivalent inputs. This is a count check. No attribute loss affecting an estimate was established.

#### Integration

**Argument behavior.** `showMeanPearsonGuide` and `showLinCCCGuide` are off by default. `allPairsCI` governs column visibility [jamovi/agreement.r.yaml:870](../../jamovi/agreement.r.yaml#L870). The hidden `iotaStandardize` switch is a documented compatibility setting [jamovi/agreement.a.yaml:567](../../jamovi/agreement.a.yaml#L567).

| Selected option | Type | Schema default | Definition |
| --- | --- | --- | --- |
| `showMeanPearsonGuide` | Bool | `false` | [jamovi/agreement.a.yaml:467](../../jamovi/agreement.a.yaml#L467) |
| `showLinCCCGuide` | Bool | `false` | [jamovi/agreement.a.yaml:489](../../jamovi/agreement.a.yaml#L489) |
| `allPairsCI` | Bool | `true` | [jamovi/agreement.a.yaml:892](../../jamovi/agreement.a.yaml#L892) |

**Output population.** The guide text is assembled separately from the fitted estimates. The specific-agreement code checks the chosen cluster and method [R/agreement.b.R:4508](../../R/agreement.b.R#L4508). The control becomes disabled for legacy intervals [jamovi/agreement.u.yaml:67](../../jamovi/agreement.u.yaml#L67). Verify that a previously selected cluster can still be cleared.

| Selected output | Type | Definition | Review focus |
| --- | --- | --- | --- |
| `irrtable` | Table | [jamovi/agreement.r.yaml:61](../../jamovi/agreement.r.yaml#L61) | Shared rating levels and optional interpretation |

No confirmed dead user option or permanently unpopulated result. Compatibility options without a normal control include `iotaStandardize`.

#### Notices coverage

| State or mechanism | Backend | Coverage and limits |
| --- | --- | --- |
| Welcome | [R/agreement.b.R:16183](../../R/agreement.b.R#L16183) | A single reader is incorrectly reported as zero. |
| Reject | [R/agreement.b.R:16236](../../R/agreement.b.R#L16236) | Configured inputs are checked after selection. |
| Warning | [R/agreement.b.R:25](../../R/agreement.b.R#L25) | Failed optional analyses identify the table. The message is cleaned before rendering. |

#### Code review

- **Quality 3/5.** The shared rating scale and explicit unavailable estimates are strengths. The examples teach readers how to interpret the estimates, so their numbers and clinical instructions need the same scrutiny as the main table.
- **Architecture and performance.** `.run()` spans 1,663 lines from [R/agreement.b.R:16066](../../R/agreement.b.R#L16066). Consider separating validation, computation and presentation under equivalence tests.
- **Statistical review.** High-priority review. **Clinical use.** Resolve the issues below before distribution.
- **Translation.** Partial. 1,340 blank active Turkish entries with a direct source location. Example at [jamovi/i18n/tr.po:175](../../jamovi/i18n/tr.po#L175).

**A1 · HIGH · Unsupported calibration instruction.** [R/agreement.b.R:3325](../../R/agreement.b.R#L3325) → [R/agreement.b.R:3339](../../R/agreement.b.R#L3339) recommends a +4% change to digital Ki-67 scores and predicts concordance above 0.95. For Pearson r = 0.96, Lin’s coefficient needs a bias factor above 0.98958 to exceed 0.95. The reported factor of 0.92 and a mean difference do not establish that result. An additive correction would leave a scale discrepancy in place. Describe checking bias and testing a prespecified correction in independent data. Avoid interpreting the bias factor as the fraction of cases classified incorrectly. See the [CCC components](https://search.r-project.org/CRAN/refmans/epiR/html/epi.ccc.html).

**A2 · MEDIUM · Worked ICC and rank interpretation.** [R/agreement.b.R:3044](../../R/agreement.b.R#L3044) and [R/agreement.b.R:3046](../../R/agreement.b.R#L3046) give ICC 0.95 for (10, 20, 30) and (11, 19, 31) and direct readers to Pearson correlation for ranks. Standalone two-way mean squares are 200.6667 for cases, 0.1667 for readers and 0.6667 for error. They give 0.9950 for single-measure absolute agreement and 0.9934 for consistency. Specify the ICC form and recompute. Pearson measures linear association. Use rank measures for a rank question. The same distinction affects [R/agreement.b.R:2970](../../R/agreement.b.R#L2970) and [R/agreement.b.R:2982](../../R/agreement.b.R#L2982). See [Koo and Li](https://pmc.ncbi.nlm.nih.gov/articles/PMC4913118/).

**A3 · MEDIUM · Assay endpoints and equivalence.** [R/agreement.b.R:3395](../../R/agreement.b.R#L3395) and [R/agreement.b.R:3397](../../R/agreement.b.R#L3397) use copy number and the HER2/CEP17 ratio interchangeably. [R/agreement.b.R:3407](../../R/agreement.b.R#L3407) calls a mean difference of 0.05 clinically insignificant without a prespecified margin, despite the later caution at [R/agreement.b.R:3411](../../R/agreement.b.R#L3411). Identify the endpoint and units consistently and remove the unsupported equivalence conclusion. The [CAP/ASCO recommendations](https://www.cap.org/wp-content/uploads/documents/her2_breast_update_sor_2023.pdf?download=true#page=4) distinguish the two quantities.

**A4 · LOW · Partial selection and planning limits.** [R/agreement.b.R:16195](../../R/agreement.b.R#L16195) says 0/2 even with one reader. Report the actual count. Separately, [jamovi/agreement.a.yaml:1895](../../jamovi/agreement.a.yaml#L1895) accepts very close null and alternative kappas. [R/agreement.b.R:15019](../../R/agreement.b.R#L15019) coerces a potentially large required N to a signed integer before checking expected counts [R/agreement.b.R:15142](../../R/agreement.b.R#L15142). Guard values above the integer range. This is a boundary risk. [R/agreement.b.R:15158](../../R/agreement.b.R#L15158) points to kappaSizePower for confirmation in multicategory designs even though [R/kappaSizePower.b.R:662](../../R/kappaSizePower.b.R#L662) only simulates binary outcomes.

**Follow-up tools** · `/review-function agreement` · `/fix-notices agreement` · `/prepare-translation agreement` · `/jamovify-function agreement`

### cotest

**NEEDS WORK** · Parallel-rule result attributed to both tests

[R/cotest.b.R](../../R/cotest.b.R) · [jamovi/cotest.a.yaml](../../jamovi/cotest.a.yaml) · [jamovi/cotest.u.yaml](../../jamovi/cotest.u.yaml) · [jamovi/cotest.r.yaml](../../jamovi/cotest.r.yaml) · [jamovi/js/cotest.events.js](../../jamovi/js/cotest.events.js)

1,449 backend lines · 15 non-Data options · 15 named UI nodes · 7 root results · 7 nodes with templates · 1 images · 159 JS lines

#### Security

No reportable finding in the standard A–I screen.

#### jmvcore migration

No mandatory change identified across the six groups.

#### Integration

**Argument behavior.** `indep` defaults to false. Set it and `fagan` to true for the example. Preset values are resolved at [R/cotest.b.R:158](../../R/cotest.b.R#L158). `showGuidance` changes display through the results schema.

| Selected option | Type | Schema default | Definition |
| --- | --- | --- | --- |
| `indep` | Bool | `false` | [jamovi/cotest.a.yaml:127](../../jamovi/cotest.a.yaml#L127) |
| `fagan` | Bool | `false` | [jamovi/cotest.a.yaml:207](../../jamovi/cotest.a.yaml#L207) |
| `preset` | List | `custom` | [jamovi/cotest.a.yaml:236](../../jamovi/cotest.a.yaml#L236) |

**Output population.** The four joint cells feed posterior calculations. The optional nomogram uses the likelihood ratios for either positive and both negative [R/cotest.b.R:397](../../R/cotest.b.R#L397). Hiding an uninformative plot is defensible.

| Selected output | Type | Definition | Review focus |
| --- | --- | --- | --- |
| `cotestResultsTable` | Table | [jamovi/cotest.r.yaml:49](../../jamovi/cotest.r.yaml#L49) | Joint probabilities and rule wording |

No confirmed dead user option or permanently unpopulated result.

#### Notices coverage

| State or mechanism | Backend | Coverage and limits |
| --- | --- | --- |
| Defaults | [R/cotest.b.R:32](../../R/cotest.b.R#L32) | No dataset is needed. Worked presets and custom inputs are distinct. |
| Warning | [R/cotest.b.R:483](../../R/cotest.b.R#L483) | The individual test check can flag a reversed test. |
| Warning | [R/cotest.b.R:1045](../../R/cotest.b.R#L1045) | The explanation incorrectly generalizes the parallel rule to each test. |

#### Code review

- **Quality 4/5.** The dependence code preserves small positive probabilities. The information lost by combining patterns is the interpretive issue.
- **Architecture and performance.** `.run()` spans 299 lines from [R/cotest.b.R:106](../../R/cotest.b.R#L106). Consider separating validation, computation and presentation under equivalence tests.
- **Statistical review.** Interpretation needs correction. **Clinical use.** Resolve the issues below before distribution.
- **Translation.** Partial. 2 blank active Turkish entries with a direct source location. Example at [jamovi/i18n/tr.po:7234](../../jamovi/i18n/tr.po#L7234).

**C1 · MEDIUM · Uninformative rule does not imply two uninformative tests.** Set sensitivity and specificity to 0.75 for test 1 and 0.25 for test 2 with conditional independence. The both-negative probability is 0.1875 in each group, so both rule likelihood ratios are 1. The individual Youden indices are +0.5 and −0.5. [R/cotest.b.R:1036](../../R/cotest.b.R#L1036) and [R/cotest.b.R:1045](../../R/cotest.b.R#L1045) incorrectly place both individual tests on the chance diagonal. Limit the explanation to the combined rule and preserve the warning about the second test. Check also the below-one wording [R/cotest.b.R:1033](../../R/cotest.b.R#L1033).

**Follow-up tools** · `/review-function cotest` · `/fix-notices cotest` · `/prepare-translation cotest`

### decision

**READY** · Reference and comparator paths separated

[R/decision.b.R](../../R/decision.b.R) · [jamovi/decision.a.yaml](../../jamovi/decision.a.yaml) · [jamovi/decision.u.yaml](../../jamovi/decision.u.yaml) · [jamovi/decision.r.yaml](../../jamovi/decision.r.yaml)

3,305 backend lines · 29 non-Data options · 29 named UI nodes · 27 root results · 27 nodes with templates · 1 images · 0 JS lines

#### Security

No reportable finding in the standard A–I screen.

#### jmvcore migration

No mandatory change identified across the six groups.

#### Integration

**Argument behavior.** `referenceType` defaults to legacy. Separate positive-level selections control the mapping [R/decision.b.R:1889](../../R/decision.b.R#L1889). `showValidationContext` and `targetDefinition` reach shared reporting helpers.

| Selected option | Type | Schema default | Definition |
| --- | --- | --- | --- |
| `referenceType` | List | `legacy` | [jamovi/decision.a.yaml:29](../../jamovi/decision.a.yaml#L29) |
| `pp` | Bool | `false` | [jamovi/decision.a.yaml:158](../../jamovi/decision.a.yaml#L158) |
| `showValidationContext` | Bool | `false` | [jamovi/decision.a.yaml:344](../../jamovi/decision.a.yaml#L344) |

**Output population.** The disease-specific tables, notes, narrative and plot state are cleared together [R/decision.b.R:45](../../R/decision.b.R#L45). The comparative reference branch exits before disease-accuracy output [R/decision.b.R:1937](../../R/decision.b.R#L1937). `referenceDefinition` has a shared writer [R/decision.b.R:87](../../R/decision.b.R#L87).

| Selected output | Type | Definition | Review focus |
| --- | --- | --- | --- |
| `referenceDefinition` | Table | [jamovi/decision.r.yaml:580](../../jamovi/decision.r.yaml#L580) | Comparator versus diagnostic reporting |

No confirmed dead user option or permanently unpopulated result.

#### Notices coverage

| State or mechanism | Backend | Coverage and limits |
| --- | --- | --- |
| Welcome / INFO | [R/decision.b.R:1899](../../R/decision.b.R#L1899) | Pending levels identify the missing selections. |
| Reject | [R/decision.b.R:1911](../../R/decision.b.R#L1911) | Invalid categories stop before calculations. Sample-size review starts at [R/decision.b.R:1455](../../R/decision.b.R#L1455). |
| Warning | [R/decision.b.R:2778](../../R/decision.b.R#L2778) | Optional interval failures and nomogram limitations are handled separately [R/decision.b.R:2940](../../R/decision.b.R#L2940). |

#### Code review

- **Quality 4/5.** Check that prevalence is supplied only for the intended population. The reference-mode split and denominator checks are appropriate for the paths traced. No new consequential defect identified.
- **Architecture and performance.** `.run()` spans 1,133 lines from [R/decision.b.R:1858](../../R/decision.b.R#L1858). Consider separating validation, computation and presentation under equivalence tests.
- **Statistical review.** No major issue identified in reviewed paths. **Clinical use.** Independent validation remains necessary.
- **Translation.** Partial. 20 blank active Turkish entries with a direct source location. Example at [jamovi/i18n/tr.po:400](../../jamovi/i18n/tr.po#L400).

**Follow-up tools** · `/check-function-full decision` · `/prepare-translation decision`

### decisioncalculator

**NEEDS WORK** · Incomplete alternatives can still receive a ranking

[R/decisioncalculator.b.R](../../R/decisioncalculator.b.R) · [jamovi/decisioncalculator.a.yaml](../../jamovi/decisioncalculator.a.yaml) · [jamovi/decisioncalculator.u.yaml](../../jamovi/decisioncalculator.u.yaml) · [jamovi/decisioncalculator.r.yaml](../../jamovi/decisioncalculator.r.yaml)

1,853 backend lines · 29 non-Data options · 29 named UI nodes · 15 root results · 15 nodes with templates · 1 images · 0 JS lines

#### Security

No reportable finding in the standard A–I screen.

#### jmvcore migration

No mandatory change identified across the six groups.

#### Integration

**Argument behavior.** The default counts are TP 90, TN 80, FP 30 and FN 20. `multiplecuts` defaults to false. `showWelcome` gates the introduction in YAML.

| Selected option | Type | Schema default | Definition |
| --- | --- | --- | --- |
| `multiplecuts` | Bool | `false` | [jamovi/decisioncalculator.a.yaml:206](../../jamovi/decisioncalculator.a.yaml#L206) |
| `tp1` | Number | `100` | [jamovi/decisioncalculator.a.yaml:226](../../jamovi/decisioncalculator.a.yaml#L226) |
| `fn1` | Number | `10` | [jamovi/decisioncalculator.a.yaml:250](../../jamovi/decisioncalculator.a.yaml#L250) |
| `tp2` | Number | `80` | [jamovi/decisioncalculator.a.yaml:268](../../jamovi/decisioncalculator.a.yaml#L268) |
| `fn2` | Number | `30` | [jamovi/decisioncalculator.a.yaml:292](../../jamovi/decisioncalculator.a.yaml#L292) |

**Output population.** `multipleCutoffTable` contains two alternatives and the current result [jamovi/decisioncalculator.r.yaml:335](../../jamovi/decisioncalculator.r.yaml#L335). Their availability and the recommendation are tested separately. `advancedMetricsTable` receives the computed MCC at [R/decisioncalculator.b.R:817](../../R/decisioncalculator.b.R#L817).

| Selected output | Type | Definition | Review focus |
| --- | --- | --- | --- |
| `multipleCutoffTable` | Table | [jamovi/decisioncalculator.r.yaml:335](../../jamovi/decisioncalculator.r.yaml#L335) | Available metrics and ranking |

No confirmed dead user option or permanently unpopulated result.

#### Notices coverage

| State or mechanism | Backend | Coverage and limits |
| --- | --- | --- |
| Defaults | [R/decisioncalculator.b.R:261](../../R/decisioncalculator.b.R#L261) | Parameter-only analysis. No variable selector is required. |
| Reject / warning | [R/decisioncalculator.b.R:305](../../R/decisioncalculator.b.R#L305) | Invalid counts stop the calculation. Fractional counts suppress intervals [R/decisioncalculator.b.R:430](../../R/decisioncalculator.b.R#L430). |
| Warning | [R/decisioncalculator.b.R:1188](../../R/decisioncalculator.b.R#L1188) | Absent class denominators can leave a scenario object present, allowing an invalid ranking. |

#### Code review

- **Quality 3/5.** The count-based interval repair is present. A scenario list can exist even when the comparison statistic is unavailable.
- **Architecture and performance.** `.run()` spans 1,277 lines from [R/decisioncalculator.b.R:261](../../R/decisioncalculator.b.R#L261). Consider separating validation, computation and presentation under equivalence tests.
- **Statistical review.** Interpretation needs correction. **Clinical use.** Resolve the issues below before distribution.
- **Translation.** Partial. 6 blank active Turkish entries with a direct source location. Example at [jamovi/i18n/tr.po:20617](../../jamovi/i18n/tr.po#L20617).

**M1 · MEDIUM · Only one valid cut-off is called best of three.** With `multiplecuts` enabled and `tp1`, `fn1`, `tp2` and `fn2` all zero, each alternative lacks sensitivity [R/decisioncalculator.b.R:1111](../../R/decisioncalculator.b.R#L1111) and Youden J [R/decisioncalculator.b.R:1129](../../R/decisioncalculator.b.R#L1129). The objects can still pass the non-null check [R/decisioncalculator.b.R:1213](../../R/decisioncalculator.b.R#L1213). The vector at [R/decisioncalculator.b.R:1270](../../R/decisioncalculator.b.R#L1270) has only one finite J. [R/decisioncalculator.b.R:1294](../../R/decisioncalculator.b.R#L1294) ranks it and [R/decisioncalculator.b.R:1303](../../R/decisioncalculator.b.R#L1303) describes a three-way victory in the recommendation [R/decisioncalculator.b.R:1345](../../R/decisioncalculator.b.R#L1345). The different-cohort warning at [R/decisioncalculator.b.R:1241](../../R/decisioncalculator.b.R#L1241) does not prevent that ranking. Require at least two comparable estimable values, identify the eligible set and handle ties.

**M2 · LOW · Overflow in an extreme frequency scale.** The four inputs at [jamovi/decisioncalculator.a.yaml:40](../../jamovi/decisioncalculator.a.yaml#L40) have no upper limit. With TP = TN = 9 × 10⁸⁰ and FP = FN = 10⁸⁰ the numerator at [R/decisioncalculator.b.R:682](../../R/decisioncalculator.b.R#L682) is finite. Multiplying four margins before taking the square root overflows. The isolated expression gives MCC 0, while scaling all counts to 9, 9, 1, 1 gives 0.8. Bound unrealistic inputs or rescale this calculation. The full analysis was not executed at this scale.

**Follow-up tools** · `/review-function decisioncalculator` · `/fix-notices decisioncalculator` · `/prepare-translation decisioncalculator`

### decisioncombine

**READY** · Available and common case sets distinguished

[R/decisioncombine.b.R](../../R/decisioncombine.b.R) · [jamovi/decisioncombine.a.yaml](../../jamovi/decisioncombine.a.yaml) · [jamovi/decisioncombine.u.yaml](../../jamovi/decisioncombine.u.yaml) · [jamovi/decisioncombine.r.yaml](../../jamovi/decisioncombine.r.yaml)

3,966 backend lines · 24 non-Data options · 24 named UI nodes · 18 root results · 24 nodes with templates · 4 images · 0 JS lines

#### Security

No reportable finding in the standard A–I screen.

#### jmvcore migration

No mandatory change identified across the six groups.

#### Integration

**Argument behavior.** Gold and test selections start unset. Missing slots and nonconsecutive test choices are checked [R/decisioncombine.b.R:609](../../R/decisioncombine.b.R#L609) and [R/decisioncombine.b.R:649](../../R/decisioncombine.b.R#L649). `showCITables` controls display.

| Selected option | Type | Schema default | Definition |
| --- | --- | --- | --- |
| `test2` | Variable | Unset | [jamovi/decisioncombine.a.yaml:105](../../jamovi/decisioncombine.a.yaml#L105) |
| `test3` | Variable | Unset | [jamovi/decisioncombine.a.yaml:127](../../jamovi/decisioncombine.a.yaml#L127) |
| `showCITables` | Bool | `true` | [jamovi/decisioncombine.a.yaml:169](../../jamovi/decisioncombine.a.yaml#L169) |

**Output population.** Individual summaries can precede a joint complete-case analysis [R/decisioncombine.b.R:525](../../R/decisioncombine.b.R#L525). The selected tests govern table visibility [R/decisioncombine.b.R:310](../../R/decisioncombine.b.R#L310). The saved output uses its fill guard [R/decisioncombine.b.R:570](../../R/decisioncombine.b.R#L570). The plot path begins at [R/decisioncombine.b.R:3035](../../R/decisioncombine.b.R#L3035).

| Selected output | Type | Definition | Review focus |
| --- | --- | --- | --- |
| `combinationTable` | Table | [jamovi/decisioncombine.r.yaml:22](../../jamovi/decisioncombine.r.yaml#L22) | Individual versus joint denominator |

No confirmed dead user option or permanently unpopulated result.

#### Notices coverage

| State or mechanism | Backend | Coverage and limits |
| --- | --- | --- |
| Welcome / INFO | [R/decisioncombine.b.R:598](../../R/decisioncombine.b.R#L598) | The untouched state waits. Partial input receives a named prompt [R/decisioncombine.b.R:609](../../R/decisioncombine.b.R#L609). |
| Reject | [R/decisioncombine.b.R:513](../../R/decisioncombine.b.R#L513) | Configuration failures are routed to the engine. |
| Caution | [R/decisioncombine.b.R:2537](../../R/decisioncombine.b.R#L2537) | Ranking can be unavailable. Resampling uses a local seed [R/decisioncombine.b.R:2501](../../R/decisioncombine.b.R#L2501). |

#### Code review

- **Quality 4/5.** Separate-case analyses and jointly evaluable combinations need distinct denominators. The branches inspected preserve that distinction. No new consequential defect identified.
- **Architecture and performance.** `.run()` spans 99 lines from [R/decisioncombine.b.R:479](../../R/decisioncombine.b.R#L479). The entry point delegates to smaller stages.
- **Statistical review.** No major issue identified in reviewed paths. **Clinical use.** Independent validation remains necessary.
- **Translation.** No blank Turkish entry attributed directly by the catalog. Shared and uncatalogued strings remain outside that count.

**Follow-up tools** · `/check-function-full decisioncombine`

### decisioncompare

**READY** · Paired case counts and dynamic result slots accounted for

[R/decisioncompare.b.R](../../R/decisioncompare.b.R) · [jamovi/decisioncompare.a.yaml](../../jamovi/decisioncompare.a.yaml) · [jamovi/decisioncompare.u.yaml](../../jamovi/decisioncompare.u.yaml) · [jamovi/decisioncompare.r.yaml](../../jamovi/decisioncompare.r.yaml)

4,501 backend lines · 41 non-Data options · 41 named UI nodes · 33 root results · 33 nodes with templates · 6 images · 0 JS lines

#### Security

No reportable finding in the standard A–I screen.

#### jmvcore migration

No mandatory change identified across the six groups.

#### Integration

**Argument behavior.** `statComp` defaults to false. A comparison needs at least two tests. `showValidationContext` reaches a shared writer. The stratification and level choices feed validation.

| Selected option | Type | Schema default | Definition |
| --- | --- | --- | --- |
| `statComp` | Bool | `false` | [jamovi/decisioncompare.a.yaml:423](../../jamovi/decisioncompare.a.yaml#L423) |
| `showValidationContext` | Bool | `false` | [jamovi/decisioncompare.a.yaml:503](../../jamovi/decisioncompare.a.yaml#L503) |

**Output population.** The dynamically indexed `cTable1` through `cTable3` and `epirTable1` through `epirTable3` are populated via [R/decisioncompare.b.R:1422](../../R/decisioncompare.b.R#L1422). Reference text is handled at [R/decisioncompare.b.R:519](../../R/decisioncompare.b.R#L519). Clearing includes prior narrative [R/decisioncompare.b.R:739](../../R/decisioncompare.b.R#L739).

| Selected output | Type | Definition | Review focus |
| --- | --- | --- | --- |
| `comparisonTable` | Table | [jamovi/decisioncompare.r.yaml:211](../../jamovi/decisioncompare.r.yaml#L211) | Paired exclusions |

No confirmed dead user option or permanently unpopulated result.

#### Notices coverage

| State or mechanism | Backend | Coverage and limits |
| --- | --- | --- |
| Prompt / INFO | [R/decisioncompare.b.R:747](../../R/decisioncompare.b.R#L747) | One test with a reference prompts for another. A missing reference relies on the general prompt. |
| Reject | [R/decisioncompare.b.R:848](../../R/decisioncompare.b.R#L848) | Configured errors are rethrown after notice rendering. Pending levels are handled [R/decisioncompare.b.R:1041](../../R/decisioncompare.b.R#L1041). |
| Warning | [R/decisioncompare.b.R:2383](../../R/decisioncompare.b.R#L2383) | Paired exclusions are distinguished from small paired counts [R/decisioncompare.b.R:2989](../../R/decisioncompare.b.R#L2989). |

#### Code review

- **Quality 4/5.** The paired comparison and raw call heatmap use different inputs. The heatmap at [R/decisioncompare.b.R:3866](../../R/decisioncompare.b.R#L3866) does not require a prevalence change to rebuild classifications. No new consequential defect identified.
- **Architecture and performance.** `.run()` spans 196 lines from [R/decisioncompare.b.R:678](../../R/decisioncompare.b.R#L678). Consider separating validation, computation and presentation under equivalence tests.
- **Statistical review.** No major issue identified in reviewed paths. **Clinical use.** Independent validation remains necessary.
- **Translation.** Partial. 5 blank active Turkish entries with a direct source location. Example at [jamovi/i18n/tr.po:31739](../../jamovi/i18n/tr.po#L31739).

**Follow-up tools** · `/check-function-full decisioncompare` · `/prepare-translation decisioncompare`

### decisioncurve

**NEEDS WORK** · Repeated risk columns can enter the comparison family

[R/decisioncurve.b.R](../../R/decisioncurve.b.R) · [jamovi/decisioncurve.a.yaml](../../jamovi/decisioncurve.a.yaml) · [jamovi/decisioncurve.u.yaml](../../jamovi/decisioncurve.u.yaml) · [jamovi/decisioncurve.r.yaml](../../jamovi/decisioncurve.r.yaml)

3,572 backend lines · 43 non-Data options · 43 named UI nodes · 17 root results · 17 nodes with templates · 5 images · 0 JS lines

#### Security

No reportable finding in the standard A–I screen.

#### jmvcore migration

No mandatory change identified across the six groups.

#### Integration

**Argument behavior.** `models` takes a list of risk columns. `modelNames` defaults to empty. `compareModels` and `multiModelComparison` make the pairwise outputs available. The optional plot switches are display controls.

| Selected option | Type | Schema default | Definition |
| --- | --- | --- | --- |
| `models` | Variables | Unset | [jamovi/decisioncurve.a.yaml:63](../../jamovi/decisioncurve.a.yaml#L63) |
| `modelNames` | String | Empty | [jamovi/decisioncurve.a.yaml:80](../../jamovi/decisioncurve.a.yaml#L80) |
| `compareModels` | Bool | `false` | [jamovi/decisioncurve.a.yaml:313](../../jamovi/decisioncurve.a.yaml#L313) |
| `multiModelComparison` | Bool | `false` | [jamovi/decisioncurve.a.yaml:459](../../jamovi/decisioncurve.a.yaml#L459) |

**Output population.** The mean net-benefit and weighted-area comparisons form pairs at [R/decisioncurve.b.R:2411](../../R/decisioncurve.b.R#L2411) and [R/decisioncurve.b.R:2746](../../R/decisioncurve.b.R#L2746). Raw and adjusted p-values go to two different tables. The bootstrap preserves pairing within a contrast.

| Selected output | Type | Definition | Review focus |
| --- | --- | --- | --- |
| `comparisonTable` | Table | [jamovi/decisioncurve.r.yaml:154](../../jamovi/decisioncurve.r.yaml#L154) | Unique source and label pairs |

No confirmed dead user option or permanently unpopulated result.

#### Notices coverage

| State or mechanism | Backend | Coverage and limits |
| --- | --- | --- |
| Prompt / INFO | [R/decisioncurve.b.R:1322](../../R/decisioncurve.b.R#L1322) | A missing level is distinguished from the initial state [R/decisioncurve.b.R:1356](../../R/decisioncurve.b.R#L1356). |
| Reject | [R/decisioncurve.b.R:1431](../../R/decisioncurve.b.R#L1431) | The duplicate check compares display labels. |
| Warning | [R/decisioncurve.b.R:1089](../../R/decisioncurve.b.R#L1089) | Bootstrap failures are surfaced. Independence is discussed [R/decisioncurve.b.R:1997](../../R/decisioncurve.b.R#L1997). |

#### Code review

- **Quality 3/5.** The outcome is coerced to a factor by the R wrapper. A factor cannot pass the numeric prediction check [R/decisioncurve.b.R:1718](../../R/decisioncurve.b.R#L1718). Distinct display labels remain a separate problem.
- **Architecture and performance.** `.run()` spans 894 lines from [R/decisioncurve.b.R:1275](../../R/decisioncurve.b.R#L1275). Consider separating validation, computation and presentation under equivalence tests.
- **Statistical review.** High-priority review. **Clinical use.** Resolve the issues below before distribution.
- **Translation.** Partial. 2 blank active Turkish entries with a direct source location. Example at [jamovi/i18n/tr.po:22246](../../jamovi/i18n/tr.po#L22246).

**D1 · HIGH · Display aliases can conceal a repeated risk column.** The R wrapper at [R/decisioncurve.h.R:1310](../../R/decisioncurve.h.R#L1310) resolves the selection. The local jmvcore 2.7.38 `resolveQuo` preserves repeated entries in a literal vector and `OptionVariables` checks for existence and type without enforcing uniqueness. For a programmatic call on at least ten complete rows, consider `models = c("p","p","q")` with `modelNames = "A,B,C"`. [R/decisioncurve.b.R:891](../../R/decisioncurve.b.R#L891) accepts the three distinct labels and [R/decisioncurve.b.R:1431](../../R/decisioncurve.b.R#L1431) checks those labels only. [R/decisioncurve.b.R:1713](../../R/decisioncurve.b.R#L1713) reads p twice. If passed through unchanged, the comparison family then contains a self-comparison and two versions of p against q. [R/decisioncurve.b.R:2455](../../R/decisioncurve.b.R#L2455) and [R/decisioncurve.b.R:2789](../../R/decisioncurve.b.R#L2789) adjust over that family. As an illustration, [Holm adjustment](https://stat.ethz.ch/R-manual/R-devel/library/stats/html/p.adjust.html) maps one p of 0.02 to 0.02 and two such values plus 1 to 0.06 each for the two small values. With an unavailable third p-value instead, R gives 0.04 each. These are illustrative inputs, not observed module output. Require unique source names independently of aliases and check both tables on repeated and corrected input.

**Follow-up tools** · `/review-function decisioncurve` · `/prepare-translation decisioncurve`

### enhancedROC

**NEEDS WORK** · One-class workload explanations and AUC overflow

[R/enhancedROC.b.R](../../R/enhancedROC.b.R) · [jamovi/enhancedROC.a.yaml](../../jamovi/enhancedROC.a.yaml) · [jamovi/enhancedROC.u.yaml](../../jamovi/enhancedROC.u.yaml) · [jamovi/enhancedROC.r.yaml](../../jamovi/enhancedROC.r.yaml)

6,997 backend lines · 90 non-Data options · 90 named UI nodes · 1 root results · 43 nodes with templates · 12 images · 0 JS lines

#### Security

No reportable finding in the standard A–I screen.

#### jmvcore migration

No mandatory change identified across the six groups.

#### Integration

**Argument behavior.** `validationPanel`, `clinicalImpact` and `validationBootstrap` start off. The frozen path uses the selected reference, common finite scores and fixed cutoffs. For E1 enable the first two, specify both reference levels, higher scores for positives and a fixed cutoff of 0.5. Compare observed prevalence with a projected scenario. Supply model provenance for a frozen cohort.

| Selected option | Type | Schema default | Definition |
| --- | --- | --- | --- |
| `validationPanel` | Bool | `false` | [jamovi/enhancedROC.a.yaml:940](../../jamovi/enhancedROC.a.yaml#L940) |
| `clinicalImpact` | Bool | `false` | [jamovi/enhancedROC.a.yaml:750](../../jamovi/enhancedROC.a.yaml#L750) |
| `useObservedPrevalence` | Bool | `true` | [jamovi/enhancedROC.a.yaml:440](../../jamovi/enhancedROC.a.yaml#L440) |
| `validationBootstrap` | Bool | `false` | [jamovi/enhancedROC.a.yaml:1077](../../jamovi/enhancedROC.a.yaml#L1077) |

**Output population.** The result group has nested tables. `screeningWorkload` and `frozenMetrics` use different paths. The inverse net-benefit label at [jamovi/enhancedROC.r.yaml:1199](../../jamovi/enhancedROC.r.yaml#L1199) conflicts with the undefined-value explanation. Visibility of `nntCalculation` is controlled at [jamovi/enhancedROC.r.yaml:1202](../../jamovi/enhancedROC.r.yaml#L1202).

| Selected output | Type | Definition | Review focus |
| --- | --- | --- | --- |
| `screeningWorkload` | Table | [jamovi/enhancedROC.r.yaml:1320](../../jamovi/enhancedROC.r.yaml#L1320) | Absent reference classes and projected workloads |

No confirmed dead user option or permanently unpopulated result.

#### Notices coverage

| State or mechanism | Backend | Coverage and limits |
| --- | --- | --- |
| Prompt / INFO | [R/enhancedROC.b.R:443](../../R/enhancedROC.b.R#L443) | Missing input precedes role validation. |
| Reject | [R/enhancedROC.b.R:456](../../R/enhancedROC.b.R#L456) | Role conflicts and failed frozen calculations are handled [R/enhancedROC.b.R:469](../../R/enhancedROC.b.R#L469). |
| Warning | [R/enhancedROC.b.R:538](../../R/enhancedROC.b.R#L538) | Duplicate patients are flagged. Optional analyses have separate handling [R/enhancedROC.b.R:869](../../R/enhancedROC.b.R#L869) and [R/enhancedROC.b.R:903](../../R/enhancedROC.b.R#L903). |

#### Code review

- **Quality 3/5.** Common-case accounting is useful. Interpret results in the retained population. The issues concern a specific AUC calculation and the explanation of absent classes, with no inference about the accuracy of other ROC engines.
- **Architecture and performance.** `.run()` spans 489 lines from [R/enhancedROC.b.R:375](../../R/enhancedROC.b.R#L375). Consider separating validation, computation and presentation under equivalence tests.
- **Statistical review.** High-priority review. **Clinical use.** Resolve the issues below before distribution.
- **Translation.** Partial. 7 blank active Turkish entries with a direct source location. Example at [jamovi/i18n/tr.po:27599](../../jamovi/i18n/tr.po#L27599).

**E1 · HIGH · Single-class validation can display a perfect predictive value or a false explanation.** Include both reference levels and make all control scores missing. Keep two positives with scores 0.8 and 0.9 at cutoff 0.5. [R/enhancedROC-validation.R:74](../../R/enhancedROC-validation.R#L74) leaves only cases. [R/utils-diagnostic-validation.R:134](../../R/utils-diagnostic-validation.R#L134) deliberately suppresses predictive values. But [R/enhancedROC-validation.R:286](../../R/enhancedROC-validation.R#L286) and [R/utils-diagnostic-validation.R:73](../../R/utils-diagnostic-validation.R#L73) give observed TP = 2, FP = 0 and PPV = 1. That fraction describes the retained rows only. It cannot establish prospective predictive performance. At a projected prevalence of 0.10 the unknown specificity leaves FP and PPV unavailable despite positive calls. [R/enhancedROC.b.R:481](../../R/enhancedROC.b.R#L481), [R/enhancedROC.b.R:1436](../../R/enhancedROC.b.R#L1436) and [R/enhancedROC.b.R:1589](../../R/enhancedROC.b.R#L1589) attribute the blank to no positive calls. Keep observed counts, align suppression across tables and distinguish absent strata, unknown rates and zero calls. Mirror the test with only controls. Also align the “number needed to treat” note [R/enhancedROC.b.R:1587](../../R/enhancedROC.b.R#L1587) with the inverse net-benefit definition [R/enhancedROC.b.R:6518](../../R/enhancedROC.b.R#L6518).

**E2 · MEDIUM · Frozen AUC can fail for large cohorts.** [R/enhancedROC-validation.R:135](../../R/enhancedROC-validation.R#L135) calls the rank calculation [R/utils-diagnostic-validation.R:120](../../R/utils-diagnostic-validation.R#L120) and [R/utils-diagnostic-validation.R:123](../../R/utils-diagnostic-validation.R#L123). Isolated R check with 50,000 TRUE and 50,000 FALSE values gives integer class sums. Their product 2,500,000,000 exceeds the signed integer limit, returns NA and makes the conditional invalid. The outer error path is [R/enhancedROC.b.R:469](../../R/enhancedROC.b.R#L469). Coerce the counts to doubles before products and test both sides of the boundary with tied and perfectly separated scores. See R documentation for [sum](https://stat.ethz.ch/R-manual/R-devel/library/base/html/sum.html) and [arithmetic](https://stat.ethz.ch/R-manual/R-devel/library/base/html/Arithmetic.html).

**E3 · LOW · A partition label does not subset a validation cohort.** [R/enhancedROC-validation.R:57](../../R/enhancedROC-validation.R#L57), [R/enhancedROC-validation.R:106](../../R/enhancedROC-validation.R#L106) and [R/enhancedROC-validation.R:221](../../R/enhancedROC-validation.R#L221) check patient overlap but permit pooling across disjoint partitions. This is a misuse risk. [vignettes/meddecide-enhancedroc-comprehensive.Rmd:804](../../vignettes/meddecide-enhancedroc-comprehensive.Rmd#L804) documents it. When multiple labels survive, explicitly identify pooled estimates and tell users where to filter for a held-out estimate.

**Follow-up tools** · `/review-function enhancedROC` · `/fix-notices enhancedROC` · `/prepare-translation enhancedROC`

### kappaSizeCI

**NEEDS WORK** · Lower-limit assurance claim ignores the binding limit

[R/kappaSizeCI.b.R](../../R/kappaSizeCI.b.R) · [jamovi/kappaSizeCI.a.yaml](../../jamovi/kappaSizeCI.a.yaml) · [jamovi/kappaSizeCI.u.yaml](../../jamovi/kappaSizeCI.u.yaml) · [jamovi/kappaSizeCI.r.yaml](../../jamovi/kappaSizeCI.r.yaml) · [jamovi/js/kappaSizeCI.events.js](../../jamovi/js/kappaSizeCI.events.js)

1,249 backend lines · 10 non-Data options · 10 named UI nodes · 4 root results · 4 nodes with templates · 0 images · 35 JS lines

#### Security

No reportable finding in the standard A–I screen.

#### jmvcore migration

No mandatory change identified across the six groups.

#### Integration

**Argument behavior.** The anticipated kappa, targets, raters and category proportions drive the planning calculation. The planning caveat appears even with `showExplanations` off.

| Selected option | Type | Schema default | Definition |
| --- | --- | --- | --- |
| `citype` | List | `two_sided` | [jamovi/kappaSizeCI.a.yaml:50](../../jamovi/kappaSizeCI.a.yaml#L50) |
| `kappa0` | Number | `0.6` | [jamovi/kappaSizeCI.a.yaml:66](../../jamovi/kappaSizeCI.a.yaml#L66) |
| `kappaL` | Number | `0.4` | [jamovi/kappaSizeCI.a.yaml:83](../../jamovi/kappaSizeCI.a.yaml#L83) |
| `kappaU` | Number | `0.8` | [jamovi/kappaSizeCI.a.yaml:100](../../jamovi/kappaSizeCI.a.yaml#L100) |

**Output population.** The four result items share the design inputs. Both slopes are considered at [R/kappaSizeCI.b.R:413](../../R/kappaSizeCI.b.R#L413) and the governing limit is considered at [R/kappaSizeCI.b.R:695](../../R/kappaSizeCI.b.R#L695). The unconditional note appears separately.

| Selected output | Type | Definition | Review focus |
| --- | --- | --- | --- |
| `methodology` | Html | [jamovi/kappaSizeCI.r.yaml:10](../../jamovi/kappaSizeCI.r.yaml#L10) | Binding design target |

No confirmed dead user option or permanently unpopulated result.

#### Notices coverage

| State or mechanism | Backend | Coverage and limits |
| --- | --- | --- |
| Setup | [R/kappaSizeCI.b.R:1110](../../R/kappaSizeCI.b.R#L1110) | Parameter-only design with defaults. |
| Reject | [R/kappaSizeCI.b.R:1116](../../R/kappaSizeCI.b.R#L1116) | Input validation runs before estimation. |
| Planning note | [R/kappaSizeCI.b.R:1232](../../R/kappaSizeCI.b.R#L1232) | The probability claim needs to reflect which target drives the sample size. |

#### Code review

- **Quality 3/5.** The distinction between planning and observed agreement is useful. The one-sided probability statement is stronger than the calculation supports.
- **Architecture and performance.** `.run()` spans 138 lines from [R/kappaSizeCI.b.R:1110](../../R/kappaSizeCI.b.R#L1110). Consider separating validation, computation and presentation under equivalence tests.
- **Statistical review.** Interpretation needs correction. **Clinical use.** Resolve the issues below before distribution.
- **Translation.** No blank Turkish entry attributed directly by the catalog. Shared and uncatalogued strings remain outside that count.

**K1 · MEDIUM · Roughly half short of the lower target is not a general result.** [R/kappaSizeCI.b.R:949](../../R/kappaSizeCI.b.R#L949) and [R/kappaSizeCI.b.R:958](../../R/kappaSizeCI.b.R#L958) conflate an estimate below the anticipated kappa with a lower confidence limit below its target. For two balanced binary raters, anticipated kappa 0.60 and two-sided targets 0.10 and 0.61, the fixed-proportion goodness-of-fit contribution per subject from [R/utils-kappasize.R:47](../../R/utils-kappasize.R#L47) simplifies to `(0.60 - rho)^2 / (1 - rho^2)`. It is 0.252525 at the lower target and 0.0001593 at the upper one. The upper target requires far more subjects. A small downward fluctuation need not miss the lower target. Condition the note on the binding limit and avoid an assurance probability without estimating it. Check also whether the sparse-cell diagnostic at [R/kappaSizeCI.b.R:182](../../R/kappaSizeCI.b.R#L182) uses the same proportions when the restricted fit at [R/kappaSizeCI.b.R:413](../../R/kappaSizeCI.b.R#L413) governs.

**Follow-up tools** · `/review-function kappaSizeCI` · `/fix-notices kappaSizeCI`

### kappaSizeFixedN

**NEEDS WORK** · Planning bounds described as observed evidence

[R/kappaSizeFixedN.b.R](../../R/kappaSizeFixedN.b.R) · [jamovi/kappaSizeFixedN.a.yaml](../../jamovi/kappaSizeFixedN.a.yaml) · [jamovi/kappaSizeFixedN.u.yaml](../../jamovi/kappaSizeFixedN.u.yaml) · [jamovi/kappaSizeFixedN.r.yaml](../../jamovi/kappaSizeFixedN.r.yaml) · [jamovi/js/kappaSizeFixedN.events.js](../../jamovi/js/kappaSizeFixedN.events.js)

834 backend lines · 8 non-Data options · 8 named UI nodes · 4 root results · 4 nodes with templates · 0 images · 35 JS lines

#### Security

No reportable finding in the standard A–I screen.

#### jmvcore migration

No mandatory change identified across the six groups.

#### Integration

**Argument behavior.** Fixed N, anticipated agreement and proportions determine the expected bound. `showExplanations` is off by default.

| Selected option | Type | Schema default | Definition |
| --- | --- | --- | --- |
| `n` | Integer | `100` | [jamovi/kappaSizeFixedN.a.yaml:115](../../jamovi/kappaSizeFixedN.a.yaml#L115) |
| `props` | String | `0.20, 0.80` | [jamovi/kappaSizeFixedN.a.yaml:68](../../jamovi/kappaSizeFixedN.a.yaml#L68) |
| `showExplanations` | Bool | `false` | [jamovi/kappaSizeFixedN.a.yaml:128](../../jamovi/kappaSizeFixedN.a.yaml#L128) |

**Output population.** The note, summary and explanatory text use the expected bound. Check the display of the normalized proportions against the calculation. The expected-cell check at [R/kappaSizeFixedN.b.R:811](../../R/kappaSizeFixedN.b.R#L811) uses the selected bound.

| Selected output | Type | Definition | Review focus |
| --- | --- | --- | --- |
| `text2` | Preformatted | [jamovi/kappaSizeFixedN.r.yaml:34](../../jamovi/kappaSizeFixedN.r.yaml#L34) | Conditional interpretation and proportions |

No confirmed dead user option or permanently unpopulated result.

#### Notices coverage

| State or mechanism | Backend | Coverage and limits |
| --- | --- | --- |
| Setup | [R/kappaSizeFixedN.b.R:636](../../R/kappaSizeFixedN.b.R#L636) | Parameter-only design. |
| Reject | [R/kappaSizeFixedN.b.R:665](../../R/kappaSizeFixedN.b.R#L665) | Proportions are validated and normalized. See also [R/kappaSizeFixedN.b.R:544](../../R/kappaSizeFixedN.b.R#L544). |
| Warning | [R/kappaSizeFixedN.b.R:768](../../R/kappaSizeFixedN.b.R#L768) | Fallback or unavailable alternatives need explicit attribution. See [R/kappaSizeFixedN.b.R:730](../../R/kappaSizeFixedN.b.R#L730) and [R/kappaSizeFixedN.b.R:828](../../R/kappaSizeFixedN.b.R#L828). |

#### Code review

- **Quality 3/5.** An expected confidence limit is conditional on the design inputs. The more careful explanation at [R/kappaSizeFixedN.b.R:467](../../R/kappaSizeFixedN.b.R#L467) should govern every headline and remedy.
- **Architecture and performance.** `.run()` spans 198 lines from [R/kappaSizeFixedN.b.R:636](../../R/kappaSizeFixedN.b.R#L636). Consider separating validation, computation and presentation under equivalence tests.
- **Statistical review.** Interpretation needs correction. **Clinical use.** Resolve the issues below before distribution.
- **Translation.** No blank Turkish entry attributed directly by the catalog. Shared and uncatalogued strings remain outside that count.

**F1 · MEDIUM · A design calculation cannot establish what the study excludes.** [R/kappaSizeFixedN.b.R:322](../../R/kappaSizeFixedN.b.R#L322), [R/kappaSizeFixedN.b.R:349](../../R/kappaSizeFixedN.b.R#L349), [R/kappaSizeFixedN.b.R:357](../../R/kappaSizeFixedN.b.R#L357) and [R/kappaSizeFixedN.b.R:803](../../R/kappaSizeFixedN.b.R#L803) use “cannot demonstrate agreement”, “cannot support a reliability claim” or “The study excludes” for an expected bound. With two balanced binary raters, N = 30 and one-sided alpha = 0.05, the goodness-of-fit statistic at zero reduces to N times kappa squared. At 0.2 and 0.6 it is 1.2 and 10.8, on opposite sides of the 2.706 cutoff for this same N. Qualify the conclusion by anticipated performance. Distinguish the descriptive 0.40 convention from a study-specific reliability criterion and explain the error-rate cost before mentioning a change in alpha.

**F2 · LOW · The explanation can echo unnormalized inputs.** Trace [R/kappaSizeFixedN.b.R:597](../../R/kappaSizeFixedN.b.R#L597), [R/kappaSizeFixedN.b.R:658](../../R/kappaSizeFixedN.b.R#L658), [R/kappaSizeFixedN.b.R:742](../../R/kappaSizeFixedN.b.R#L742) and [R/kappaSizeFixedN.b.R:771](../../R/kappaSizeFixedN.b.R#L771) with the explanation on and proportions 0.20 and 0.8005. Normalization gives 0.19990005 and 0.80009995. Show the proportions actually used or label the original input and normalization separately.

**Follow-up tools** · `/review-function kappaSizeFixedN` · `/fix-notices kappaSizeFixedN`

### kappaSizePower

**READY** · Binary simulation is approximate and seed controlled

[R/kappaSizePower.b.R](../../R/kappaSizePower.b.R) · [jamovi/kappaSizePower.a.yaml](../../jamovi/kappaSizePower.a.yaml) · [jamovi/kappaSizePower.u.yaml](../../jamovi/kappaSizePower.u.yaml) · [jamovi/kappaSizePower.r.yaml](../../jamovi/kappaSizePower.r.yaml) · [jamovi/js/kappaSizePower.events.js](../../jamovi/js/kappaSizePower.events.js)

736 backend lines · 7 non-Data options · 7 named UI nodes · 4 root results · 4 nodes with templates · 0 images · 35 JS lines

#### Security

No reportable finding in the standard A–I screen.

#### jmvcore migration

No mandatory change identified across the six groups.

#### Integration

**Argument behavior.** Parameters set the null, alternative and target power. Simulated refinement is specific to binary designs [R/kappaSizePower.b.R:662](../../R/kappaSizePower.b.R#L662). The design calculation also supports more categories.

| Selected option | Type | Schema default | Definition |
| --- | --- | --- | --- |
| `power` | Number | `0.8` | [jamovi/kappaSizePower.a.yaml:131](../../jamovi/kappaSizePower.a.yaml#L131) |
| `outcome` | List | `2` | [jamovi/kappaSizePower.a.yaml:32](../../jamovi/kappaSizePower.a.yaml#L32) |
| `raters` | List | `2` | [jamovi/kappaSizePower.a.yaml:103](../../jamovi/kappaSizePower.a.yaml#L103) |

**Output population.** The four items include the engine summary. [R/kappaSizePower.b.R:421](../../R/kappaSizePower.b.R#L421) presents an approximate alternative where available. The simulated power and the published calculation need different labels.

| Selected output | Type | Definition | Review focus |
| --- | --- | --- | --- |
| `text2` | Preformatted | [jamovi/kappaSizePower.r.yaml:49](../../jamovi/kappaSizePower.r.yaml#L49) | Simulation precision |

No confirmed dead user option or permanently unpopulated result.

#### Notices coverage

| State or mechanism | Backend | Coverage and limits |
| --- | --- | --- |
| Setup | [R/kappaSizePower.b.R:445](../../R/kappaSizePower.b.R#L445) | Parameter-only inputs. |
| Reject | [R/kappaSizePower.b.R:455](../../R/kappaSizePower.b.R#L455) | Design validation precedes computation. See [R/kappaSizePower.b.R:562](../../R/kappaSizePower.b.R#L562) and [R/kappaSizePower.b.R:602](../../R/kappaSizePower.b.R#L602). |
| Caution | [R/kappaSizePower.b.R:687](../../R/kappaSizePower.b.R#L687) | Simulated shortfall and finite-sample limitations are discussed [R/kappaSizePower.b.R:276](../../R/kappaSizePower.b.R#L276) and [R/kappaSizePower.b.R:701](../../R/kappaSizePower.b.R#L701). |

#### Code review

- **Quality 4/5.** The capped search is a heuristic with a displayed power check. The review did not establish a wrong default design. The printed engine summary [R/kappaSizePower.b.R:634](../../R/kappaSizePower.b.R#L634) can remain in English even if catalog coverage is complete.
- **Architecture and performance.** `.run()` spans 291 lines from [R/kappaSizePower.b.R:445](../../R/kappaSizePower.b.R#L445). Consider separating validation, computation and presentation under equivalence tests.
- **Statistical review.** No major issue identified in reviewed paths. **Clinical use.** Independent validation remains necessary.
- **Translation.** No blank Turkish entry attributed directly by the catalog. Shared and uncatalogued strings remain outside that count.

**P1 · LOW · Expose the simulation stopping reason.** [R/kappaSizePower.b.R:121](../../R/kappaSizePower.b.R#L121) through [R/kappaSizePower.b.R:140](../../R/kappaSizePower.b.R#L140) aim at min(target + 0.01, 0.999), allow a tolerance of 0.015 and return the last candidate after five steps even outside tolerance. For target 0.80 the nominal stopping band includes 0.795. The trigger at [R/kappaSizePower.b.R:667](../../R/kappaSizePower.b.R#L667) concerns the original estimate. Label a capped search as such, show achieved power and flag a shortfall for the returned candidate. No failed candidate was observed in this static review.

**Follow-up tools** · `/review-function kappaSizePower` · `/prepare-translation kappaSizePower`

### lassologistic

**NEEDS WORK** · Missing predictors and calibration failures can be misdescribed

[R/lassologistic.b.R](../../R/lassologistic.b.R) · [jamovi/lassologistic.a.yaml](../../jamovi/lassologistic.a.yaml) · [jamovi/lassologistic.u.yaml](../../jamovi/lassologistic.u.yaml) · [jamovi/lassologistic.r.yaml](../../jamovi/lassologistic.r.yaml)

3,264 backend lines · 29 non-Data options · 29 named UI nodes · 20 root results · 20 nodes with templates · 3 images · 0 JS lines

#### Security

No reportable finding in the standard A–I screen.

#### jmvcore migration

No mandatory change identified across the six groups.

#### Integration

**Argument behavior.** `penalty` defaults to LASSO. `suitabilityCheck` defaults on and `bootstrapValidation` is optional. The method determines part of the suitability text [R/lassologistic.b.R:786](../../R/lassologistic.b.R#L786).

| Selected option | Type | Schema default | Definition |
| --- | --- | --- | --- |
| `penalty` | List | `lasso` | [jamovi/lassologistic.a.yaml:65](../../jamovi/lassologistic.a.yaml#L65) |
| `suitabilityCheck` | Bool | `true` | [jamovi/lassologistic.a.yaml:137](../../jamovi/lassologistic.a.yaml#L137) |
| `bootstrapValidation` | Bool | `false` | [jamovi/lassologistic.a.yaml:146](../../jamovi/lassologistic.a.yaml#L146) |

**Output population.** `suitabilityReport` at [jamovi/lassologistic.r.yaml:35](../../jamovi/lassologistic.r.yaml#L35) does not list `penalty` for invalidation. Confirm that toggling the penalty refreshes the text. Saved predictions use the row mapping [R/lassologistic.b.R:370](../../R/lassologistic.b.R#L370) and [R/lassologistic.b.R:682](../../R/lassologistic.b.R#L682). Test valid, empty and restored inputs against [jamovi/lassologistic.r.yaml:389](../../jamovi/lassologistic.r.yaml#L389).

| Selected output | Type | Definition | Review focus |
| --- | --- | --- | --- |
| `suitabilityReport` | Table | [jamovi/lassologistic.r.yaml:20](../../jamovi/lassologistic.r.yaml#L20) | Predictor exclusions and calibration |

No confirmed dead user option or permanently unpopulated result.

#### Notices coverage

| State or mechanism | Backend | Coverage and limits |
| --- | --- | --- |
| Welcome / INFO | [R/lassologistic.b.R:129](../../R/lassologistic.b.R#L129) | A single predictor or pending input receives guidance [R/lassologistic.b.R:210](../../R/lassologistic.b.R#L210) and [R/lassologistic.b.R:224](../../R/lassologistic.b.R#L224). |
| Reject | [R/lassologistic.b.R:561](../../R/lassologistic.b.R#L561) | Insufficient rows and events are handled [R/lassologistic.b.R:587](../../R/lassologistic.b.R#L587). |
| Warning | [R/lassologistic.b.R:326](../../R/lassologistic.b.R#L326) | The removed-predictor reason can be inaccurate. Bootstrap failures are counted [R/lassologistic.b.R:2530](../../R/lassologistic.b.R#L2530). |

#### Code review

- **Quality 3/5.** Row alignment and explicit failures are strengths. Input checks need to distinguish undefined variance from an invariant predictor. Recheck both selected terms and saved predictions after correcting data.
- **Architecture and performance.** `.run()` spans 245 lines from [R/lassologistic.b.R:164](../../R/lassologistic.b.R#L164). Consider separating validation, computation and presentation under equivalence tests.
- **Statistical review.** Interpretation needs correction. **Clinical use.** Resolve the issues below before distribution.
- **Translation.** Partial. 8 blank active Turkish entries with a direct source location. Example at [jamovi/i18n/tr.po:20034](../../jamovi/i18n/tr.po#L20034).

**L1 · LOW · The constant-predictor warning can conceal missing data.** [R/lassologistic.b.R:506](../../R/lassologistic.b.R#L506) through [R/lassologistic.b.R:526](../../R/lassologistic.b.R#L526) classify missing variance and zero variance together. A predictor with no observed values or only one has undefined sample variance. It is removed before complete-case filtering. With two other usable predictors the fit can continue and [R/lassologistic.b.R:326](../../R/lassologistic.b.R#L326) says every case had the same value. Show the count observed and distinguish insufficient observations from constant values. An initial concern about infinite values was discounted. In the local jmvcore 2.7.38 implementation, `Analysis$init` checks data and `OptionVariables` defaults to rejecting infinity. [R/lassologistic.h.R:58](../../R/lassologistic.h.R#L58) does not override that guard.

**L2 · MEDIUM · The calibration note assumes a single failure reason.** [R/lassologistic.b.R:2447](../../R/lassologistic.b.R#L2447) through [R/lassologistic.b.R:2464](../../R/lassologistic.b.R#L2464) clip probabilities before estimating a slope. The apparent-slope branch explicitly distinguishes separation. Nonconvergence can still leave a varying predictor with no apparent slope, and separation can invalidate all replicate slopes. [R/lassologistic.b.R:2502](../../R/lassologistic.b.R#L2502) and [R/lassologistic.b.R:2515](../../R/lassologistic.b.R#L2515) can attribute these missing slopes to constant predictions. Preserve the actual reason even when zero slopes are usable. Check the summary at [R/lassologistic.b.R:3241](../../R/lassologistic.b.R#L3241) as well.

**Follow-up tools** · `/review-function lassologistic` · `/check-function-full lassologistic` · `/fix-notices lassologistic` · `/prepare-translation lassologistic`

### nogoldstandard

**NEEDS WORK** · Degenerate percentile limits overinterpreted

[R/nogoldstandard.b.R](../../R/nogoldstandard.b.R) · [jamovi/nogoldstandard.a.yaml](../../jamovi/nogoldstandard.a.yaml) · [jamovi/nogoldstandard.u.yaml](../../jamovi/nogoldstandard.u.yaml) · [jamovi/nogoldstandard.r.yaml](../../jamovi/nogoldstandard.r.yaml)

2,594 backend lines · 19 non-Data options · 19 named UI nodes · 11 root results · 11 nodes with templates · 1 images · 0 JS lines

#### Security

No reportable finding in the standard A–I screen.

#### jmvcore migration

No mandatory change identified across the six groups.

#### Integration

**Argument behavior.** The five paired test and positive-level selectors are resolved dynamically [R/nogoldstandard.b.R:159](../../R/nogoldstandard.b.R#L159) and [R/nogoldstandard.b.R:485](../../R/nogoldstandard.b.R#L485). The default `latent_class` method requires a third test.

| Selected option | Type | Schema default | Definition |
| --- | --- | --- | --- |
| `method` | List | `latent_class` | [jamovi/nogoldstandard.a.yaml:142](../../jamovi/nogoldstandard.a.yaml#L142) |
| `test3` | Variable | Unset | [jamovi/nogoldstandard.a.yaml:83](../../jamovi/nogoldstandard.a.yaml#L83) |
| `bootstrap` | Bool | `false` | [jamovi/nogoldstandard.a.yaml:167](../../jamovi/nogoldstandard.a.yaml#L167) |

**Output population.** `conditional_dependence` at [jamovi/nogoldstandard.r.yaml:241](../../jamovi/nogoldstandard.r.yaml#L241) lacks `bootstrap` in the clearing list although its seed note depends on it [R/nogoldstandard.b.R:856](../../R/nogoldstandard.b.R#L856). Toggle bootstrap and inspect that note. Verify incomplete positive-level selections do not reuse prior results.

| Selected output | Type | Definition | Review focus |
| --- | --- | --- | --- |
| `conditional_dependence` | Table | [jamovi/nogoldstandard.r.yaml:241](../../jamovi/nogoldstandard.r.yaml#L241) | Seed notes and intervals |

No confirmed dead user option or permanently unpopulated result.

#### Notices coverage

| State or mechanism | Backend | Coverage and limits |
| --- | --- | --- |
| Prompt | [R/nogoldstandard.b.R:136](../../R/nogoldstandard.b.R#L136) | The setup instructions cover the initial state. A single configured test can return quietly [R/nogoldstandard.b.R:459](../../R/nogoldstandard.b.R#L459). |
| Reject | [R/nogoldstandard.b.R:532](../../R/nogoldstandard.b.R#L532) | Latent class and penalized EM require three tests. |
| Caution | [R/nogoldstandard.b.R:721](../../R/nogoldstandard.b.R#L721) | Interval warnings are available. The stated reason for a collapsed interval is too strong. |

#### Code review

- **Quality 3/5.** The guard against selecting the same variable twice is useful. Distinguish fit identification, empirical resampling variability and precision in reporting.
- **Architecture and performance.** `.run()` spans 360 lines from [R/nogoldstandard.b.R:438](../../R/nogoldstandard.b.R#L438). Consider separating validation, computation and presentation under equivalence tests.
- **Statistical review.** Interpretation needs correction. **Clinical use.** Resolve the issues below before distribution.
- **Translation.** No blank Turkish entry attributed directly by the catalog. Shared and uncatalogued strings remain outside that count.

**N1 · MEDIUM · Equal percentile endpoints do not imply identical estimates.** [R/nogoldstandard.b.R:1974](../../R/nogoldstandard.b.R#L1974) through [R/nogoldstandard.b.R:1984](../../R/nogoldstandard.b.R#L1984) suppress an interval for a gap below 1e-9. [R/nogoldstandard.b.R:735](../../R/nogoldstandard.b.R#L735) says that every resample gave the same value. With 99 zeros and one 1 the 2.5th and 97.5th sample percentiles are both zero, yet the estimates vary. Describe the collapsed limits or check the full finite range before asserting constancy. Test all-identical and rare-outlier vectors.

**N2 · LOW · Third test is only conditionally optional.** [jamovi/nogoldstandard.u.yaml:32](../../jamovi/nogoldstandard.u.yaml#L32), [jamovi/nogoldstandard.a.yaml:90](../../jamovi/nogoldstandard.a.yaml#L90) and [R/nogoldstandard.b.R:300](../../R/nogoldstandard.b.R#L300) can suggest two tests suffice for the default method. Later instructions [R/nogoldstandard.b.R:368](../../R/nogoldstandard.b.R#L368) and [R/nogoldstandard.b.R:378](../../R/nogoldstandard.b.R#L378) and rejection [R/nogoldstandard.b.R:531](../../R/nogoldstandard.b.R#L531) make the actual requirement clear. State the minimum beside the method selection and prompt when only one test is complete.

**Follow-up tools** · `/review-function nogoldstandard` · `/check-function-full nogoldstandard` · `/fix-notices nogoldstandard`

### psychopdaROC

**NEEDS WORK** · Paired DeLong eligibility and missing optional intervals

[R/psychopdaROC.b.R](../../R/psychopdaROC.b.R) · [jamovi/psychopdaROC.a.yaml](../../jamovi/psychopdaROC.a.yaml) · [jamovi/psychopdaROC.u.yaml](../../jamovi/psychopdaROC.u.yaml) · [jamovi/psychopdaROC.r.yaml](../../jamovi/psychopdaROC.r.yaml)

7,043 backend lines · 84 non-Data options · 81 named UI nodes · 36 root results · 49 nodes with templates · 12 images · 0 JS lines

#### Security

**S1 · [D MEDIUM]** [R/psychopdaROC.b.R:2621](../../R/psychopdaROC.b.R#L2621) inserts column names from a variable selector into a coded-marker notice. [R/psychopdaROC.b.R:311](../../R/psychopdaROC.b.R#L311) through [R/psychopdaROC.b.R:319](../../R/psychopdaROC.b.R#L319) normalize newlines only. The cell and title handling at [R/utils.R:326](../../R/utils.R#L326) does not establish that this body is safe for every renderer. Follow the same plain-text policy as [R/utils-native-notices.R:11](../../R/utils-native-notices.R#L11), [R/utils-native-notices.R:64](../../R/utils-native-notices.R#L64) and [R/agreement.b.R:34](../../R/agreement.b.R#L34). Verify that ordinary labels containing comparison symbols remain readable. This is a defensive rendering inconsistency. Client behavior and exploitability were not tested.

```r
          self$results$add(notice)
        }
        notice$set(type, gsub("[\r\n]+", " ", msg))
        notice$setVisible(TRUE)
```

Follow up with `/security-audit-function psychopdaROC` under category D, output text rendering.

#### jmvcore migration

No mandatory change identified across the six groups.

#### Integration

**Argument behavior.** `delongTest` needs at least two markers. A subgroup is optional. See [jamovi/psychopdaROC.a.yaml:799](../../jamovi/psychopdaROC.a.yaml#L799), [jamovi/psychopdaROC.a.yaml:1024](../../jamovi/psychopdaROC.a.yaml#L1024) and [jamovi/psychopdaROC.a.yaml:1041](../../jamovi/psychopdaROC.a.yaml#L1041) for three hidden compatibility options. The inference method also affects a meta-analysis note.

| Selected option | Type | Schema default | Definition |
| --- | --- | --- | --- |
| `delongTest` | Bool | `false` | [jamovi/psychopdaROC.a.yaml:429](../../jamovi/psychopdaROC.a.yaml#L429) |
| `bootstrapCI` | Bool | `false` | [jamovi/psychopdaROC.a.yaml:625](../../jamovi/psychopdaROC.a.yaml#L625) |
| `aucInference` | List | `logit` | [jamovi/psychopdaROC.a.yaml:113](../../jamovi/psychopdaROC.a.yaml#L113) |

**Output population.** The comparison table and printed summary share results. `metaAnalysisTable` at [jamovi/psychopdaROC.r.yaml:966](../../jamovi/psychopdaROC.r.yaml#L966) omits `aucInference` from its clearing list although the method note reads it at [R/psychopdaROC.b.R:6504](../../R/psychopdaROC.b.R#L6504). Check toggles and reruns. Bootstrap rows depend on which computations return an object.

| Selected output | Type | Definition | Review focus |
| --- | --- | --- | --- |
| `delongComparisonTable` | Table | [jamovi/psychopdaROC.r.yaml:375](../../jamovi/psychopdaROC.r.yaml#L375) | Effective paired sample and requested intervals |

No confirmed dead user option or permanently unpopulated result. Compatibility options without a normal control include `correlationROCs`, `heterogeneityTest`, `overrideMetaAnalysisWarning`.

#### Notices coverage

| State or mechanism | Backend | Coverage and limits |
| --- | --- | --- |
| Pending / INFO | [R/psychopdaROC.b.R:2395](../../R/psychopdaROC.b.R#L2395) | The run control and pending class levels [R/psychopdaROC.b.R:2461](../../R/psychopdaROC.b.R#L2461) have separate states. |
| Reject | [R/psychopdaROC.b.R:2490](../../R/psychopdaROC.b.R#L2490) | Per-marker checks do not protect the paired denominator. |
| Warning | [R/psychopdaROC.b.R:3429](../../R/psychopdaROC.b.R#L3429) | Small strata are discussed after the comparison. See R1 and R2 for earlier failure modes. |

#### Code review

- **Quality 3/5.** The code recognizes that marker comparisons are paired. Feasibility must be checked on precisely those pairs before either engine is entered. The text and table should agree on precision and failure status.
- **Architecture and performance.** `.run()` spans 1,919 lines from [R/psychopdaROC.b.R:2381](../../R/psychopdaROC.b.R#L2381). Consider separating validation, computation and presentation under equivalence tests.
- **Statistical review.** High-priority review. **Clinical use.** Resolve the issues below before distribution.
- **Translation.** Partial. 22 blank active Turkish entries with a direct source location. Example at [jamovi/i18n/tr.po:10888](../../jamovi/i18n/tr.po#L10888).

**R1 · HIGH · Per-marker counts do not ensure a valid paired comparison.** With DeLong on and no subgroup, give both markers values for four positive cases. Of four controls, let only the first two have X and only the last two have Y. Each marker meets [R/psychopdaROC.b.R:1264](../../R/psychopdaROC.b.R#L1264). The complete-case intersection has four positives and no controls. [R/psychopdaROC.b.R:3277](../../R/psychopdaROC.b.R#L3277) gives the overall stratum a null label. The skip at [R/psychopdaROC.b.R:3302](../../R/psychopdaROC.b.R#L3302) requires a non-null label. [R/psychopdaROC.b.R:5416](../../R/psychopdaROC.b.R#L5416) checks only positives before [R/psychopdaROC.b.R:5434](../../R/psychopdaROC.b.R#L5434) calls pROC. Following a failure, [R/psychopdaROC.b.R:3330](../../R/psychopdaROC.b.R#L3330) tries the fallback. Its control count at [R/psychopdaROC.b.R:1832](../../R/psychopdaROC.b.R#L1832) is zero, normalization at [R/psychopdaROC.b.R:1863](../../R/psychopdaROC.b.R#L1863) divides by zero and the loop at [R/psychopdaROC.b.R:1881](../../R/psychopdaROC.b.R#L1881) uses `1:0`, which in R is 1, 0. Reversing missingness can instead prompt a misleading positive-level error. Check both common class counts before both engines, including one surviving observation per class where variance cannot be estimated. Preserve valid individual results, state paired counts and withhold unsupported tests. Test with and without subgroups and verify recovery. The exact desktop failure state is unobserved.

**R2 · MEDIUM · Requested intervals can disappear on a calculation failure.** [R/psychopdaROC.b.R:1071](../../R/psychopdaROC.b.R#L1071) through [R/psychopdaROC.b.R:1082](../../R/psychopdaROC.b.R#L1082) turn a failed partial-AUC bootstrap interval into missing endpoints. [R/psychopdaROC.b.R:1165](../../R/psychopdaROC.b.R#L1165) can omit the AUC element entirely. [R/psychopdaROC.b.R:3829](../../R/psychopdaROC.b.R#L3829) iterates returned metrics. Surface the marker, requested metric and failure reason even when some other metrics succeed. Distinguish an unrequested interval from one that failed.

**R3 · LOW · Printed pairwise probabilities can look exactly zero.** [R/psychopdaROC.b.R:5609](../../R/psychopdaROC.b.R#L5609) through [R/psychopdaROC.b.R:5623](../../R/psychopdaROC.b.R#L5623) round the entire comparison block before formatting, including small p-values. Retain numeric precision for inference and use threshold-aware formatting for presentation. Translate the remaining literal section headings.

**Follow-up tools** · `/security-audit-function psychopdaROC` · `/review-function psychopdaROC` · `/check-function-full psychopdaROC` · `/fix-notices psychopdaROC` · `/prepare-translation psychopdaROC`

### sequentialtests

**READY** · Conditional independence and retesting costs are explicit

[R/sequentialtests.b.R](../../R/sequentialtests.b.R) · [jamovi/sequentialtests.a.yaml](../../jamovi/sequentialtests.a.yaml) · [jamovi/sequentialtests.u.yaml](../../jamovi/sequentialtests.u.yaml) · [jamovi/sequentialtests.r.yaml](../../jamovi/sequentialtests.r.yaml) · [jamovi/js/sequentialtests.events.js](../../jamovi/js/sequentialtests.events.js)

1,995 backend lines · 16 non-Data options · 16 named UI nodes · 13 root results · 13 nodes with templates · 5 images · 132 JS lines

#### Security

No reportable finding in the standard A–I screen.

#### jmvcore migration

No mandatory change identified across the six groups.

#### Integration

**Argument behavior.** The two sets of sensitivity and specificity inputs and the selected strategy determine the combined rule. Presets are resolved at [R/sequentialtests.b.R:93](../../R/sequentialtests.b.R#L93). `show_cost_analysis` enables cost validation.

| Selected option | Type | Schema default | Definition |
| --- | --- | --- | --- |
| `strategy` | List | `serial_positive` | [jamovi/sequentialtests.a.yaml:133](../../jamovi/sequentialtests.a.yaml#L133) |
| `show_cost_analysis` | Bool | `false` | [jamovi/sequentialtests.a.yaml:185](../../jamovi/sequentialtests.a.yaml#L185) |
| `preset` | List | `custom` | [jamovi/sequentialtests.a.yaml:35](../../jamovi/sequentialtests.a.yaml#L35) |

**Output population.** The retested population [R/sequentialtests.b.R:501](../../R/sequentialtests.b.R#L501) and total cost [R/sequentialtests.b.R:578](../../R/sequentialtests.b.R#L578) reflect the strategy. Rendering state for the five plots is prepared at [R/sequentialtests.b.R:1095](../../R/sequentialtests.b.R#L1095). The rates for parallel and serial-negative testing can agree even though the number tested twice differs.

| Selected output | Type | Definition | Review focus |
| --- | --- | --- | --- |
| `cost_analysis_table` | Table | [jamovi/sequentialtests.r.yaml:163](../../jamovi/sequentialtests.r.yaml#L163) | Retested population and cost |

No confirmed dead user option or permanently unpopulated result.

#### Notices coverage

| State or mechanism | Backend | Coverage and limits |
| --- | --- | --- |
| Defaults | [R/sequentialtests.b.R:58](../../R/sequentialtests.b.R#L58) | Parameter-only example. |
| Reject | [R/sequentialtests.b.R:62](../../R/sequentialtests.b.R#L62) | Enabled costs must be finite and nonnegative. See also [R/sequentialtests.b.R:589](../../R/sequentialtests.b.R#L589). |
| Caution | [R/sequentialtests.b.R:173](../../R/sequentialtests.b.R#L173) | Method-specific warnings and the independence assumption [R/sequentialtests.b.R:1129](../../R/sequentialtests.b.R#L1129) are visible. |

#### Code review

- **Quality 4/5.** Under conditional independence the serial-positive sensitivity is the product of sensitivities. The parallel sensitivity is one minus the product of false-negative rates. The corresponding specificity expressions at [R/sequentialtests.b.R:280](../../R/sequentialtests.b.R#L280) agree. No new consequential defect identified.
- **Architecture and performance.** `.run()` spans 1,095 lines from [R/sequentialtests.b.R:58](../../R/sequentialtests.b.R#L58). Consider separating validation, computation and presentation under equivalence tests.
- **Statistical review.** No major issue identified in reviewed paths. **Clinical use.** Independent validation remains necessary.
- **Translation.** Partial. 1 blank active Turkish entries with a direct source location. Example at [jamovi/i18n/tr.po:12075](../../jamovi/i18n/tr.po#L12075).

**Follow-up tools** · `/check-function-full sequentialtests` · `/prepare-translation sequentialtests`

## Cross-cutting issues

The clearest recurring problem is a mismatch between what was estimable and what the user is told. It can affect an unavailable interval, the number of valid alternatives, a theoretical planning limit or a combination rule. For release, check the wording against the denominator and the actual method on every affected path.

| Class | Shipped | Unshipped D/P/T | Analyses |
| --- | --- | --- | --- |
| High-priority clinical, input or statistical concerns | 4 | 0 | [agreement](#agreement), [decisioncurve](#decisioncurve), [enhancedROC](#enhancedroc), [psychopdaROC](#psychopdaroc) |
| Denominators or eligibility after filtering | 3 | 0 | [decisioncalculator](#decisioncalculator), [enhancedROC](#enhancedroc), [psychopdaROC](#psychopdaroc) |
| Planning or calibration claims beyond the evidence | 3 | 0 | [agreement](#agreement), [kappaSizeCI](#kappasizeci), [kappaSizeFixedN](#kappasizefixedn) |
| Statistical examples or interpretation of a combined rule | 2 | 0 | [agreement](#agreement), [cotest](#cotest) |
| Missing or inaccurate status or explanatory notices | 9 | 0 | [agreement](#agreement), [cotest](#cotest), [decisioncalculator](#decisioncalculator), [enhancedROC](#enhancedroc), [kappaSizeCI](#kappasizeci), [kappaSizeFixedN](#kappasizefixedn), [lassologistic](#lassologistic), [nogoldstandard](#nogoldstandard), [psychopdaROC](#psychopdaroc) |
| Optional inference failures or ambiguous reasons | 3 | 0 | [lassologistic](#lassologistic), [nogoldstandard](#nogoldstandard), [psychopdaROC](#psychopdaroc) |
| Arithmetic range or precision risks | 4 | 0 | [agreement](#agreement), [decisioncalculator](#decisioncalculator), [enhancedROC](#enhancedroc), [psychopdaROC](#psychopdaroc) |
| Potential note or label invalidation gaps | 3 | 0 | [lassologistic](#lassologistic), [nogoldstandard](#nogoldstandard), [psychopdaROC](#psychopdaroc) |
| Direct Turkish catalog gaps | 10 | 0 | [agreement](#agreement), [cotest](#cotest), [decision](#decision), [decisioncalculator](#decisioncalculator), [decisioncompare](#decisioncompare), [decisioncurve](#decisioncurve), [enhancedROC](#enhancedroc), [lassologistic](#lassologistic), [psychopdaROC](#psychopdaroc), [sequentialtests](#sequentialtests) |
| Large .run methods, over 120 physical lines | 14 | 0 | [agreement](#agreement), [cotest](#cotest), [decision](#decision), [decisioncalculator](#decisioncalculator), [decisioncompare](#decisioncompare), [decisioncurve](#decisioncurve), [enhancedROC](#enhancedroc), [kappaSizeCI](#kappasizeci), [kappaSizeFixedN](#kappasizefixedn), [kappaSizePower](#kappasizepower), [lassologistic](#lassologistic), [nogoldstandard](#nogoldstandard), [psychopdaROC](#psychopdaroc), [sequentialtests](#sequentialtests) |
| D MEDIUM notice body handling | 1 | 0 | [psychopdaROC](#psychopdaroc) |
| Required jmvcore migrations | 0 | 0 |  |
| Confirmed dead option or wholly unwritten result | 0 | 0 |  |
| Demonstrated stale result | 0 | 0 |  |

### Finding register

Counts here apply to individual findings. The dashboard counts analyses. Each ID appears once. Across the nonsecurity findings there are 4 HIGH, 10 MEDIUM and 8 LOW. S1 is tracked separately.

| ID | Priority | Analysis | Finding | Shipped | Unshipped D/P/T |
| --- | --- | --- | --- | --- | --- |
| A1 | HIGH | [agreement](#agreement) | Unsupported calibration instruction | 1 | 0 |
| D1 | HIGH | [decisioncurve](#decisioncurve) | Display aliases can conceal a repeated risk column | 1 | 0 |
| E1 | HIGH | [enhancedROC](#enhancedroc) | Single-class validation can display a perfect predictive value or a false explanation | 1 | 0 |
| R1 | HIGH | [psychopdaROC](#psychopdaroc) | Per-marker counts do not ensure a valid paired comparison | 1 | 0 |
| A2 | MEDIUM | [agreement](#agreement) | Worked ICC and rank interpretation | 1 | 0 |
| A3 | MEDIUM | [agreement](#agreement) | Assay endpoints and equivalence | 1 | 0 |
| C1 | MEDIUM | [cotest](#cotest) | Uninformative rule does not imply two uninformative tests | 1 | 0 |
| E2 | MEDIUM | [enhancedROC](#enhancedroc) | Frozen AUC can fail for large cohorts | 1 | 0 |
| F1 | MEDIUM | [kappaSizeFixedN](#kappasizefixedn) | A design calculation cannot establish what the study excludes | 1 | 0 |
| K1 | MEDIUM | [kappaSizeCI](#kappasizeci) | Roughly half short of the lower target is not a general result | 1 | 0 |
| L2 | MEDIUM | [lassologistic](#lassologistic) | The calibration note assumes a single failure reason | 1 | 0 |
| M1 | MEDIUM | [decisioncalculator](#decisioncalculator) | Only one valid cut-off is called best of three | 1 | 0 |
| N1 | MEDIUM | [nogoldstandard](#nogoldstandard) | Equal percentile endpoints do not imply identical estimates | 1 | 0 |
| R2 | MEDIUM | [psychopdaROC](#psychopdaroc) | Requested intervals can disappear on a calculation failure | 1 | 0 |
| S1 | D MEDIUM | [psychopdaROC](#psychopdaroc) | D · inconsistent plain-text handling in native notices | 1 | 0 |
| A4 | LOW | [agreement](#agreement) | Partial selection and planning limits | 1 | 0 |
| E3 | LOW | [enhancedROC](#enhancedroc) | A partition label does not subset a validation cohort | 1 | 0 |
| F2 | LOW | [kappaSizeFixedN](#kappasizefixedn) | The explanation can echo unnormalized inputs | 1 | 0 |
| L1 | LOW | [lassologistic](#lassologistic) | The constant-predictor warning can conceal missing data | 1 | 0 |
| M2 | LOW | [decisioncalculator](#decisioncalculator) | Overflow in an extreme frequency scale | 1 | 0 |
| N2 | LOW | [nogoldstandard](#nogoldstandard) | Third test is only conditionally optional | 1 | 0 |
| P1 | LOW | [kappaSizePower](#kappasizepower) | Expose the simulation stopping reason | 1 | 0 |
| R3 | LOW | [psychopdaROC](#psychopdaroc) | Printed pairwise probabilities can look exactly zero | 1 | 0 |

### Translation and state

The Turkish file [jamovi/i18n/tr.po](../../jamovi/i18n/tr.po) has 8,087 active entries and 92 obsolete entries. Of the active entries, 1,433 have blank translations and none are fuzzy. The catalog attributes 1,413 blanks to individual analyses and 20 to other or shared locations. Agreement accounts for 1,340. Source extraction and PO/JSON synchronization passed. Coverage is a separate check. Also review printed English in [R/kappaSizePower.b.R:634](../../R/kappaSizePower.b.R#L634) and [R/psychopdaROC.b.R:5609](../../R/psychopdaROC.b.R#L5609).

No dangling `clearWith` keys were found. Three secondary notes or labels deserve rerun tests. Change the penalty on an existing suitability report, change bootstrap use with the conditional-dependence table visible, and change the inference method with the ROC meta-analysis table visible. Check the displayed note, then save and reopen the result. Each has a writer, so missing explicit dependencies alone cannot demonstrate stale content.

## Remediation playbook

1. **Protect the analysis cohort.** Use `/review-function psychopdaROC`, `/review-function enhancedROC`, `/review-function decisioncurve` and `/review-function lassologistic`. Freeze the fixtures in R1, E1–E2, D1 and L1. Capture the behavior of the current candidate first. Check individual, paired and effective sample counts, the adjustment family, missing estimates, retained rows and source labels. Compare repaired estimates with independent arithmetic. Exercise valid → invalid → valid without recreating the analysis.
2. **Check clinical teaching and planning.** Run `/review-function agreement`, `/review-function kappaSizeCI`, `/review-function kappaSizeFixedN` and `/review-function kappaSizePower`. Check the ICC form, CCC quantities, assay units, study-specific margins and the governing planning bound. Have the clinical wording reviewed independently.
3. **Correct explanations.** Review `/review-function cotest`, `/review-function decisioncalculator` and `/review-function nogoldstandard`. Use the analysis-specific `/fix-notices` commands listed above for affected outputs. Include missing individual classes, one eligible alternative, ties, percentile collapse and optional-step failure. Confirm a reason stays attached to the correct metric.
4. **Review rendering.** Use `/security-audit-function psychopdaROC` for S1 and check the native notice contract. No HIGH security item was identified. No source changes were made.
5. **Finish documentation and translation checks.** Reconcile the README, NEWS, affected tutorials and [vignettes/20-workbook-guide.Rmd](../../vignettes/20-workbook-guide.Rmd) with the corrected behavior. Start with `/prepare-translation agreement` and review the other listed catalogs and literal print output. Regenerate through the normal source workflow.
6. **Requalify the release.** Make repairs in the umbrella and regenerate the production sibling. Run focused regressions, the installed suite and `/check-module meddecide --profile release`. Rebuild the archive and repeat the manifest and checksum comparisons. Use the [workbook checker](../../scripts/check-workbooks.py) plus a fresh desktop session. Open each lesson from the Data Library, change the relevant arguments, verify the output and annotations, and save and reopen the changed examples. Replace the release hashes only after that verification. A new binary requires fresh evidence.

## Appendix · guides consulted

The guide names refer to the audit skill’s bundled `guides/` directory.

| Guide | Use in this review |
| --- | --- |
| `jamovi_library_review_guide.md` | Release gates, accountable denominators and evidence scope |
| `jamovi_notices_guide.md` | Incomplete input, rejection, optional failure and notice text |
| `jamovi_formula_guide.md` | Variable names, formula construction and compatibility |
| `jamovi_tables_guide.md` | Population, notes, numeric cells and clearing dependencies |
| `jamovi_plots_guide.md` | State, rendering and visibility checks |
| `jamovi_i18n_guide.md` | Extraction, complete phrases and translation catalog checks |

This audit adds one local Markdown report. It does not alter the package or constitute clinical approval or a library submission.
