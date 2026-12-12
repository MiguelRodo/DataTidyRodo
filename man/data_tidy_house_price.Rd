\name{data_tidy_house_price}
\alias{data_tidy_house_price}
\docType{data}
\title{House size, assessed value and selling price}
\description{Assessed values and sale prices for houses of different sizes.}
\usage{data_tidy_house_price}
\format{A data frame with 20 rows and 3 columns.
Each row represents one house.
\describe{
  \item{\code{size}}{Size of the house.}
  \item{\code{assessed_value}}{Assessed value of the property.}
  \item{\code{selling_price}}{Price paid for the property.}
}}
\source{Miguel Rodo, \pkg{DataTidy23RodoHonsMult}, branch \code{2024}.
Source material: \code{T7-1.DAT}.
\url{https://github.com/MiguelRodo/DataTidy23RodoHonsMult/blob/31ac32de63dcc18a9dea54334e54ddda195316f3/data/data_tidy_house_price.rda}}
\examples{
data("data_tidy_house_price", package = "DataTidyRodo")
dim(data_tidy_house_price)
}
\keyword{datasets}
