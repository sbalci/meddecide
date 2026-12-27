# Exercise the installed Turkish messages with the same conditioning groups as the English tests.
library(meddecide)
ns <- asNamespace("meddecide")
catalog <- system.file("i18n", "tr.json", package = "meddecide", mustWork = TRUE)
tr <- getFromNamespace("Translator", "jmvcore")$new(jsonlite::read_json(catalog))
stopifnot(tr$translate("Condition B") == "Koşul B")
d <- data.frame(A = factor(rep(0:1, 30)), B = factor(rep(1:0, 30)))
for (method in c("all_positive", "any_positive", "composite")) {
  options <- ns$nogoldstandardOptions$new(
    test1 = "A", test1Positive = "1", test2 = "B", test2Positive = "1",
    method = method, showSummary = TRUE, bootstrap = FALSE, alpha = .055
  )
  options$.__enclos_env__$private$.translator <- tr
  a <- ns$nogoldstandardClass$new(options = options, data = d)
  a$init()
  a$run()
  r <- a$results
  notice <- Filter(function(x) inherits(x, "Notice"), r$items)
  texts <- c(r$clinical_summary$content, r$test_metrics$notes$incorporation$note,
             paste(vapply(notice, function(x) x$content, ""), collapse = " "))
  role <- if (method == "any_positive") "negatif" else "pozitif"
  stopifnot(all(grepl("tanımsız", texts)), all(grepl(paste("Kural", role), texts, ignore.case = TRUE)),
            !any(grepl("100%", texts)), grepl("94.5", r$test_metrics$notes$ci_provenance$note, fixed = TRUE))
  cat("PASS", method, "summary, table, notice and 94.5% level\n")
}
d$B <- factor(rep(c(0, 1, 0, 0), 15))
d$C <- factor(c(rep(c(0, 1, 1), 3), rep(NA, 51)))
o <- ns$agreementOptions$new(vars = names(d), specificAgreement = TRUE,
                             specificConfidenceIntervals = FALSE)
o$.__enclos_env__$private$.translator <- tr
a <- ns$agreementClass$new(options = o, data = d)
a$init()
a$run()
txt <- a$results$specificAgreementGroup$specificAgreementTable$notes$omitted_pairs$note
print(txt)
stopifnot(length(txt) == 1L, grepl("A.*C.*9.*B.*C.*9", txt), !grepl("fewer than", txt))
cat("PASS both omitted pairs and their usable counts\n")
