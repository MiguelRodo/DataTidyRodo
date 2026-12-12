\name{data_tidy_stress}
\alias{data_tidy_stress}
\docType{data}
\title{Working hours and job satisfaction}
\description{Simulated working conditions, earnings and stress scores.}
\usage{data_tidy_stress}
\format{A data frame with 500 rows and 6 columns.
Each row represents one simulated worker.
\describe{
  \item{\code{age}}{Age in years.}
  \item{\code{income}}{Annual income in dollars.}
  \item{\code{satisfaction}}{Job satisfaction on a scale from 0 to 10.}
  \item{\code{experience}}{Years of work experience.}
  \item{\code{hours}}{Average hours worked per week.}
  \item{\code{stress}}{Stress score. Higher values indicate more stress.}
}}
\source{Miguel Rodo, honours multivariate teaching data, \code{data_tidy_stress.csv}.}
\examples{
data("data_tidy_stress", package = "DataTidyRodo")
dim(data_tidy_stress)
}
\keyword{datasets}
