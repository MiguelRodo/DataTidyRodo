\name{data_tidy_coding}
\alias{data_tidy_coding}
\docType{data}
\title{Programming languages and editors}
\description{Simulated developer choices of language and development environment.}
\usage{data_tidy_coding}
\format{A data frame with 474 rows and 3 columns.
Each row represents one simulated developer. The supplied extract excludes VS Code users, so identifiers have gaps.
\describe{
  \item{\code{pid}}{Synthetic identifier.}
  \item{\code{language}}{Programming language. CPP denotes C++.}
  \item{\code{ide}}{Editor or integrated development environment.}
}}
\source{Miguel Rodo, honours multivariate teaching data, 2026. Simulated records from \code{data_coding.csv}, version 1.2.0.}
\examples{
data("data_tidy_coding", package = "DataTidyRodo")
dim(data_tidy_coding)
}
\keyword{datasets}
