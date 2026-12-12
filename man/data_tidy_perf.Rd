\name{data_tidy_perf}
\alias{data_tidy_perf}
\docType{data}
\title{Developer skills and work habits}
\description{Eight simulated scores describing technical work, communication and daily routines.}
\usage{data_tidy_perf}
\format{A data frame with 100 rows and 8 columns.
Each row represents one simulated developer. Values use a unitless scale, including the two daily routine variables.
\describe{
  \item{\code{coding_test}}{Coding assessment score.}
  \item{\code{sys_design}}{System design score.}
  \item{\code{bug_fixing}}{Debugging score.}
  \item{\code{peer_review}}{Peer review score.}
  \item{\code{client_fb}}{Client feedback score.}
  \item{\code{presenting}}{Presentation score.}
  \item{\code{commute_dist}}{Commute distance score, without physical distance units.}
  \item{\code{coffee_cups}}{Coffee consumption score, which can be negative.}
}}
\source{Miguel Rodo, honours multivariate teaching data, 2026. Simulated records from \code{data_perf.csv}, version 1.2.0.}
\examples{
data("data_tidy_perf", package = "DataTidyRodo")
dim(data_tidy_perf)
}
\keyword{datasets}
