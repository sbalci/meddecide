# ROC Curve Analysis

This article is a short introduction to ROC analysis with **Advanced ROC
Analysis**
([`psychopdaROC()`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md),
**meddecide \> ROC**). For more examples see the [comprehensive
guide](https://www.serdarbalci.com/meddecide/articles/meddecide-psychopdaroc-comprehensive.md).
For a clinically oriented alternative see [Clinical ROC
Analysis](https://www.serdarbalci.com/meddecide/articles/meddecide-enhancedroc-comprehensive.md).

For a paired comparison, list each marker once in `dependentVars`. With
two distinct markers, the single raw and Holm-adjusted p-values agree.
With three distinct markers, inspect all three pairs. When grouping by
site, the adjustment applies separately within each site.

## Data

The package includes 20 teaching observations with a marker (`value`)
and a binary reference outcome (`class`). Each row represents an
independent observation.

\
[`library`](https://rdrr.io/r/base/library.html)`(`[`meddecide`](https://github.com/sbalci/ClinicoPathJamoviModule/)`)`\
`df_roc`` ``<-`` `[`read.csv`](https://rdrr.io/r/utils/read.table.html)`(`[`system.file`](https://rdrr.io/r/base/system.file.html)`(``"extdata"``, ``"roc_example.csv"``, package ``=`` ``"meddecide"``)``)`\
[`table`](https://rdrr.io/r/base/table.html)`(``df_roc``$``class``)`\
`#> `\
`#> neg pos `\
`#>  10  10`

## ROC curve and AUC

Pass column names as strings and specify both outcome levels. The
default direction treats scores at or above the cut-point as positive.
Use `direction = "<="` when lower values indicate the positive class.
Choose this direction from the meaning of the marker before inspecting
the data.

\
`roc_res`` ``<-`` `[`psychopdaROC`](https://www.serdarbalci.com/meddecide/reference/psychopdaROC.md)`(`\
`  data ``=`` ``df_roc``,`\
`  dependentVars ``=`` ``"value"``,   ``# marker column(s)`\
`  classVar ``=`` ``"class"``,        ``# outcome column`\
`  positiveClass ``=`` ``"pos"``,`\
`  negativeClass ``=`` ``"neg"``,`\
`  plotROC ``=`` ``TRUE``,`\
`  sensSpecTable ``=`` ``TRUE``,`\
`  fixedSensSpecAnalysis ``=`` ``TRUE``,`\
`  fixedAnalysisType ``=`` ``"sensitivity"``,`\
`  fixedSensitivityValue ``=`` ``0.95``,`\
`  fixedInterpolation ``=`` ``"stepwise"``,`\
`  run ``=`` ``TRUE`\
`)`\
\
`roc_res``$``resultsTable``[[``1``]``]``$``asDF``  ``# optimal cut-point, sensitivity, specificity, AUC`\
`#>              cutpoint sensitivity specificity ppv       npv youden  AUC`\
`#> "cutpoint_1"      0.5         0.7           1   1 0.7692308    0.7 0.88`\
`#>              metricValue`\
`#> "cutpoint_1"         0.7`\
`roc_res``$``aucSummaryTable``$``asDF``    ``# AUC with its confidence interval`\
`#>         variable  auc  ci_lower  ci_upper           p`\
`#> "value"    value 0.88 0.6269735 0.9696931 0.008030168`\
`roc_res``$``plotROC``[[``1``]``]``            ``# ROC curve`

![](03-roc-analysis_files/figure-html/roc-1.png)

`resultsTable` and `plotROC` hold one element per marker, hence `[[1]]`.

The area under the curve (AUC) is 0.88. A randomly selected positive has
the higher score in 88% of positive-negative comparisons, counting ties
as half a win. The default 95% interval uses DeLong’s standard error on
the logit scale (`aucInference = "logit"`). It spans approximately 0.63
to 0.97.

## Choosing a threshold

The default cut-point maximizes Youden’s J (sensitivity + specificity −
1), giving equal weight to sensitivity and specificity. Here the rule
`value >= 0.50` identifies 7 of the 10 positives and all 10 negatives
correctly. Use `sensSpecTable = TRUE` to check the confusion matrix.

Suppose the aim is at least 95% sensitivity. The fixed sensitivity
option adds a separate result alongside the Youden cut-point.

\
`roc_res``$``fixedSensSpecTable``$``asDF`\
`#>         variable     analysis_type target_value cutpoint achieved_sensitivity`\
`#> "value"    value Fixed Sensitivity         0.95      0.2                    1`\
`#>         achieved_specificity       ppv npv accuracy youden`\
`#> "value"                  0.3 0.5882353   1     0.65    0.3`\
`#>              interpolation_used`\
`#> "value" Stepwise (Conservative)`

With only ten positives, sensitivity moves in steps of ten percentage
points. The stepwise method selects `value >= 0.20`. It detects all ten
positives and misclassifies seven negatives, giving 30% specificity.
Always check the **achieved** sensitivity and specificity. Interpolating
a threshold can miss the stated target.

The 95% target is illustrative. These data are small, and choosing and
evaluating a cut-point on the same observations can make its performance
look too good. Validate the chosen rule in independent data. If error
costs differ, consider a prespecified false-positive to false-negative
cost ratio with `method = "oc_cost_ratio"`. For risk predictions on a
probability scale, see
[`decisioncurve()`](https://www.serdarbalci.com/meddecide/reference/decisioncurve.md)
under **meddecide \> Decision Curve Analysis**.

To try two cut-point methods in jamovi, open **File \> Open \> Data
Library \> meddecide \> Cardiac Biomarker ROC**. Compare the two saved
Advanced ROC analyses, then change the cut-point method and click **Run
selected analyses**.
