\name{data_tidy_tobacco}
\alias{data_tidy_tobacco}
\docType{data}
\title{Tobacco burn and chemical composition}
\description{Burn measurements and eight measures of tobacco composition.}
\usage{data_tidy_tobacco}
\format{A data frame with 25 rows and 9 columns.
Each row represents one tobacco sample.
\describe{
  \item{\code{burn}}{Burn measurement.}
  \item{\code{sugar}}{Sugar content.}
  \item{\code{nicotine}}{Nicotine content.}
  \item{\code{nitrogen}}{Nitrogen content.}
  \item{\code{chlorine}}{Chlorine content.}
  \item{\code{potas}}{Potassium content.}
  \item{\code{phospho}}{Phosphorus content.}
  \item{\code{calcium}}{Calcium content.}
  \item{\code{magnes}}{Magnesium content.}
}}
\source{Miguel Rodo, \pkg{DataTidy23RodoSTA2005S}, branch \code{master}.
Source material: \code{tobacco.txt}.
\url{https://github.com/MiguelRodo/DataTidy23RodoSTA2005S/blob/811a8f648dd40ea84459f52daa86dafedf8b2bad/data/data_tidy_tobacco.rda}}
\examples{
data("data_tidy_tobacco", package = "DataTidyRodo")
dim(data_tidy_tobacco)
}
\keyword{datasets}
