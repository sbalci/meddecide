library(meddecide)
cat("library", find.package("meddecide"),"\n")
one <- function(scale,which,ci) {
  raw <- switch(which,ordinary=c(19,6,9,71),inverted=c(6,19,71,9),neutral=c(3,7,6,14))
  expected <- c(mcc=cor(rep(c(1,0,1,0),raw),rep(c(1,1,0,0),raw)),
                dor=(raw[1]*raw[4])/(raw[2]*raw[3]),
                lrp=(raw[1]/(raw[1]+raw[3]))/(raw[2]/(raw[2]+raw[4])),
                lrn=(raw[3]/(raw[1]+raw[3]))/(raw[4]/(raw[2]+raw[4])))
  freq <- scale*raw
  item <- function(name,got,oracle) {
    if (!isTRUE(all.equal(got,oracle,tolerance=1e-9,check.attributes=FALSE)))
       return(sprintf("%s got %s expected %s",name,paste(got,collapse=" "),paste(oracle,collapse=" ")))
    NULL
  }
  tryCatch({
    r <- decisioncalculator(TP=freq[1], FP=freq[2], FN=freq[3], TN=freq[4], ci=ci, fagan=TRUE)
    x <- r$advancedMetricsTable$asDF
    y <- r$ratioTable$asDF
    got <- c(x$mcc,x$dor,y$LRP,y$LRN)
    notices <- paste(vapply(r$items,function(it)if(inherits(it,"Notice")&&isTRUE(it$visible)) it$content else "", ""),collapse=" ")
    bad <- c(item("MCC DOR LR+ LR-",got,expected),
             item("uninformative",grepl("Uninformative test on Fagan",notices),which=="neutral"),
             item("nomogram withheld",grepl("Fagan nomogram not drawn",notices),which=="inverted"))
    if (!length(bad)) "PASS" else paste(bad,collapse="; ")
  }, error=function(e)conditionMessage(e))
}
grid <- expand.grid(scale=10^c(-220,-160,-125,0,125,160,200),which=c("ordinary","inverted","neutral"),ci=c(FALSE,TRUE),stringsAsFactors=FALSE)
grid$checks <- mapply(one,grid$scale,grid$which,grid$ci)
print(grid,row.names=FALSE)
cat(sum(grid$checks=="PASS"),"of",nrow(grid),"PASS\n")
stopifnot(all(grid$checks=="PASS"))
