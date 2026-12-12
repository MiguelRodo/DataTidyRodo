library(DataTidyRodo)
catalogue <- read.csv(system.file("datasets.csv", package = "DataTidyRodo"),
                      stringsAsFactors = FALSE, colClasses = c(ref = "character"))
listed <- data(package = "DataTidyRodo")$results[, "Item"]
stopifnot(!anyDuplicated(catalogue$name), setequal(listed, catalogue$name))

# Set this to a directory of pinned source checkouts to compare original objects.
sources <- Sys.getenv("DATATIDYRODO_SOURCES")
for (i in seq_len(nrow(catalogue))) {
    entry <- catalogue[i, ]
    name <- entry$name
    loaded <- new.env(parent = emptyenv())
    data(list = name, package = "DataTidyRodo", envir = loaded)
    stopifnot(identical(ls(loaded), name),
              nrow(loaded[[name]]) == entry$rows,
              ncol(loaded[[name]]) == entry$columns,
              identical(loaded[[name]], getExportedValue("DataTidyRodo", name)))
    if (nzchar(sources) && grepl("^data/.*[.]rda$",entry$path) &&
        !grepl("DataTidy24STA5069Z$", entry$source)) {
        file <- file.path(sources, basename(entry$source), entry$path)
        original <- new.env(parent = emptyenv())
        stopifnot(identical(load(file, envir = original), name),
                  identical(loaded[[name]], original[[name]]))
    }
}
