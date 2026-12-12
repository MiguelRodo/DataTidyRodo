\name{data_tidy_curved_sensor}
\alias{data_tidy_curved_sensor}
\docType{data}
\title{Three-dimensional sensor readings}
\description{Simulated points on a curved path, with a separate reference position.}
\usage{data_tidy_curved_sensor}
\format{A data frame with 180 rows and 5 columns.
Each row represents one point.
\describe{
  \item{\code{point_id}}{Unique point identifier.}
  \item{\code{x1}}{First coordinate in the supplied scale.}
  \item{\code{x2}}{Second coordinate in the supplied scale.}
  \item{\code{x3}}{Third coordinate in the supplied scale.}
  \item{\code{position}}{Reference position along the path, separate from the three sensor coordinates.}
}}
\source{Miguel Rodo, STA5077Z dimension reduction teaching data, 2026. Supplied as \code{curved_sensor.csv}.}
\examples{
data("data_tidy_curved_sensor", package = "DataTidyRodo")
dim(data_tidy_curved_sensor)
}
\keyword{datasets}
