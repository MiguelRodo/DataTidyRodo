\name{data_tidy_turtle}
\alias{data_tidy_turtle}
\docType{data}
\title{Turtle measurements by sex}
\description{Length, width and height observations for male and female turtles.}
\usage{data_tidy_turtle}
\format{A data frame with 49 rows and 4 columns.
Each row represents one painted turtle.
\describe{
  \item{\code{gender}}{Sex as recorded in the source (male or female).}
  \item{\code{length}}{Shell length.}
  \item{\code{width}}{Shell width.}
  \item{\code{height}}{Shell height.}
}}
\source{Miguel Rodo, \pkg{DataTidy23RodoHonsMult}, branch \code{2024}.
Source material: \code{turtle.csv}.
\url{https://github.com/MiguelRodo/DataTidy23RodoHonsMult/blob/31ac32de63dcc18a9dea54334e54ddda195316f3/data/data_tidy_turtle.rda}}
\examples{
data("data_tidy_turtle", package = "DataTidyRodo")
dim(data_tidy_turtle)
}
\keyword{datasets}
