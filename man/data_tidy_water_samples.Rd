\name{data_tidy_water_samples}
\alias{data_tidy_water_samples}
\docType{data}
\title{Water samples at monitoring sites}
\description{Simulated water chemistry readings from several sampling locations.}
\usage{data_tidy_water_samples}
\format{A data frame with 48 rows and 6 columns.
Each row represents a single water sample.
\describe{
  \item{\code{sample_id}}{Unique sample identifier.}
  \item{\code{site}}{Sampling location label.}
  \item{\code{conductivity}}{Electrical conductivity in microsiemens per centimetre.}
  \item{\code{nitrate}}{Nitrate concentration in milligrams per litre.}
  \item{\code{oxygen}}{Dissolved oxygen in milligrams per litre.}
  \item{\code{turbidity}}{Turbidity in nephelometric turbidity units (NTU).}
}}
\source{Miguel Rodo, STA5077Z dimension reduction teaching data, 2026. Supplied as \code{water_samples.csv}.}
\examples{
data("data_tidy_water_samples", package = "DataTidyRodo")
dim(data_tidy_water_samples)
}
\keyword{datasets}
