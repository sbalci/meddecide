# Interobserver reliability beyond a single kappa

## When to use this

A reliability study almost never ends with one number. You report an
overall Fleiss’ kappa, a reviewer asks *“which two readers actually
disagreed?”* and *“which diagnostic category is dragging the agreement
down?”*, and suddenly a single summary statistic is not enough.
Interobserver studies of structured reporting systems - the Yokohama
System for Reporting Breast cytopathology (YSRB), the Milan system, the
Bethesda system, ISUP grading - routinely pair the overall kappa with
two supplementary tables:

- **Table I - every rater pair.** Cohen’s kappa for each of the
  $`\binom{k}{2}`$ reader pairs, with a confidence interval and a
  significance test. This is how you spot an outlier reader whose
  pairwise kappas are systematically lower than everyone else’s.
- **Table II - every category.** A per-category agreement rate that
  answers *“when readers land on category c, how often do they all
  agree?”* This is how you find the diagnostic bottleneck - typically
  the “atypical / suspicious” middle category.

The `agreement` analysis produces both, alongside the overall kappa,
from the same set of rater columns.

## A synthetic YSRB-like dataset

The real study data are not redistributable, so we simulate a dataset
with the same shape: 99 cases, four readers, and five ordinal YSRB
categories (I = insufficient, II = benign, III = atypical, IV =
suspicious, V = malignant) with the characteristic heavily-benign
marginal distribution.

\
[`library`](https://rdrr.io/r/base/library.html)`(`[`meddecide`](https://github.com/sbalci/ClinicoPathJamoviModule/)`)`\
\
[`set.seed`](https://rdrr.io/r/base/Random.html)`(``2024``)`\
`n``     ``<-`` ``99`\
`cats``  ``<-`` `[`c`](https://rdrr.io/r/base/c.html)`(``"I"``, ``"II"``, ``"III"``, ``"IV"``, ``"V"``)`\
`prob``  ``<-`` `[`c`](https://rdrr.io/r/base/c.html)`(``0.05``, ``0.75``, ``0.05``, ``0.04``, ``0.11``)``   ``# mostly benign, as in real cytology`\
`truth`` ``<-`` `[`sample`](https://rdrr.io/r/base/sample.html)`(``cats``, ``n``, replace ``=`` ``TRUE``, prob ``=`` ``prob``)`\
\
`# Each reader agrees with the latent truth most of the time, otherwise slips to`\
`# an adjacent category. Reader 4 is a little noisier than the rest.`\
`slip`` ``<-`` ``function``(``x``)`` ``{`\
`  ``i`` ``<-`` `[`match`](https://rdrr.io/r/base/match.html)`(``x``, ``cats``)`\
`  ``cats``[`[`pmin`](https://rdrr.io/r/base/Extremes.html)`(`[`length`](https://rdrr.io/r/base/length.html)`(``cats``)``, `[`pmax`](https://rdrr.io/r/base/Extremes.html)`(``1``, ``i`` ``+`` `[`sample`](https://rdrr.io/r/base/sample.html)`(`[`c`](https://rdrr.io/r/base/c.html)`(``-``1``, ``1``)``, ``1``)``)``)``]`\
`}`\
`reader`` ``<-`` ``function``(``p_agree``)`` ``{`\
`  `[`vapply`](https://rdrr.io/r/base/lapply.html)`(``truth``, ``function``(``t``)`` ``if`` ``(`[`runif`](https://rdrr.io/r/stats/Uniform.html)`(``1``)`` ``<`` ``p_agree``)`` ``t`` ``else`` ``slip``(``t``)``, `[`character`](https://rdrr.io/r/base/character.html)`(``1``)``)`\
`}`\
\
`ysrb`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  Reader1 ``=`` ``reader``(``0.92``)``,`\
`  Reader2 ``=`` ``reader``(``0.90``)``,`\
`  Reader3 ``=`` ``reader``(``0.91``)``,`\
`  Reader4 ``=`` ``reader``(``0.84``)``,`\
`  stringsAsFactors ``=`` ``FALSE`\
`)`\
`ysrb``[``]`` ``<-`` `[`lapply`](https://rdrr.io/r/base/lapply.html)`(``ysrb``, ``factor``, levels ``=`` ``cats``, ordered ``=`` ``TRUE``)`\
\
`knitr``::`[`kable`](https://rdrr.io/pkg/knitr/man/kable.html)`(`[`head`](https://rdrr.io/r/utils/head.html)`(``ysrb``)``, caption ``=`` ``"First few cases (4 readers, YSRB category)"``)`

| Reader1 | Reader2 | Reader3 | Reader4 |
|:--------|:--------|:--------|:--------|
| V       | V       | V       | V       |
| II      | II      | II      | II      |
| II      | II      | II      | III     |
| II      | II      | II      | II      |
| II      | II      | III     | II      |
| II      | II      | II      | III     |

First few cases (4 readers, YSRB category) {.table}

## Run the analysis

We turn on the all-pairs table, the per-category item-modal table, and a
Bonferroni correction for the $`\binom{4}{2} = 6`$ pairwise tests.

\
`res`` ``<-`` `[`agreement`](https://www.serdarbalci.com/meddecide/reference/agreement.md)`(`\
`  data                   ``=`` ``ysrb``,`\
`  vars                   ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Reader1"``, ``"Reader2"``, ``"Reader3"``, ``"Reader4"``)``,`\
`  allPairsKappa          ``=`` ``TRUE``,`\
`  itemModalCategoryAgreement ``=`` ``TRUE``,`\
`  multipleTestCorrection ``=`` ``"bonferroni"`\
`)`

### Overall agreement

\
`knitr``::`[`kable`](https://rdrr.io/pkg/knitr/man/kable.html)`(``res``$``irrtable``$``asDF``, digits ``=`` ``3``,`\
`             caption ``=`` ``"Overall agreement (Fleiss' kappa across all four readers)"``)`

|     | method    | subjects | raters | peragree | kappa | ci_lower | ci_upper |     z |   p |
|:----|:----------|---------:|-------:|---------:|------:|---------:|---------:|------:|----:|
| “1” | Fleiss’ κ |       99 |      4 |   60.606 | 0.571 |    0.453 |    0.689 | 9.609 |   0 |

Overall agreement (Fleiss’ kappa across all four readers) {.table}

The overall kappa tells you the readers agree appreciably better than
chance, but it hides *where* the agreement comes from and *where* it
breaks down.

## Table I - All-pairs Cohen’s kappa

\
`allpairs`` ``<-`` ``res``$``allPairsKappaTable``$``asDF`\
`knitr``::`[`kable`](https://rdrr.io/pkg/knitr/man/kable.html)`(`\
`  ``allpairs``[``, `[`c`](https://rdrr.io/r/base/c.html)`(``"rater_a"``, ``"rater_b"``, ``"n"``, ``"peragree"``, ``"kappa"``,`\
`               ``"ci_lower"``, ``"ci_upper"``, ``"p_adj"``)``]``,`\
`  digits ``=`` ``3``,`\
`  col.names ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Reader A"``, ``"Reader B"``, ``"n"``, ``"Obs. agree"``, ``"Kappa"``,`\
`                ``"CI lower"``, ``"CI upper"``, ``"p (Bonf.)"``)``,`\
`  caption ``=`` ``"Cohen's kappa for every reader pair, with 95% CI."`\
`)`

|       | Reader A | Reader B |   n | Obs. agree | Kappa | CI lower | CI upper | p (Bonf.) |
|:------|:---------|:---------|----:|-----------:|------:|---------:|---------:|----------:|
| “1_2” | Reader1  | Reader2  |  99 |      0.848 | 0.674 |    0.528 |    0.819 |         0 |
| “1_3” | Reader1  | Reader3  |  99 |      0.848 | 0.669 |    0.524 |    0.814 |         0 |
| “1_4” | Reader1  | Reader4  |  99 |      0.747 | 0.500 |    0.345 |    0.656 |         0 |
| “2_3” | Reader2  | Reader3  |  99 |      0.818 | 0.613 |    0.464 |    0.762 |         0 |
| “2_4” | Reader2  | Reader4  |  99 |      0.747 | 0.510 |    0.355 |    0.665 |         0 |
| “3_4” | Reader3  | Reader4  |  99 |      0.737 | 0.486 |    0.330 |    0.642 |         0 |

Cohen’s kappa for every reader pair, with 95% CI. {.table}

Two points worth stressing about this table:

- **The confidence intervals are computed from the non-null asymptotic
  standard error** (via
  [`vcd::Kappa`](https://rdrr.io/pkg/vcd/man/Kappa.html)), so they agree
  with
  [`psych::cohen.kappa()`](https://rdrr.io/pkg/psych/man/kappa.html) and
  are *wider* - i.e. honest - compared with intervals built from the
  kappa/z test statistic, which uses the standard error under the null
  hypothesis of no agreement. A too-narrow CI would overstate precision.
- **Pairs involving the noisier Reader 4** sit at the bottom of the
  kappa ranking. In a real study this is exactly the signal that prompts
  targeted re-training rather than a blanket “agreement was moderate”
  conclusion.

## Table II - Agreement by modal category

For each case we take the modal (most common) reading across the four
readers, then, within each category, average the case-level agreement
rate. A 4/4 case scores 1.00, a 3/1 split scores 0.75, and a 2/2 split
has no unique mode and is excluded.

\
`modal`` ``<-`` ``res``$``itemModalAgreementTable``$``asDF`\
`knitr``::`[`kable`](https://rdrr.io/pkg/knitr/man/kable.html)`(`\
`  ``modal``,`\
`  digits ``=`` ``3``,`\
`  col.names ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Modal category"``, ``"Cases"``, ``"Mean agreement"``,`\
`                ``"CI lower"``, ``"CI upper"``)``,`\
`  caption ``=`` ``"Within-case agreement, by the case's modal category."`\
`)`

|       | Modal category | Cases | Mean agreement | CI lower | CI upper |
|:------|:---------------|------:|---------------:|---------:|---------:|
| “I”   | I              |     2 |          1.000 |       NA |       NA |
| “II”  | II             |    76 |          0.898 |    0.867 |    0.929 |
| “III” | III            |     5 |          0.850 |    0.730 |    0.970 |
| “IV”  | IV             |     4 |          0.938 |    0.815 |    1.000 |
| “V”   | V              |     9 |          0.917 |    0.835 |    0.998 |

Within-case agreement, by the case’s modal category. {.table}

The benign category (II) carries most of the cases and shows high,
tightly estimated agreement. The rarer categories (I, III, IV) are
represented by only a handful of modal cases, so their agreement
estimates are unstable and their confidence intervals are wide - a
reminder that a per-category mean is only as trustworthy as its cell
count. In a real, larger YSRB or Milan series this same table is where
the atypical/suspicious middle categories typically reveal themselves as
the agreement bottleneck; here it mainly illustrates that you should
read sparse-category rows with their CIs, not their point estimates.

## Two cautions the analysis flags for you

**The kappa paradox.** When a category is rare, kappa can be
paradoxically low even when observed agreement is high. If any category
is sparse, the analysis attaches a note to the overall table suggesting
the prevalence-robust alternatives it also offers - Gwet’s AC1/AC2 and
PABAK - as sensitivity analyses. Enable those (and `bootstrapCI`) when
your marginal distribution is as lopsided as a typical benign-dominated
cytology series.

**Multiplicity.** With $`k`$ readers you run $`\binom{k}{2}`$ pairwise
tests - 6 for four readers, 15 for six. The
`Multiple Testing Correction` option (Bonferroni, Benjamini-Hochberg, or
Holm) adds an adjusted-p column to Table I so you do not read six raw
p-values as if they were one.

## Reproducibility

\
[`sessionInfo`](https://rdrr.io/r/utils/sessionInfo.html)`(``)`

    ## R version 4.6.0 (2026-04-24)
    ## Platform: aarch64-apple-darwin23
    ## Running under: macOS 27.3
    ## 
    ## Matrix products: default
    ## BLAS:   /Library/Frameworks/R.framework/Versions/4.6/Resources/lib/libRblas.0.dylib 
    ## LAPACK: /Library/Frameworks/R.framework/Versions/4.6/Resources/lib/libRlapack.dylib;  LAPACK version 3.12.1
    ## 
    ## locale:
    ## [1] C.UTF-8/C.UTF-8/C.UTF-8/C/C.UTF-8/C.UTF-8
    ## 
    ## time zone: Europe/Istanbul
    ## tzcode source: internal
    ## 
    ## attached base packages:
    ## [1] stats     graphics  grDevices utils     datasets  methods   base     
    ## 
    ## other attached packages:
    ## [1] meddecide_1.2.0
    ## 
    ## loaded via a namespace (and not attached):
    ##   [1] vcd_1.4-14              RColorBrewer_1.1-3      rstudioapi_0.19.0      
    ##   [4] jsonlite_2.0.0          shape_1.4.6.1           magrittr_2.0.5         
    ##   [7] nloptr_2.2.1            farver_2.1.2            rmarkdown_2.32         
    ##  [10] fs_2.1.0                ragg_1.5.2              vctrs_0.7.3            
    ##  [13] minqa_1.2.8             irr_0.85                cutpointr_1.2.1        
    ##  [16] askpass_1.2.1           htmltools_0.5.9         forcats_1.0.1          
    ##  [19] haven_2.5.5             cellranger_1.1.0        pROC_1.19.1            
    ##  [22] caret_7.0-1             sass_0.4.10             parallelly_1.48.0      
    ##  [25] KernSmooth_2.23-27      bslib_0.12.0            htmlwidgets_1.6.4      
    ##  [28] desc_1.4.3              plyr_1.8.9              rootSolve_1.8.2.4      
    ##  [31] zoo_1.9-0               lubridate_1.9.5         cachem_1.1.0           
    ##  [34] uuid_1.2-2              lifecycle_1.0.5         iterators_1.0.14       
    ##  [37] pkgconfig_2.0.3         Matrix_1.7-6            R6_2.6.1               
    ##  [40] fastmap_1.2.0           rbibutils_2.4.1         future_1.75.0          
    ##  [43] numDeriv_2016.8-1.1     digest_0.6.39           Exact_3.3              
    ##  [46] colorspace_2.1-3        patchwork_1.3.2         textshaping_1.0.5      
    ##  [49] timechange_0.4.0        httr_1.4.9              compiler_4.6.0         
    ##  [52] proxy_0.4-29            fontquiver_0.2.1        withr_3.0.3            
    ##  [55] pander_0.6.6            S7_0.2.2                DBI_1.3.0              
    ##  [58] BiasedUrn_2.0.12        MASS_7.3-66             lava_1.9.3             
    ##  [61] openssl_2.4.2           scatterplot3d_0.3-45    classInt_0.4-11        
    ##  [64] epiR_2.0.96             gld_2.6.8               ModelMetrics_1.2.2.2   
    ##  [67] tools_4.6.0             units_1.0-1             lmtest_0.9-40          
    ##  [70] otel_0.2.0              zip_3.0.2               future.apply_1.20.2    
    ##  [73] nnet_7.3-21             glue_1.8.1              nlme_3.1-171           
    ##  [76] grid_4.6.0              sf_1.1-2                reshape2_1.4.5         
    ##  [79] generics_0.1.4          lpSolve_5.6.23          recipes_1.4.0          
    ##  [82] gtable_0.3.6            tzdb_0.5.0              class_7.3-24           
    ##  [85] tidyr_1.3.2             data.table_1.18.6.1     lmom_3.3               
    ##  [88] hms_1.1.4               xml2_1.6.0              foreach_1.5.2          
    ##  [91] pillar_1.11.1           stringr_1.6.0           splines_4.6.0          
    ##  [94] dplyr_1.2.1             lattice_0.23-1          survival_3.8-12        
    ##  [97] tidyselect_1.2.1        fontLiberation_0.1.0    kappaSize_1.2          
    ## [100] knitr_1.52              reformulas_0.4.4        fontBitstreamVera_0.1.1
    ## [103] stats4_4.6.0            xfun_0.61               expm_1.0-1             
    ## [106] hardhat_1.4.3           jmvcore_2.7.38          timeDate_4052.112      
    ## [109] stringi_1.8.9           yaml_2.3.12             boot_1.3-32            
    ## [112] evaluate_1.0.5          codetools_0.2-20        officer_0.7.6          
    ## [115] irrCAC_1.4              gdtools_0.5.1           tibble_3.3.1           
    ## [118] cli_3.6.6               rpart_4.1.27            Rdpack_2.6.6           
    ## [121] DescTools_0.99.60       systemfonts_1.3.2       jquerylib_0.1.4        
    ## [124] Rcpp_1.1.2              readxl_1.5.0.1          globals_0.19.1         
    ## [127] parallel_4.6.0          pkgdown_2.2.1           gower_1.0.2            
    ## [130] ggplot2_4.0.3           readr_2.2.0             lme4_2.0-6             
    ## [133] listenv_1.0.0           glmnet_5.0              mvtnorm_1.4-2          
    ## [136] lmerTest_3.2-1          ipred_0.9-16            scales_1.4.0           
    ## [139] prodlim_2026.03.11      e1071_1.7-17            purrr_1.2.2            
    ## [142] fANCOVA_0.6-1           flextable_0.10.1        rlang_1.3.0            
    ## [145] poLCA_1.6.0.2
