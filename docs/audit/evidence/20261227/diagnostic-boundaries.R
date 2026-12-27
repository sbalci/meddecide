# Run in a scratch directory with the candidate meddecide first on .libPaths().
library(meddecide)
cat(find.package("meddecide"),"\n")
d <- expand.grid(A=c("P","N"), B=c("P","N"), C=c("P","N"), Ref=c("P","N"))
d <- d[rep(1:16,c(9,2,4,5,1,0,1,4,4,6,2,0,3,4,5,12)),]
rownames(d)<-NULL
d$G <- factor(ifelse(seq_along(d$A) %% 3, 'one','two'))
base <- list(gold='Ref',goldPositive='P',test1='A',test1Positive='P',test2='B',test2Positive='P',test3='C',test3Positive='P')
cmp <- function(data=d,...) do.call(decisioncompare, c(list(data=data), base,list(test1Negative='N', test2Negative='N',test3Negative='N',goldNegative='N',...)))
cmb <- function(data=d,...) do.call(decisioncombine,c(list(data=data),base,list(...)))
dec <- function(data=d,...) decision(data=data,gold='Ref',goldPositive='P',goldNegative='N',newtest='A',testPositive='P',testNegative='N',...)
err <- function(expr) tryCatch(force(expr),error=function(e) paste("ERROR:",conditionMessage(e)))
checks=list()
fmt=function(x)paste(format(x,digits=12,trim=TRUE),collapse=" ")
check=function(name,label,value,oracle){
 out=err(value)
 delta=if(is.numeric(out)&&is.numeric(oracle)&&length(out)==length(oracle)&&all(is.finite(out)))max(abs(out-oracle)) else NA_real_
 ok=if(is.na(delta))identical(unname(out),unname(oracle)) else delta<1e-8
 checks[[length(checks)+1L]] <<- data.frame(name,label,out=fmt(out),expected=fmt(oracle),delta,ok)
}
notice=function(x)paste(vapply(grep("notice",names(x),value=T),function(k)x[[k]]$content,character(1)),collapse=" | ")
x=dec(od=T,showMisclassified=T,maxCasesShow=10L)
check("decision","raw table",sort(x$rawCounts$asDF$count),c(11,14,15,22))
check("decision","truncated FP row IDs",x$falsePositiveTable$asDF$case_id,head(which(d$A=="P" & d$Ref=="N"),10))
z=d;z$A=as.character(z$A);z$A[1:2]="I";z$A[3]=NA
x=dec(z,od=T,showMisclassified=T,maxCasesShow=50L)
check("decision","joint missing and excludes",x$confusionMatrixSummary$asDF$count,c(12,14,11,22))
check("decision","FP IDs after exclusions",x$falsePositiveTable$asDF$case_id,which(z$A=="P" & z$Ref=="N"))
x=dec(z,referenceType="method",ci=T)
check("decision","comparator prevalence and positive specific agreement",x$comparatorMetrics$asDF$estimate[c(3,6)],c(34/59,24/49))
check("decision","identical reference and index blocked",is.character(err(decision(data=d,gold="A",newtest="A",goldPositive="P",testPositive="P",goldNegative="N",testNegative="N"))),TRUE)
a=cmp(statComp=T,opa=T, useOpaCriterion=T,stratify="G",pp=T,pprob=.05)
acc=as.matrix(d[c("A","B","C")])==as.character(d$Ref)
q=(ncol(acc)-1)*sum((colSums(acc)-mean(colSums(acc)))^2)/sum((acc-rowMeans(acc))^2)
check("decisioncompare","Cochran Q",a$mcnemarTable$asDF$stat[1],q)
p=combn(1:3,2,FUN=function(v){s=acc[,v[1]]-acc[,v[2]];k=min(sum(s==1),sum(s==-1));n=sum(s!=0);2*pbinom(k,n,.5)-dbinom(k,n,.5)})
check("decisioncompare","Holm mid-P",a$mcnemarTable$asDF$p[-1],p.adjust(p,"holm"))
check("decisioncompare","OPA proportions",a$opaTable$asDF$opa,colMeans(acc))
check("decisioncompare","stratum A one PPV using 5 percent",a$stratifiedTable$asDF$PPV[1],.05*9/18/(.05*9/18+.95*10/24))
check("decisioncompare","reject other levels",is.character(err(cmp(z,excludeIndeterminate=FALSE))), TRUE)
a=cmp(z,statComp=T,excludeIndeterminate=TRUE)
check("decisioncompare","three way Q/paired sample size",a$mcnemarTable$asDF$n,c(59,59,59,62))
a=cmp(z,referenceType="method",statComp=T,ci=T,excludeIndeterminate=TRUE)
check("decisioncompare","comparator pair denominators",a$comparatorDifferences$asDF$n,c(23,36,59,23,36,59,26,36,62))
b=cmb(showPairedComparison=T)
t=b$combinationTable$asDF
check("decisioncombine","all paired and three-way strategy counts",as.numeric(as.matrix(t[12:20,3:6])),as.numeric(do.call(rbind,lapply(list(c(1,2),c(1,3),c(2,3),c(1,2,3)),function(ix) {
 pos=rowSums(as.matrix(d[ix])=="P");p=d$Ref=="P"
 f=function(v)c(sum(v&p),sum(v&!p),sum(!v&p),sum(!v&!p))
 if(length(ix)==2)rbind(f(pos==2),f(pos>=1))else rbind(f(pos>=1),f(pos==3),f(pos>=2))
}))))
check("decisioncombine","majority sensitivity mid-P",tail(b$pairedComparisonTable$asDF$sensP,3),c(5/8,1/16,8/64))
b=cmb(z,showFrequency=T)
check("decisioncombine","multilevel collapse and NA removal",unique(rowSums(b$combinationTable$asDF[,3:6])),61)
check("decisioncombine","multilevel notice",grepl("level",notice(b)),TRUE)
y=decisioncalculator(TP=80,TN=91,FP=9,FN=20,pp=T,pprob=.01,showWorkload=T,workloadPopulationSize=400L,prevalenceScenarios="0.25,0.50",multiplecuts=T)
print(y$screeningWorkload$asDF);print(y$multipleCutoffTable$asDF)
check("decisioncalculator","expected TP at 25 percent",y$screeningWorkload$asDF$tp[y$screeningWorkload$asDF$prevalence==.25],80)
check("decisioncalculator","all cutoffs apply target PPV",sort(y$multipleCutoffTable$asDF$ppv),sort(c(.8/(.8+99*.09),100/(100+99*40),80/(80+99*15))))
check("decisioncalculator","negative input rejected",is.character(err(decisioncalculator(TP=-1))),TRUE)
check("decisioncalculator","normal fractional omit CI",all(is.na(decisioncalculator(TP=.5,FP=.5,TN=.5,FN=.5,ci=T)$epirTable_ratio$asDF$upper)),TRUE)
check("decisioncalculator","small weights omit CI",all(is.na(decisioncalculator(TP=1e-7,FP=1e-7,TN=1e-7,FN=1e-7,ci=T)$epirTable_ratio$asDF$upper)),TRUE)
for(strategy in c("serial_positive","serial_negative","parallel")){
 o=sequentialtests(strategy=strategy,population_size=101,prevalence=.137,test1_cost=2.5,test2_cost=3.3,show_cost_analysis=TRUE,show_formulas=TRUE)
 n2=switch(strategy,serial_positive=.137*.95+.863*.30,serial_negative=.137*.05+.863*.7,parallel=1)
 check("sequentialtests",paste(strategy,"expected total at N=101"),o$cost_analysis_table$asDF$total_cost[3],101*(2.5+n2*3.3))
 check("sequentialtests",paste(strategy,"flow sums"),sum(o$population_flow_table$asDF[3,c("true_pos","false_pos","true_neg","false_neg")]),101)
}
check("sequentialtests","refuse negative costs",is.character(err(sequentialtests(show_cost_analysis=T,test1_cost=-1))),TRUE)
for(cost in c(Inf,1e306)){
 a=err(sequentialtests(show_cost_analysis=T,test1_cost=cost))
 check("sequentialtests",paste("no infinite output at cost",cost),is.character(a)||all(is.finite(a$cost_analysis_table$asDF$total_cost)),TRUE)
}
for(rho in c(0,.5,1-1e-8,1-1e-10,1)){
 z=cotest(test1_sens=.9,test2_sens=.9,test1_spec=.8,test2_spec=.8,indep=FALSE,cond_dep_pos=rho,cond_dep_neg=rho)
 probs=z$cotestResultsTable$asDF$postProb[2:3]
 # Exclusive positive pattern probabilities are .09*(1-rho) vs .16*(1-rho).
 check("cotest",paste("exclusive positives rho",format(rho,digits=13)),probs,if(rho<1)rep(1/17,2)else rep(NA_real_,2))
}
z=cotest(indep=F,test1_sens=.9,test2_sens=.6,test1_spec=.7,test2_spec=.8,cond_dep_pos=-1,cond_dep_neg=-1)
check("cotest","Frechet truncation announced",grepl("truncated",notice(z)),TRUE)
check("cotest","both negative impossible among D",z$cotestResultsTable$asDF$postProb[5],0)
check("cotest","reject prevalence above one",is.character(err(cotest(prevalence=20))),TRUE)
tab=do.call(rbind,checks);write.csv(tab,"checks.csv",row.names=F);print(table(tab$name,tab$ok));print(tab[!tab$ok,]);print(sessionInfo())
stopifnot(nrow(tab) == 39, all(tab$ok))
ns <- asNamespace("meddecide")
joint <- ns$cotestClass$new(options=ns$cotestOptions$new(),data=data.frame())$.__enclos_env__$private$.jointCells
set.seed(1227)
p <- c(.01,.1,.25,.5,.75,.90,.99,runif(10,.01,.99))
grid <- expand.grid(p=p,q=p,phi=c(seq(-1,1,.1),1-1e-10,-1+1e-10,1-.Machine$double.eps,-1+.Machine$double.eps))
direct <- with(grid, pmin(p,q,pmax(0,p+q-1,p*q+phi*sqrt(p*q*(1-p)*(1-q)))))
truth <- with(grid,rbind(direct,p-direct,q-direct,1-p-q+direct))
fitted <- mapply(joint,grid$p,grid$q,grid$phi,MoreArgs=list(context="oracle"))
checks <- c(worst_abs_diff=max(abs(truth-fitted)), max_total_dev=max(abs(colSums(fitted)-1)),
            p_dev=max(abs(fitted[1,]+fitted[2,]-grid$p)),q_dev=max(abs(fitted[1,]+fitted[3,]-grid$q)))
cat("joint distributions",ncol(fitted),"\n"); print(checks)
stopifnot(all(is.finite(fitted)),all(fitted>=0),all(fitted<=1),all(checks<1e-14))
