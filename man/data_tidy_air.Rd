\name{data_tidy_air}
\alias{data_tidy_air}
\docType{data}
\title{Air pollution and weather}
\description{Wind and radiation measurements alongside concentrations of air pollutants.}
\usage{data_tidy_air}
\format{A data frame with 42 rows and 7 columns.
Each row represents one air quality observation.
\describe{
  \item{\code{wind}}{Wind speed.}
  \item{\code{radiation}}{Solar radiation.}
  \item{\code{co}}{Carbon monoxide.}
  \item{\code{no}}{Nitric oxide.}
  \item{\code{no2}}{Nitrogen dioxide.}
  \item{\code{o3}}{Ozone.}
  \item{\code{hc}}{Hydrocarbons.}
}}
\source{Miguel Rodo, \pkg{DataTidy23RodoHonsMult}, branch \code{2024}.
Source material: \code{Air Pollution Data.csv}.
\url{https://github.com/MiguelRodo/DataTidy23RodoHonsMult/blob/31ac32de63dcc18a9dea54334e54ddda195316f3/data/data_tidy_air.rda}}
\examples{
data("data_tidy_air", package = "DataTidyRodo")
dim(data_tidy_air)
}
\keyword{datasets}
