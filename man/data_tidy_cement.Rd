\name{data_tidy_cement}
\alias{data_tidy_cement}
\docType{data}
\title{Heat released by setting cement}
\description{Composition and heat release for Portland cement mixtures.}
\usage{data_tidy_cement}
\format{A data frame with 13 rows and 5 columns.
Each row represents one cement sample.
\describe{
  \item{\code{Y}}{Heat released during setting, in calories per gram.}
  \item{\code{X1}}{Percentage of active ingredient 1.}
  \item{\code{X2}}{Percentage of active ingredient 2.}
  \item{\code{X3}}{Percentage of active ingredient 3.}
  \item{\code{X4}}{Percentage of active ingredient 4.}
}}
\source{Woods, Steinour and Starke (1932), Portland cement experiment. Course file \code{hald.csv}. Values checked against \code{MASS::cement}.}
\examples{
data("data_tidy_cement", package = "DataTidyRodo")
dim(data_tidy_cement)
}
\keyword{datasets}
