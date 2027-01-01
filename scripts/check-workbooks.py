#!/usr/bin/env python3
"""Check saved meddecide lessons without opening or modifying the workbooks.

Requires Python 3.9+, protobuf, PyYAML, Pillow and jamovi's jamovi_pb2.py.
Example from the module root:
    python3 scripts/check-workbooks.py --baseline /path/to/originals --jmo module.jmo
Use --data /path/to/candidates to check staged GUI saves. Set --proto-dir to
the directory containing jamovi_pb2.py if it isn't on Python's import path.
The baseline comparison allows only the jamovi writer version in the archive
manifest to change. Worksheet data, labels and metadata must match byte for byte.
These checks inspect saved content. They do not rerun analyses or validate
the statistical methods, plot interpretation or desktop interaction.
"""
import argparse
import hashlib
import html
import io
import json
import os
from pathlib import Path
import re
import sys
from zipfile import BadZipFile, ZipFile

import yaml
from google.protobuf.message import DecodeError
from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
MAC_PROTO = Path("/Applications/jamovi.app/Contents/Resources/jamovi/server/jamovi/server")

# Each lesson specifies the analysis, key options and required visible outputs.
# Shared settings keep the intended contrasts explicit. Ignore display preferences.
DCA = dict(outcome="cardiac_event", outcomePositive="Yes", showPlot=True, showTable=True,
           models=["basic_model", "enhanced_model", "biomarker_model"])
DECISION = dict(referenceType="disease", gold="Golden Standart", newtest="New Test",
                goldPositive="Positive", goldNegative="Negative", testPositive="Positive",
                testNegative="Negative", ci=True, fagan=True)
CO = dict(test1_sens=.8, test1_spec=.9, test2_sens=.75, test2_spec=.95,
          prevalence=.1, fagan=True)
SEQ = dict(prevalence=.1, population_size=1000, test1_cost=10, test2_cost=50,
           test1_sens=.95, test1_spec=.7, test2_sens=.8, test2_spec=.98,
           show_cost_analysis=True)
KAPPA = dict(raters="2", outcome="2", props="0.20, 0.80", alpha=.05, showExplanations=True)
LASSO = dict(outcome="diagnosis", outcomeLevel="PanNEC", penalty="lasso",
             explanatory=["p53_aberrant", "rb1_loss", "sstr2a_3plus", "ki67_pct"],
             nfolds=10, random_seed=123456, standardize=True, cv_plot=True,
             coef_plot=True, roc_plot=True)
IMPERFECT = dict(test1="New_Test", test2="Reference1", test3="Reference2",
                 test1Positive="Positive", test2Positive="Positive", test3Positive="Positive")
ROC = dict(classVar="mi_status", positiveClass="MI", negativeClass="No_MI",
           dependentVars=["troponin", "creatinine", "bnp"], direction=">=",
           metric="youden", plotROC=True, showThresholdTable=True)

# An exercise can appear in the HTML preview before its editable note has been saved.
EXERCISES = {
    "dca_test_data.omv": "Find 0.20 on both grids",
    "decisioncombine_screening.omv": "Count the cases with just one positive",
    "decisioncompare_imaging.omv": "Switch off the supplied prevalence",
    "histopathologyMedicalDecision.omv": "Start with the three readers",
    "kappa_study_planning.omv": "Try changing N from 100",
    "lassologistic_pannen.omv": "Start by checking the denominator",
    "nogoldstandard_validation.omv": "Find the eight possible test patterns",
    "psychopdaROC_cardiac.omv": "Keep MI and the marker direction fixed",
    "thyroid_agreement_data.omv": "Find the 25% agreement",
}

# Keep the expected order within each workbook so the teaching text stays aligned.
# Format: (analysis, saved options, required tables, required images, text1 fragment).
LESSONS = {
    "dca_test_data.omv": [
        ("decisioncurve", dict(DCA, thresholdRange="clinical", confidenceIntervals=False,
                               showInterventionAvoided=False), "resultsTable", "dcaPlot"),
        ("decisioncurve", dict(DCA, thresholdRange="custom", thresholdMin=.1, thresholdMax=.3,
                               thresholdStep=.05, confidenceIntervals=True, bootReps=500,
                               ciBand="simultaneous", ciLevel=.95, seed=42,
                               showInterventionAvoided=True),
         "resultsTable", "dcaPlot interventionsAvoidedPlot"),
    ],
    "decisioncombine_screening.omv": [
        ("decisioncombine", dict(gold="gold_standard", goldPositive="Disease",
                                 test1="screening_test", test2="confirmatory_test",
                                 test1Positive="Positive", test2Positive="Positive",
                                 showIndividual=True, showFrequency=True, showCITables=True,
                                 showPairedComparison=True, showBarPlot=True, showAbout=True),
         "combinationTable combinationTableCI pairedComparisonTable crossTabTable "
         "test1Stats test2Stats", "barPlot"),
    ],
    "decisioncompare_imaging.omv": [
        ("decisioncompare", dict(referenceType="disease", gold="Pathology",
                                 goldPositive="Malignant", goldNegative="Benign",
                                 test1="CT_Scan", test1Positive="Abnormal", test1Negative="Normal",
                                 test2="MRI", test2Positive="Abnormal", test2Negative="Normal",
                                 test3="Biomarker", test3Positive="Elevated", test3Negative="Normal",
                                 pp=True, pprob=.3, ci=True, plot=True, opa=True, ciMethod="wilson",
                                 statComp=True, mcnemarMethod="midp", showExplanations=True),
         "levelMapping comparisonTable opaTable mcnemarTable diffTable", "plot1"),
    ],
    "histopathologyMedicalDecision.omv": [
        ("agreement", dict(vars=["Rater 1", "Rater 2", "Rater 3"], wght="unweighted",
                           allPairsKappa=True), "irrtable allPairsKappaTable", ""),
        ("agreement", dict(vars=["Rater A", "Rater B"], wght="squared",
                           stuartMaxwell=True, confusionMatrix=True),
         "irrtable stuartMaxwellTable confusionMatrixTable", ""),
        ("decision", dict(DECISION, pp=False), "cTable ratioTable epirTable_ratio", "plot1"),
        ("decision", dict(DECISION, pp=True, pprob=.3), "cTable ratioTable epirTable_ratio", "plot1"),
        ("decisioncalculator", dict(TP=90, FP=30, FN=20, TN=80, ci=True, multiplecuts=True,
                                    tp1=100, fp1=40, fn1=10, tn1=70,
                                    tp2=80, fp2=15, fn2=30, tn2=95,
                                    showWorkload=True, workloadPopulationSize=1000,
                                    prevalenceScenarios="0.0001,0.001,0.01"),
         "cTable multipleCutoffTable screeningWorkload", ""),
        ("cotest", dict(CO, indep=True), "cotestResultsTable", "plot1"),
        ("cotest", dict(CO, indep=False, cond_dep_pos=.25, cond_dep_neg=.15),
         "cotestResultsTable", "plot1"),
        ("sequentialtests", dict(SEQ, strategy="serial_positive"),
         "summary_table population_flow_table cost_analysis_table", ""),
        ("sequentialtests", dict(SEQ, strategy="parallel"),
         "summary_table population_flow_table cost_analysis_table", ""),
    ],
    "kappa_study_planning.omv": [
        ("kappaSizeCI", dict(KAPPA, citype="two_sided", kappa0=.6, kappaL=.4, kappaU=.8),
         "resultTable", "", "118 subjects"),
        ("kappaSizeCI", dict(KAPPA, citype="one_sided", kappa0=.6, kappaL=.4),
         "resultTable", "", "83 subjects"),
        ("kappaSizePower", dict(KAPPA, kappa0=.4, kappa1=.6, power=.8, showSummary=True),
         "resultTable", "", "241 subjects"),
        ("kappaSizeFixedN", dict(KAPPA, kappa0=.6, n=100, showSummary=True),
         "resultTable", "", "0.419"),
    ],
    "lassologistic_pannen.omv": [
        ("lassologistic", {**LASSO, "lambda": penalty},
         "modelSummary coefficients performance", "cv_plot coef_plot roc_plot")
        for penalty in ("lambda.1se", "lambda.min")
    ],
    "nogoldstandard_validation.omv": [
        ("nogoldstandard", dict(IMPERFECT, method="latent_class", bootstrap=True,
                                nboot=1000, seed=42, alpha=.05, showSummary=True),
         "test_metrics model_fit conditional_dependence", "agreement_plot"),
        ("nogoldstandard", dict(IMPERFECT, method="all_positive", bootstrap=False,
                                alpha=.05, showSummary=True),
         "prevalence test_metrics crosstab", "agreement_plot"),
    ],
    "psychopdaROC_cardiac.omv": [
        ("psychopdaROC", dict(ROC, method="maximize_metric", delongTest=True),
         "outcomeCoding thresholdTable aucSummaryTable delongAUCTable "
         "delongComparisonTable delongOverallTable", "1"),
        ("psychopdaROC", dict(ROC, method="maximize_loess_metric", delongTest=False),
         "outcomeCoding thresholdTable aucSummaryTable", "1"),
        ("enhancedROC", dict(outcome="mi_status", positiveClass="MI", predictors=["troponin"],
                             direction="higher", rocCurve=True, youdenOptimization=True,
                             partialAuc=True, partialAucType="specificity",
                             partialAucFrom=.8, partialAucTo=1, prevalence=.1),
         "outcomeCoding aucSummary partialAucAnalysis",
         "rocCurvePlot youdenIndexPlot clinicalDecisionPlot"),
    ],
    "thyroid_agreement_data.omv": [
        ("agreement", dict(vars=[f"Cytopathologist_{x}" for x in "ABCDE"], wght="unweighted",
                           allPairsKappa=True, sft=True, gradingDesign=True, perPathologist=True),
         "irrtable allPairsKappaTable designSummaryTable pathologistTable", ""),
    ],
}


def require(condition, message):
    if not condition:
        raise ValueError(message)


def options(obj):
    values = []
    for value in obj.options:
        kind = value.WhichOneof("type")
        if kind == "c":
            values.append(options(value.c))
        elif kind == "o":
            values.append((False, True, None)[value.o])
        else:
            values.append(getattr(value, kind) if kind else None)
    if obj.names:
        require(len(values) == len(set(obj.names)) == len(obj.names), "invalid option names")
        return dict(zip(obj.names, values))
    return values


def results(pb, node, visible=True):
    # jamovi archives may mark saved content stale. Check actual payloads and statuses.
    require(node.status == pb.ANALYSIS_COMPLETE and not node.HasField("error"),
            f"{node.name} incomplete or errored: {node.error}")
    visible = visible and node.visible not in (pb.NO, pb.DEFAULT_NO)
    kind = node.WhichOneof("type")
    if kind == "notice":
        require(node.notice.type != pb.ResultsNotice.ERROR, node.notice.content)
    if visible:
        yield node
    if kind in ("group", "array"):
        for child in getattr(node, kind).elements:
            yield from results(pb, child, visible)


def check_image(book, folder, node):
    path = node.image.path
    require(path.startswith(folder + "/resources/") and path in book.namelist(),
            f"missing {node.name} image: {path!r}")
    with Image.open(io.BytesIO(book.read(path))) as image:
        image.load()
        require(min(image.size) > 1 and any(lo != hi for lo, hi in image.convert("RGB").getextrema()),
                f"empty plot: {path}")


def check_tables(name, settings, populated, pb):
    """Catch a saved table from a different example even when its options look right."""
    def column(table, key):
        cells = {c.name: c.cells for c in populated[table].columns
                 if c.visible not in (pb.NO, pb.DEFAULT_NO)}[key]
        # Missing protobuf values carry enum 0, which is not an observed zero.
        return [getattr(v, kind) if (kind := v.WhichOneof("cellType")) in ("s", "d", "i")
                else None for v in cells]

    if name in ("psychopdaROC", "enhancedROC"):
        roles = dict(zip(column("outcomeCoding", "level"), column("outcomeCoding", "role")))
        require(roles.get("MI", "").startswith("Positive") and
                roles.get("No_MI", "").startswith("Negative"), "incorrect cached ROC coding")
        if settings.get("delongTest"):
            require(column("delongAUCTable", "variable") == settings["dependentVars"] and
                    column("delongAUCTable", "positive") == [55] * 3 and
                    column("delongAUCTable", "negative") == [125] * 3,
                    "incorrect paired DeLong cohort")
            pairs = column("delongComparisonTable", "comparison")
            corr = column("delongComparisonTable", "correlation")
            require(len(pairs) == len(set(pairs)) == len(corr) == 3 and
                    all(isinstance(r, (int, float)) and -1 <= r <= 1 for r in corr),
                    "expected three distinct DeLong comparisons with AUC correlations")
            require(column("delongOverallTable", "df") == [2], "incorrect overall DeLong test")
        elif name == "psychopdaROC":
            require(not any(key.startswith("delong") for key in populated),
                    "DeLong results visible with comparisons disabled")
    elif name.startswith("kappaSize"):
        if name == "kappaSizeCI":
            two_sided = settings["citype"] == "two_sided"
            upper = any(c.name == "kappaU" and c.visible not in (pb.NO, pb.DEFAULT_NO)
                        for c in populated["resultTable"].columns)
            require(upper == two_sided, "upper target visibility disagrees with interval type")
            expected_n = 118 if two_sided else 83
        elif name == "kappaSizePower":
            expected_n = 241
        else:
            expected_n = settings["n"]
            require(column("resultTable", "lower") == [.419], "wrong fixed-N lower limit")
        require(column("resultTable", "n") == [expected_n], "wrong kappa study size")
    elif name == "decisioncurve":
        start = 5 if settings["thresholdRange"] == "clinical" else 10
        require(column("resultsTable", "threshold") == [n / 100 for n in range(start, 31, 5)],
                "unexpected displayed decision thresholds")
    elif name == "decision":
        expected = .3 if settings["pp"] else 98 / 250
        require(column("ratioTable", "PrevalenceD") == [expected], "wrong cached prevalence")
    elif name == "decisioncalculator":
        require(column("screeningWorkload", "prevalence") == [.5, .0001, .001, .01],
                "wrong cached workload prevalence scenarios")
    elif name == "nogoldstandard" and settings["method"] == "all_positive":
        require(column("prevalence", "estimate") == [44 / 190],
                "expected 44 of 190 observations to meet the all-positive rule")
        for key in ("sensitivity", "sens_ci_lower", "sens_ci_upper",
                    "npv", "npv_ci_lower", "npv_ci_upper"):
            require(column("test_metrics", key) == [""] * 3,
                    f"incorporation-dependent {key} should be suppressed for all three tests")
    elif name == "lassologistic":
        model = dict(zip(column("modelSummary", "statistic"), column("modelSummary", "value")))
        choice = "1SE" if settings["lambda"] == "lambda.1se" else "Minimum"
        require(model["Event class (positive)"].startswith("PanNEC ") and
                model["Lambda selection"].startswith(choice), "wrong cached event or penalty")


def check_lesson(book, folder, response, opts, nodes, expected, columns, labels, pb):
    name, settings, tables, images, *summary = expected
    require(response.name == name and response.ns == "meddecide", f"expected meddecide::{name}")
    for key, value in settings.items():
        actual = opts.get(key)
        require(actual == value and isinstance(actual, bool) == isinstance(value, bool),
                f"{key} expected {value!r}, found {actual!r}")
    for key in ("vars", "models", "predictors", "dependentVars", "explanatory"):
        require(set(settings.get(key, [])) <= columns, f"missing input column for {key}")
    for key in ("gold", "newtest", "test1", "test2", "test3", "outcome", "classVar"):
        if key not in settings or name.startswith("kappa"):
            continue
        column = settings[key]
        require(column in columns, f"missing {column}")
        levels = {row[1] for row in labels.get(column, {}).get("labels", [])}
        prefix = "test" if key == "newtest" else key
        coding = [prefix + "Positive", prefix + "Negative"]
        if key in ("outcome", "classVar"):
            coding += ["positiveClass", "negativeClass", "outcomeLevel"]
        for label in coding:
            if label in settings:
                require(settings[label] in levels, f"{label} absent from {column}")

    populated = {e.name: e.table for e in nodes if e.HasField("table")
                 and any(v.WhichOneof("cellType") in ("d", "i") or v.s.strip()
                         for col in e.table.columns for v in col.cells)}
    missing = set(tables.split()) - populated.keys()
    require(not missing, f"missing or empty tables: {sorted(missing)}")
    if settings:
        check_tables(name, settings, populated, pb)
    # An analysis may retain its old explanation even after a module update.
    cached = response.results.SerializeToString()
    if name == "kappaSizeCI":
        require(b"Roughly half" not in cached and b"target governs sample size" in cached,
                "stale confidence-limit planning explanation")
    if name == "kappaSizeFixedN":
        require(b"The observed lower limit can be higher or lower" in cached,
                "stale fixed-N planning explanation")
    if name == "decisioncalculator":
        require(b"at least two rows have estimable values" in cached,
                "stale cut-off comparison note")
    if name == "lassologistic":
        require(b"Slope correction requires a finite apparent slope" in cached,
                "stale calibration explanation")
    if name == "psychopdaROC" and settings.get("delongTest"):
        require(b"Complete observations for paired comparisons" in cached,
                "missing paired comparison denominator")
    if name == "psychopdaROC":
        require(not any(e.name == "instructions" and e.html.content for e in nodes),
                "pending Run selected analyses")
    if name == "nogoldstandard" and settings["method"] == "all_positive":
        require(b"NPV is undefined" in cached and b"95% intervals are Wilson" in cached
                and b"on every dataset" not in cached, "stale all-positive interpretation")
    if summary:
        pattern = r"\b" + re.escape(summary[0]) + r"\b"
        require(any(e.name == "text1" and re.search(pattern, e.preformatted) for e in nodes),
                f"missing kappa result {summary[0]}")
    plots = [e for e in nodes if e.HasField("image")]
    missing = set(images.split()) - {e.name for e in plots}
    require(not missing, f"missing required plots: {sorted(missing)}")
    for plot in plots:
        check_image(book, folder, plot)
    return len(plots)


def data_hashes(book):
    names = {"metadata.json", "xdata.json", "data.bin", "strings.bin"}
    hashes = {key: hashlib.sha256(book.read(key)).digest() for key in names & set(book.namelist())}
    # A GUI resave between jamovi versions changes only this line of the manifest.
    manifest, n = re.subn(rb"(?m)^Created-By: jamovi [0-9]+(?:\.[0-9]+){3}$",
                          b"Created-By: jamovi", book.read("meta"))
    require(n == 1, "missing or duplicate jamovi writer version in manifest")
    hashes["meta"] = hashlib.sha256(manifest).digest()
    return hashes


def check_book(pb, path, baseline):
    with ZipFile(path) as book:
        members = book.namelist()
        require(len(members) == len(set(members)), "duplicate archive members")
        require(book.testzip() is None, "failed CRC check")
        require(b"jamovi-Archive-Version:" in book.read("meta"), "missing jamovi manifest")
        require(book.read("data.bin"), "empty data")
        if baseline:
            with ZipFile(baseline / path.name) as original:
                old, new = data_hashes(original), data_hashes(book)
                changed = [k for k in old.keys() | new.keys() if old.get(k) != new.get(k)]
                require(not changed, f"changed data or metadata: {sorted(changed)}")
        data = json.loads(book.read("metadata.json"))["dataSet"]
        columns = {f["name"] for f in data["fields"]}
        labels = json.loads(book.read("xdata.json"))
        require(columns and data["rowCount"] > 0, "empty worksheet")
        page = html.unescape(book.read("index.html").decode())
        headings = set()
        analyses = []
        annotations = []
        intro = False
        plots = 0
        for member in sorted(m for m in members if m.endswith("/analysis")):
            r = pb.AnalysisResponse.FromString(book.read(member))
            require(r.status == pb.ANALYSIS_COMPLETE and not r.HasField("error") and not r.stacktrace,
                    f"{member} incomplete or errored: {r.error}")
            opts = options(r.options) or {}
            if r.name == "agreement":
                require(opts.get("showSummary") is True and
                        b"two-sided test evaluates the null hypothesis" in r.results.SerializeToString(),
                        f"{member} needs a refreshed kappa summary")
            # jamovi can attach a note below a notice or table as well as above
            # the analysis. Only a workbook-level top note counts as the intro.
            for key, annotation in opts.items():
                if not (key.startswith("results/") and key.endswith(("/topText", "/bottomText"))
                        and isinstance(annotation, dict)):
                    continue
                note = "".join(op["insert"] for op in annotation.get("ops", [])
                               if isinstance(op, dict) and isinstance(op.get("insert"), str))
                annotations.append(note)
                if r.name == "empty" and key == "results//topText" and note.strip():
                    intro = True
                    if path.name == "nogoldstandard_validation.omv":
                        require(all(text in note and text in page
                                    for text in ("44 of 190", "0/0", "94.5%")),
                                "missing denominator or confidence-level exercise")
            heading = opts.get("results//heading", "").strip()
            if r.name == "empty" and not heading:
                continue
            require(heading and heading in page and heading not in headings,
                    f"{member} missing or duplicate heading: {heading!r}")
            headings.add(heading)
            if r.name == "empty":
                continue
            require(r.final, f"{member} was saved before analysis completion")
            analyses.append((member, r, opts))
        require(intro, "missing introductory teaching note")
        require("rules out zero agreement" not in page, "outdated kappa interpretation")
        exercise = EXERCISES[path.name]
        require(exercise in page, f"missing exercise in index.html: {exercise!r}")
        require(any(exercise in text for text in annotations),
                f"missing exercise in saved protobuf annotations: {exercise!r}")
        lessons = LESSONS[path.name]
        require(len(analyses) == len(lessons), f"expected {len(lessons)} analyses")
        for index, (member, r, opts) in enumerate(analyses):
            try:
                nodes = list(results(pb, r.results))
                expected = lessons[index]
                plots += check_lesson(book, member.split("/")[0], r, opts, nodes,
                                      expected, columns, labels, pb)
            except (ValueError, KeyError) as exc:
                raise ValueError(f"{member}: {exc}") from exc
        return [r.name for _, r, _ in analyses], plots


def check_manifest(manifest):
    require(manifest["name"] == "meddecide", "wrong module")
    paths = [d["path"] for d in manifest["datasets"]]
    require(sorted(paths) == sorted(LESSONS), f"unexpected Data Library entries: {paths}")
    names = [a["name"] for a in manifest["analyses"]]
    require(len(set(names)) == len(names), "duplicate analysis in manifest")
    return set(names)


def check_bundle(path, data, names):
    with ZipFile(path) as bundle:
        for manifest in ("meddecide/jamovi.yaml", "meddecide/jamovi-full.yaml"):
            require(check_manifest(yaml.safe_load(bundle.read(manifest))) == names,
                    f"analysis list changed in {manifest}")
        for prefix in ("meddecide/data/", "meddecide/R/meddecide/data/"):
            files = [p[len(prefix):] for p in bundle.namelist()
                     if p.startswith(prefix) and p.endswith(".omv")]
            if not files and prefix.startswith("meddecide/R/"):
                continue
            require(sorted(files) == sorted(LESSONS), f"unexpected workbooks in {prefix}")
            for filename in files:
                require(bundle.read(prefix + filename) == (data / filename).read_bytes(),
                        f"bundle differs from checked workbook: {prefix}{filename}")


def main():
    parser = argparse.ArgumentParser(
        description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--data", type=Path, default=ROOT / "data", help="directory of .omv files")
    parser.add_argument("--baseline", type=Path, help="directory of original .omv files")
    parser.add_argument("--jmo", type=Path, help="compare bundled copies with checked files")
    parser.add_argument("--proto-dir", type=Path, default=os.getenv("JAMOVI_PROTO_DIR", MAC_PROTO))
    args = parser.parse_args()
    sys.dont_write_bytecode = True
    sys.path.insert(0, str(args.proto_dir))
    try:
        import jamovi_pb2 as pb
    except ImportError as exc:
        parser.error(f"{exc}. Supply --proto-dir pointing to jamovi's protobuf bindings.")
    manifest = yaml.safe_load((ROOT / "jamovi/0000.yaml").read_text(encoding="utf-8"))
    names = check_manifest(manifest)
    require({p.name for p in args.data.glob("*.omv")} == LESSONS.keys(),
            f"expected {len(LESSONS)} registered workbooks in {args.data}")
    analyses = []
    plots = 0
    failures = []
    for filename in LESSONS:
        try:
            saved, images = check_book(pb, args.data / filename, args.baseline)
        except (BadZipFile, DecodeError, KeyError, ValueError, OSError) as exc:
            failures.append(f"{filename}: {exc}")
            continue
        print(f"PASS {filename}: {len(saved)} analyses, {images} plots")
        analyses.extend(saved)
        plots += images
    require(not failures, "\n".join(failures))
    require(len(analyses) >= 25 and set(analyses) == names,
            f"analysis coverage differs from the manifest: {sorted(set(analyses) ^ names)}")
    if args.baseline:
        print("PASS worksheet SHA-256 hashes and manifest excluding jamovi writer version")
    if args.jmo:
        check_bundle(args.jmo, args.data, names)
        print("PASS bundled workbook bytes and manifest coverage")
    print(f"PASS {len(LESSONS)} workbooks, {len(analyses)} analyses, "
          f"{len(names)} analysis types, {plots} cached plots")


if __name__ == "__main__":
    try:
        main()
    except (BadZipFile, DecodeError, KeyError, ValueError, OSError, yaml.YAMLError) as error:
        sys.exit(f"FAIL {error}")
