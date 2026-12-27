# Run from scratch with R_LIBS pointing at the installed meddecide candidate.
library(meddecide)
ns <- asNamespace("meddecide")
cat(find.package("meddecide"),format(packageVersion("meddecide")), "jmvcore", format(packageVersion("jmvcore")), "RProtoBuf", format(packageVersion("RProtoBuf")), "\n")
set.seed(1227)
x <- rnorm(240)
d <- data.frame(y=factor(ifelse(rbinom(240,1,plogis(x)),"P","N")), x=x, z=x+rnorm(240,sd=.08), g=factor(rep(LETTERS[1:3],each=80)))
truth <- rbinom(240,1,.42)
for (j in 1:4) d[[paste0("t",j)]] <- factor(rbinom(240,1,ifelse(truth,.78+.03*j,.18-.02*j)))
specs <- list(
 lassologistic=list(key="penalty", values=c("lasso","ridge"), table="suitabilityReport", n=5L, cell="result",
  args=list(outcome="y",outcomeLevel="P",explanatory=c("x","z"),suitabilityCheck=TRUE),
  inspect=function(t) paste(t$asDF$result[t$asDF$check=="Collinearity"],collapse=""),
  test=function(z,on) grepl(if(on)"LASSO may select" else "separate contributions",z,fixed=TRUE)),
 psychopdaROC=list(key="aucInference",values=c("delong","logit"),table="metaAnalysisTable",n=2L,cell="pooled_auc",
  args=list(run=TRUE,dependentVars="x",classVar="y",positiveClass="P",negativeClass="N",subGroup="g",metaAnalysis=TRUE),
  inspect=function(t) paste(t$notes$method$note,collapse=""),
  test=function(z,on) nzchar(z) && identical(grepl("Wald intervals",z,fixed=TRUE),on)),
 nogoldstandard=list(key="bootstrap",values=c(TRUE,FALSE),table="conditional_dependence",n=6L,cell="bvr",
  args=list(test1="t1",test2="t2",test3="t3",test4="t4",test1Positive="1",test2Positive="1",
            test3Positive="1",test4Positive="1",method="bayesian",seed=137,nboot=100),
  inspect=function(t)paste(t$notes$seed$note,collapse=""),
  test=function(z,on)if(on)grepl("137",z,fixed=TRUE) else !nzchar(z))
)
make <- function(name,on) {
 s <- specs[[name]]
 p <- s$args
 p[[s$key]] <- s$values[if(on)1 else 2]
 opts <- do.call(ns[[paste0(name,"Options")]]$new,p)
 a <- ns[[paste0(name,"Class")]]$new(options=opts,data=d)
 a$init()
 a
}
check <- function(a,name,on,phase,strict=TRUE) {
  s <- specs[[name]]
  t <- a$results[[s$table]]
  z <- s$inspect(t)
  cat(name,phase, "visible",t$visible,"rows",t$rowCount,"unique keys",length(unique(t$rowKeys)), "signal",z,"\n")
  stopifnot(t$visible,s$key %in% unlist(t$.__enclos_env__$private$.clearWith),s$test(z,on))
  if(strict)stopifnot(t$rowCount==s$n,all(!is.na(t$asDF[[s$cell]])))
  invisible(t)
}
same <- function(name) {
 s <- specs[[name]]
 a <- make(name,TRUE)
 opt <- a$options$option(s$key)
 counts <- integer()
 for(i in 1:3) {
   on <- i!=2
   if (i>1) opt$value <- s$values[if(on)1 else 2]
   suppressMessages(a$run())
   t <- check(a,name,on,paste("rerun",i),FALSE)
   counts <- c(counts,t$rowCount)
 }
 stopifnot(all(counts==s$n))
}
# Change one option and reverse it on each analysis instance.
for (nm in names(specs)) same(nm)

# Use the host protocol to reload the same analysis with one changed option.
# A new state directory prevents overwriting files in the caller's working directory.
state_dir <- tempfile("meddecide-state-")
dir.create(state_dir)

specs$psychopdaROC$args$run <- FALSE
encode <- function(value) {
 item <- RProtoBuf::P("jamovi.coms.AnalysisOption")$new()
 if (is.null(value)) item$o <- 2L
 else if (is.list(value) || length(value)!=1L) {
  pb <- RProtoBuf::P("jamovi.coms.AnalysisOptions")$new()
  pb$hasNames <- !is.null(names(value))
  if(!is.null(names(value)))pb$names <- names(value)
  pb$options <- lapply(value,encode)
  item$c <- pb
 } else if(is.logical(value)) item$o <- as.integer(value)
 else if(is.integer(value))item$i <- value
 else if(is.numeric(value))item$d <- value
 else item$s <- value
 item
}
mk <- function(name,on) {
 s <- specs[[name]]
 p <- s$args
 p[[s$key]] <- s$values[if(on)1 else 2]
 opts <- do.call(ns[[paste0(name,"Options")]]$new,p)
 keys <- names(opts$.__enclos_env__$private$.options)
 pb <- RProtoBuf::P("jamovi.coms.AnalysisOptions")$new()
 pb$hasNames <- TRUE
 pb$names <- keys
 pb$options <- lapply(keys,function(k)encode(if(k=="predictions")list(value=FALSE) else opts$option(k)$value))
 opts$fromProtoBuf(pb)
 stopifnot(length(opts$compProtoBuf(pb))==0L)
 a<-ns[[paste0(name,"Class")]]$new(options=opts,data=d,datasetId="1",analysisId=1L)
 a$.setStatePathSource(function()file.path(state_dir, paste0(name,".state")))
 a$init()
 a$postInit()
 a
}
full <- function(name) {
 if (is.null(getFromNamespace("RProtoBuf_new","jmvcore"))) {
   testthat::local_mocked_bindings(RProtoBuf_new=RProtoBuf::new,RProtoBuf_read=RProtoBuf::read,
      RProtoBuf_serialize=RProtoBuf::serialize,.package="jmvcore")
 }
 getFromNamespace("initProtoBuf","jmvcore")()
 s <- specs[[name]]
 a <- mk(name,TRUE)
 suppressMessages(a$run())
 t <- check(a,name,TRUE,"fresh")
 a$.save()
 path <- file.path(state_dir, paste0(name,".state"))
 cat(name,"saved",file.size(path),"bytes\n")
 pb <- RProtoBuf::P("jamovi.coms.AnalysisResponse")$read(readBin(path,"raw",n=file.size(path)))
 for (on in c(TRUE,FALSE)) {
   b <- mk(name,on)
   bt <- b$results[[s$table]]
   changes <- b$options$compProtoBuf(pb$options)
   cat(name,"changes:",paste(changes,collapse=","),"\n")
   stopifnot(if(on)length(changes)==0 else identical(changes,s$key))
   old <- bt$asDF
   oldz <- s$inspect(bt)
   b$.load()
   cat(name,"unchanged",on,"complete",b$complete,
       "table_restored",isTRUE(all.equal(t$asDF,bt$asDF)),
       "notes_before",paste(names(t$notes),collapse=","),
       "notes_restored",paste(names(bt$notes),collapse=","),
       "label_or_note_restored",identical(s$inspect(bt),s$inspect(t)),"\n")
   if(on)stopifnot(isTRUE(all.equal(t$asDF,bt$asDF)))
   else stopifnot(identical(old,bt$asDF),identical(s$inspect(bt),oldz))
   suppressMessages(b$run())
   stopifnot(b$complete)
   check(b, name, on, "recomputed")
   cat(name,"rerun complete",b$complete,"correct label_or_note",s$test(s$inspect(bt),on),
      "notes",paste(names(bt$notes),collapse=","),"\n")
 }
}
for (nm in names(specs)) full(nm)
cat("PASS all three option transitions and state reloads\n")
