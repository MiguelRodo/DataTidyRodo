\name{data_tidy_energy_use}
\alias{data_tidy_energy_use}
\docType{data}
\title{Simulated household energy consumption}
\description{Synthetic electricity consumption in kilowatt-hours with household characteristics, weather and calendar variables.}
\usage{data_tidy_energy_use}
\format{A data frame with 150 rows and 10 columns.
Each row represents one simulated household for one day.
\describe{
  \item{\code{consumption_kwh}}{Daily electricity consumption in kilowatt-hours.}
  \item{\code{outside_temperature}}{Daily average outdoor temperature in degrees Celsius.}
  \item{\code{humidity}}{Daily average relative humidity as a percentage.}
  \item{\code{wind_speed}}{Daily average wind speed in metres per second.}
  \item{\code{household_size}}{Number of people in the household.}
  \item{\code{appliance_index}}{Appliance use intensity on a scale from 0 to 100.}
  \item{\code{energy_efficiency}}{Household efficiency rating (Poor, Average, Good or Excellent).}
  \item{\code{solar_installed}}{Whether the household has solar panels (Yes or No).}
  \item{\code{day_of_week}}{Day of the week.}
  \item{\code{holiday}}{Public holiday indicator (1 for a holiday, 0 otherwise).}
}}
\source{Miguel Rodo, \pkg{DataTidyRodoSTA2005S}, branch \code{master}.
Source material: \code{data_tidy_energy_consumption.qmd}.
\url{https://github.com/MiguelRodo/DataTidyRodoSTA2005S/blob/abb81a6ccd8743a57b9cd89b6cf2ca7ec7893792/data/data_tidy_energy_use.rda}}
\examples{
data("data_tidy_energy_use", package = "DataTidyRodo")
dim(data_tidy_energy_use)
}
\keyword{datasets}
