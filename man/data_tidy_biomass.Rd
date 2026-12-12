\name{data_tidy_biomass}
\alias{data_tidy_biomass}
\docType{data}
\title{Biomass and soil measurements}
\description{Biomass at three locations with vegetation type, salinity, pH and mineral measurements.}
\usage{data_tidy_biomass}
\format{A data frame with 45 rows and 8 columns.
Each row represents one vegetation sample.
\describe{
  \item{\code{loc}}{Location code (OI, SI or SM).}
  \item{\code{type}}{Vegetation code (DVEG, SHRT or TALL).}
  \item{\code{bio}}{Biomass measurement.}
  \item{\code{sal}}{Salinity.}
  \item{\code{pH}}{Soil pH.}
  \item{\code{K}}{Potassium measurement.}
  \item{\code{Na}}{Sodium measurement.}
  \item{\code{Zn}}{Zinc measurement.}
}}
\source{Miguel Rodo, \pkg{DataTidy23RodoSTA2005S}, branch \code{master}.
Source material: \code{biomass.csv}.
\url{https://github.com/MiguelRodo/DataTidy23RodoSTA2005S/blob/811a8f648dd40ea84459f52daa86dafedf8b2bad/data/data_tidy_biomass.rda}}
\examples{
data("data_tidy_biomass", package = "DataTidyRodo")
dim(data_tidy_biomass)
}
\keyword{datasets}
