\name{data_tidy_ad}
\alias{data_tidy_ad}
\docType{data}
\title{Advertising spend and sales}
\description{Sales and expenditure on television, radio and newspaper advertising.}
\usage{data_tidy_ad}
\format{A data frame with 200 rows and 4 columns.
Each row represents one market.
\describe{
  \item{\code{TV}}{Television advertising budget in thousands of dollars.}
  \item{\code{radio}}{Radio advertising budget in thousands of dollars.}
  \item{\code{newspaper}}{Newspaper advertising budget in thousands of dollars.}
  \item{\code{sales}}{Product sales in the original teaching data scale.}
}}
\source{Miguel Rodo, \pkg{DataTidy23RodoSTA2005S}, branch \code{master}.
Source material: \code{Advertising.csv}.
\url{https://github.com/MiguelRodo/DataTidy23RodoSTA2005S/blob/811a8f648dd40ea84459f52daa86dafedf8b2bad/data/data_tidy_ad.rda}}
\examples{
data("data_tidy_ad", package = "DataTidyRodo")
dim(data_tidy_ad)
}
\keyword{datasets}
