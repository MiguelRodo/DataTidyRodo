\name{data_tidy_giraffe}
\alias{data_tidy_giraffe}
\docType{data}
\title{Male giraffe measurements}
\description{Body and neck measurements from a simple regression practical.}
\usage{data_tidy_giraffe}
\format{A data frame with 35 rows and 7 columns.
Each row represents one male giraffe. The two adjusted masses are the values supplied by the source and can differ slightly from subtraction of the rounded measurements.
\describe{
  \item{\code{bodymass}}{Total body mass in kilograms.}
  \item{\code{shoulder.height}}{Height at the shoulder in metres.}
  \item{\code{headmass}}{Head mass in kilograms.}
  \item{\code{neckmass}}{Neck mass in kilograms.}
  \item{\code{age}}{Age in years where recorded.}
  \item{\code{body.neck.mass}}{Body mass excluding neck mass, in kilograms.}
  \item{\code{body.no.neck}}{Body mass excluding head and neck mass, in kilograms.}
}}
\source{SEEC simple regression practical, \code{giraffe_male.csv}.}
\examples{
data("data_tidy_giraffe", package = "DataTidyRodo")
dim(data_tidy_giraffe)
}
\keyword{datasets}
