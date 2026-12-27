# Run in a scratch directory with the source root and installed R library as arguments.
args <- commandArgs(trailingOnly=TRUE)
root <- normalizePath(args[1])
lib <- normalizePath(args[2])
.libPaths(c(lib,.libPaths()))
stopifnot(normalizePath(find.package('meddecide'))==file.path(lib,'meddecide'))
cat("Installed package:",find.package("meddecide"),"version",as.character(packageVersion("meddecide")),"\n")
known <- vapply(yaml::read_yaml(file.path(root,"jamovi/0000.yaml"))$analyses,`[[`, "", "name")
ns <- asNamespace("meddecide")
stopifnot(length(known)==15,all(known %in% getNamespaceExports(ns)))
calls <- list()
blocks <- list()
readme <- list()
collapse <- function(x) paste(x,collapse=",")
inspect <- function(code,start,file,kind){
  ex <- tryCatch(parse(text=code,keep.source=TRUE),error=function(e)e)
  reason <- if(inherits(ex,"error")) conditionMessage(ex) else ""
  blocks[[length(blocks)+1]] <<- data.frame(file=file,kind=kind,start=start,parse_error=reason)
  if(nzchar(reason)) return()
  if(file %in% c("README.md","README.Rmd") && any(grepl("^library\\(meddecide\\)",code))) readme[[file]] <<- ex
  walk <- function(x=NULL){
    if(missing(x)) return()
    if(is.call(x)){
      fun <- sub("^meddecide::","",paste(deparse(x[[1]]),collapse=""))
      if(fun %in% known){
        f <- getExportedValue("meddecide",fun)
        ff <- formals(f)
        a <- names(as.list(x)[-1])
        a <- a[nzchar(a)]
        bad <- setdiff(a,names(ff))
        req <- names(ff)[vapply(ff,identical,logical(1),quote(expr=))]
        matched <- tryCatch(match.call(definition=f,call=x),error=function(e)e)
        err <- if(inherits(matched,"error")) conditionMessage(matched) else ""
        supplied <- if(nzchar(err)) a else names(as.list(matched)[-1])
        miss <- setdiff(req,supplied)
        calls[[length(calls)+1]] <<- data.frame(file=file,kind=kind,start=start,analysis=fun,named_arg_count=length(a),named_args=collapse(a),unknown=collapse(bad),missing=collapse(miss),match_error=err)
      }
      for(i in seq_along(x)) if(!identical(x[[i]],quote(expr=))) walk(x[[i]])
    } else if(is.expression(x)||is.pairlist(x)) for(i in seq_along(x)) if(!identical(x[[i]],quote(expr=))) walk(x[[i]])
  }
  walk(ex)
}
files <- c("README.md","README.Rmd","NEWS.md",file.path("vignettes",list.files(file.path(root,"vignettes"),"\\.(Rmd|md)$")))
for(file in files){
  l <- readLines(file.path(root,file),warn=FALSE)
  active <- FALSE
  for(i in seq_along(l)){
    if(!active && grepl("^\\s*```\\s*(\\{[rR]([ ,}]|$)|[rR]($|[[:space:]]))",l[i])) {active <- TRUE; start <- i}
    else if(active && grepl("^\\s*```",l[i])) {inspect(l[seq.int(start+1,i-1)],start,file,"chunk");active <- FALSE}
  }
  if(active) stop("unclosed chunk ",file)
}
for(file in list.files(file.path(root,"man"),"\\.Rd$",full.names=TRUE)){
  rd <- tools::parse_Rd(file)
  tags <- vapply(rd,function(z) { t<-attr(z,"Rd_tag");if(is.null(t)) "" else t },character(1))
  relative <- file.path("man",basename(file))
  if("\\examples" %in% tags){
    code <- capture.output(tools::Rd2ex(rd,commentDontrun=FALSE,commentDonttest=FALSE))
    inspect(code,NA_integer_,relative,"RdExample")
  }
  if(sub("\\.Rd$","",basename(file)) %in% known){
    code <- unlist(rd[tags=="\\usage"],use.names=FALSE)
    inspect(code,NA_integer_,relative,"RdUsage")
    name <- sub("\\.Rd$","",basename(file))
    parsed <- parse(text=code)[[1L]]
    a <- as.list(parsed)[-1L]
    arg_names <- names(a)
    for(i in seq_along(a)) if(is.null(arg_names) || !nzchar(arg_names[i])) arg_names[i] <- as.character(a[[i]])
    stopifnot(identical(unname(arg_names),names(formals(getExportedValue('meddecide',name)))))
  }
}
s <- do.call(rbind,calls); b<-do.call(rbind,blocks)
write.csv(s,"calls.csv",row.names=FALSE);write.csv(b,"blocks.csv",row.names=FALSE)
print(table(s$kind,s$analysis)); print(table(b$kind)); print(aggregate(cbind(calls=rep(1L,nrow(s)),named=s$named_arg_count),list(kind=s$kind),sum))
print(b[nzchar(b$parse_error),],row.names=FALSE)
print(s[nzchar(s$unknown)|nzchar(s$missing)|nzchar(s$match_error),-6],row.names=FALSE)
cat("Scanned",length(files),"markdown files. Readme blocks identical ignoring source metadata:",identical(as.character(readme[["README.md"]]),as.character(readme[["README.Rmd"]])),"\n")
stopifnot(length(readme) == 2L, !any(nzchar(b$parse_error)),
          !any(nzchar(s$unknown) | nzchar(s$missing) | nzchar(s$match_error)))
for(file in names(readme)){
  cat("\nEXECUTING",file,"Quick Start\n")
  env <- new.env(parent=globalenv())
  for(call in readme[[file]]){
    val <- withVisible(eval(call,envir=env))
    if(val$visible) print(val$value)
  }
  cat("Checking actual result data\n")
  tab <- env$decision_res$ratioTable$asDF
  dca <- env$dca_res$resultsTable$asDF
  irr <- env$agreement_res$irrtable$asDF
  kappa <- val$value$text1$content
  print(head(tab));print(head(dca));print(head(irr));print(kappa)
  stopifnot(nrow(tab)>0,nrow(dca)>0,nrow(irr)>0,length(kappa)>0,nzchar(kappa))
  capture <- list(tab=tab,dca=dca,irr=irr,kappa=kappa)
  saveRDS(capture,paste0(file,".rds"))
  cat("PASS",file,"\n")
}
stopifnot(identical(readRDS("README.md.rds"),readRDS("README.Rmd.rds")))
cat("PASS both README blocks give identical results\n")
