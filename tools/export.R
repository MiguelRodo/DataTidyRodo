dir.create("tools/site-cache",showWarnings=FALSE)
for(f in list.files("data", pattern="\\.rda$",full.names=TRUE)){
  env <- new.env()
  nm <- load(f, envir=env)
  x <- env[[nm]]
  if (is.matrix(x)) {
    labels <- c("Historical ROA","Historical ROE","Historical ROS","Replacement ROA","Replacement ROE","Replacement ROS","Market Q","Excess value")
    dimnames(x) <- list(labels,labels)
    x <- data.frame(Measure=labels,x,check.names=FALSE)
  }
  x <- as.data.frame(x)
  utils::write.csv(x,file.path("tools/site-cache",paste0(nm,".csv")),row.names=FALSE,na="NA",fileEncoding="UTF-8")
  writeLines(vapply(x,function(v) class(v)[1],character(1)),file.path("tools/site-cache",paste0(nm,".types")))
}
