\name{data_tidy_air_quality}
\alias{data_tidy_air_quality}
\docType{data}
\title{Particulate matter and local conditions}
\description{Particulate matter observations with measures of traffic, industrial activity, weather, the calendar and urban greenery.}
\usage{data_tidy_air_quality}
\format{A data frame with 150 rows and 9 columns.
Each row represents one air quality observation at a monitoring station.
\describe{
  \item{\code{particulate_matter}}{Fine particulate matter concentration in micrograms per cubic metre.}
  \item{\code{traffic_density}}{Vehicles per hour in the area.}
  \item{\code{industrial_activity}}{Nearby industrial activity (None, Low, Moderate or High).}
  \item{\code{temperature}}{Average ambient temperature in degrees Celsius.}
  \item{\code{humidity}}{Average relative humidity as a percentage.}
  \item{\code{wind_speed}}{Average wind speed in metres per second.}
  \item{\code{day_of_week}}{Day of the week.}
  \item{\code{holiday}}{Public holiday indicator (Yes or No).}
  \item{\code{urban_greenery}}{Percentage of the area covered by green space.}
}}
\source{Miguel Rodo, \pkg{DataTidyRodoSTA2005S}, branch \code{master}.
Source material: \code{data_tidy_air_quality.rda}.
\url{https://github.com/MiguelRodo/DataTidyRodoSTA2005S/blob/abb81a6ccd8743a57b9cd89b6cf2ca7ec7893792/data/data_tidy_air_quality.rda}}
\examples{
data("data_tidy_air_quality", package = "DataTidyRodo")
dim(data_tidy_air_quality)
}
\keyword{datasets}
