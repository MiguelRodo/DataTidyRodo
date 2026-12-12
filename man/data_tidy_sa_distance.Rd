\name{data_tidy_sa_distance}
\alias{data_tidy_sa_distance}
\docType{data}
\title{Distances between South African cities}
\description{Pairwise distances between 12 South African locations in kilometres.}
\usage{data_tidy_sa_distance}
\format{A data frame with 12 rows and 12 columns.
Row origins follow the same order as the destination columns. The place names retain their original spelling.
\describe{
  \item{\code{Bloemfontein}}{Distance from the row location to Bloemfontein in kilometres.}
  \item{\code{CapeTown}}{Distance from the row location to Cape Town in kilometres.}
  \item{\code{Durban}}{Distance from the row location to Durban in kilometres.}
  \item{\code{EastLondon}}{Distance from the row location to East London in kilometres.}
  \item{\code{George}}{Distance from the row location to George in kilometres.}
  \item{\code{Johannesburg}}{Distance from the row location to Johannesburg in kilometres.}
  \item{\code{Kimberley}}{Distance from the row location to Kimberley in kilometres.}
  \item{\code{Pretoria}}{Distance from the row location to Pretoria in kilometres.}
  \item{\code{Nelspruit}}{Distance from the row location to Nelspruit in kilometres.}
  \item{\code{Skukuza}}{Distance from the row location to Skukuza in kilometres.}
  \item{\code{PortElizabeth}}{Distance from the row location to Port Elizabeth in kilometres.}
  \item{\code{Umtata}}{Distance from the row location to Umtata in kilometres.}
}}
\source{Miguel Rodo, STA5069Z multivariate course data. Prepared in the 2026 lecture materials and sourced from the 2025 package branch.}
\examples{
data("data_tidy_sa_distance", package = "DataTidyRodo")
dim(data_tidy_sa_distance)
}
\keyword{datasets}
