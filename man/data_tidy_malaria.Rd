\name{data_tidy_malaria}
\alias{data_tidy_malaria}
\docType{data}
\title{Simulated malaria study}
\description{Synthetic severity scores and 1,000 simulated gene measurements. No patient records are included.}
\usage{data_tidy_malaria}
\format{A data frame with 100 rows and 1003 columns.
Each row represents one simulated participant. This is the full table from which smaller course examples were drawn.}
\details{\describe{
  \item{\code{pid}}{Synthetic participant identifier.}
  \item{\code{severity}}{Simulated severity score on a continuous scale.}
  \item{\code{sex}}{Simulated sex category.}
  \item{\code{gene_1} through \code{gene_1000}}{Simulated gene measurements in arbitrary units. The numeric suffix identifies the feature.}
}}
\source{Miguel Rodo, honours multivariate teaching data, 2026. Simulated records from \code{data_malaria.csv}, version 1.2.0.}
\examples{
data("data_tidy_malaria", package = "DataTidyRodo")
dim(data_tidy_malaria)
}
\keyword{datasets}
