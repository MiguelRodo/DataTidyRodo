\name{data_tidy_yield}
\alias{data_tidy_yield}
\docType{data}
\title{Crop yield, farm conditions and management}
\description{Yield observations across farms with weather, soil, irrigation and agricultural inputs.}
\usage{data_tidy_yield}
\format{A data frame with 125 rows and 13 columns.
Each row represents one maize farm.
\describe{
  \item{\code{FarmID}}{Farm identifier.}
  \item{\code{CropYield}}{Maize yield.}
  \item{\code{Rainfall}}{Total annual rainfall.}
  \item{\code{TempC}}{Mean annual temperature in degrees Celsius.}
  \item{\code{TempF}}{Mean annual temperature in degrees Fahrenheit.}
  \item{\code{Fertilizer}}{Primary fertiliser type.}
  \item{\code{Sunlight}}{Average hours of sunlight per day.}
  \item{\code{SoilPH}}{Soil pH.}
  \item{\code{WindSpeed}}{Wind speed.}
  \item{\code{DistanceToWater}}{Distance to the nearest significant body of water.}
  \item{\code{Altitude}}{Elevation of the farm.}
  \item{\code{PesticideApplied}}{Whether pesticides were applied during the growing season (Yes or No).}
  \item{\code{Irrigation}}{Irrigation system (None, Sprinkler, Drip or Flood).}
}}
\source{Miguel Rodo, \pkg{DataTidyRodoSTA2005S}, branch \code{master}.
Source material: \code{data_tidy_yield.rda}.
\url{https://github.com/MiguelRodo/DataTidyRodoSTA2005S/blob/abb81a6ccd8743a57b9cd89b6cf2ca7ec7893792/data/data_tidy_yield.rda}}
\examples{
data("data_tidy_yield", package = "DataTidyRodo")
dim(data_tidy_yield)
}
\keyword{datasets}
