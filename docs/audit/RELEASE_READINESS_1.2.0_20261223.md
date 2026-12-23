# meddecide 1.2.0 release review, 2026-12-23

This is a second review of the 15 shipped analyses before submission to the jamovi library. It
follows the [2026-12-20 review](RELEASE_READINESS_1.2.0_20261220.md) and looks for statistical,
logical and clinical errors by running the analyses against published examples, closed-form
results and other R packages. Fixes were made in `ClinicoPathJamoviModule` and copied here with
`_updateModules.R`.

## Findings and corrections

| Analysis | Severity | Finding | Correction |
| --- | --- | --- | --- |
| `agreement` | High | Weighted, subgroup, cluster and all-pairs kappa showed an interval of 0.000 to 0.000 when one rater used a single category. `vcd::Kappa` returns a standard error near 1e-8, not 0. | The interval is blank below a tolerance of 1e-6. |
| `agreement` | High | The ICC(2,k) confidence interval was wrong: `irr::icc` counts the number of raters twice. Shrout and Fleiss (1979): 0.039 to 0.929 shown, 0.071 to 0.927 correct. | ICC(2,1) limits stepped up with the Spearman-Brown formula. The estimate was already correct. |
| `agreement` | Medium | Average-rater ICCs below -1 were changed to -1 and blamed on codes such as 999. | The value is shown, with a note to check for a reversed scale. |
| `agreement` | Medium | Zero-width intervals for Krippendorff's alpha, Robinson's A and the grade-boundary table. | Blank, with a note. |
| `agreement` | Medium | Guide text was wrong on Lin's CCC with a narrow range, on the ICC with a constant offset, and on HER2 0 versus 1+. | Rewritten. |
| `agreement` | Low | Impossible or mislabelled worked examples; Light's and Fleiss' kappa compared the wrong way round; one reference that could not be found; unhelpful messages when every rating is the same. | Corrected; reference replaced with Warrens (2010), *J Classif* 27:322-332. A HER2 attribution that could not be verified was removed. |
| `psychopdaROC` | High | A subgroup with too few cases stopped with "object 'groupName' not found". | The message names the subgroup and the class. |
| `psychopdaROC` | Medium | The bootstrap table reported an infinite Youden cutoff as performance. | Blank, with a note. |
| `decisioncompare` | Medium | No warning when a test did worse than chance, the usual sign of a reversed positive level. | Warning when the whole 95% interval of Youden's J is below 0. |
| `decisioncompare` | Medium | PPV and NPV of 0 or 1 in strata with one reference class; zero-cell corrected likelihood ratios not disclosed in the copy-ready report. | Blank cells and an explicit statement. |
| `enhancedROC` | Low | The notice about a skipped Hosmer-Lemeshow test gave the wrong reason when risks were tied. | The number of remaining risk groups is given. |
| `decisioncurve` | Low | A rule that was negative for every patient was refused although its positive level was declared. | Accepted. |
| `kappaSizeFixedN`, `kappaSizePower` | Low | Advice to enrich the series when no category was rare; percentages gave an unclear error. | Advice limited to rare categories; the message shows the expected format. |
| `agreement`, `decisioncompare`, `psychopdaROC` | Low | A label with `<` before a letter, such as `<LOD`, showed blank in some tables and titles. | Shown as `< LOD`. |
| `decisioncombine`, `lassologistic` | Low | A 120% axis mark; a footnote that said LASSO for ridge and elastic net fits. | Corrected. |

No numerical error was found in `cotest`, `decision`, `decisioncalculator`, `kappaSizeCI`,
`nogoldstandard` or `sequentialtests`.

## Verification

| Check | Result |
| --- | --- |
| New regression tests | 16 tests in `test-meddecide-release-1-2-0-review-2.R`. 15 fail on the code before their fix and pass now; the 16th tests a new helper. |
| Source test suite | 2,332 pass, 0 fail, 1 skip (the Turkish catalog test, which needs an installed package). |
| `R CMD check` | `Status: OK`, run with `--no-manual` and without building vignettes. |
| Vignettes | Every code chunk was run against the installed package. The only chunks that do not run use the hypothetical data of the comprehensive guide, or the digital pathology files, which are not in this repository. |
| Release gate, smoke test, namespace check | 0 blocking and 0 advisory; pass; pass. |
| Translation | 28 new or reworded sentences translated into Turkish; none left to carry. |
| jamovi 28.19.0 | Built and installed. All 25 saved analyses in the nine example workbooks were opened and 22 recalculated with a checkbox or number change; both `psychopdaROC` analyses were run with the Run button. Results match the saved ones, except one reworded LASSO footnote. `lassologistic_pannen.omv` was saved again; its data are unchanged. The label fix came after this and was checked on the final build: a two-reader file with a `<LOD` category shows `< LOD` in the frequency table. The workbooks were not reopened on the final build. |

Build: `meddecide_1.2.0.jmo`, macOS Apple Silicon, SHA-256
`ba4e5d2b26dbce94988b8823d715f6168c911934219aac9dd688c1c250480174`.

## Limits of this review

- The `nogoldstandard` workbook was still running its bootstrap when the comparison was made, so
  its recalculated results were not compared in jamovi. Its analysis code did not change.
- The corrected cases were checked with tests in R, not by building each one in the jamovi
  window.
- About 1,470 of the longer guide sentences, mostly in Interrater Reliability, have no Turkish
  translation and appear in English.
- The hierarchical kappa models were not compared with an independent fit.
- Numerical agreement does not establish clinical validity in a new population.

## Remaining release steps

Commit both repositories, then push the meddecide `master` branch. Do not create the `v1.2.0` tag by
hand: `.github/workflows/release.yaml` tags the version and publishes the GitHub release from the
NEWS.md section, and it skips the release if the tag already exists. Then tell the jamovi team,
because a push alone does not publish an update in the jamovi library.
