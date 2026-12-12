\name{data_tidy_paper}
\alias{data_tidy_paper}
\docType{data}
\title{Paired pulp and paper measurements}
\description{Four pulp measurements paired with four paper measurements for each observation.}
\usage{data_tidy_paper}
\format{A data frame with 62 rows and 8 columns.
Each row represents one paired pulp and paper observation.
\describe{
  \item{\code{pulp_1}}{Measurement 1 of the pulp sample.}
  \item{\code{pulp_2}}{Measurement 2 of the pulp sample.}
  \item{\code{pulp_3}}{Measurement 3 of the pulp sample.}
  \item{\code{pulp_4}}{Measurement 4 of the pulp sample.}
  \item{\code{paper_1}}{Measurement 1 of the paper sample.}
  \item{\code{paper_2}}{Measurement 2 of the paper sample.}
  \item{\code{paper_3}}{Measurement 3 of the paper sample.}
  \item{\code{paper_4}}{Measurement 4 of the paper sample.}
}}
\source{Miguel Rodo, \pkg{DataTidy23RodoHonsMult}, branch \code{2024}.
Source material: \code{T7-7.dat}.
\url{https://github.com/MiguelRodo/DataTidy23RodoHonsMult/blob/31ac32de63dcc18a9dea54334e54ddda195316f3/data/data_tidy_paper.rda}}
\examples{
data("data_tidy_paper", package = "DataTidyRodo")
dim(data_tidy_paper)
}
\keyword{datasets}
