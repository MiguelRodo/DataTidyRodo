\name{data_tidy_baskets}
\alias{data_tidy_baskets}
\docType{data}
\title{Grocery baskets}
\description{Products grouped into 420 shopping baskets, in long format.}
\usage{data_tidy_baskets}
\format{A data frame with 2128 rows and 2 columns.
Each row represents one product entry. Entries from the same line of the original file share a basket identifier.
\describe{
  \item{\code{basket_id}}{Sequential identifier assigned from the original line number.}
  \item{\code{item}}{Product label as supplied. Quantities and prices are unavailable.}
}}
\source{Miguel Rodo, STA5077Z teaching data. Converted from the variable-length rows of \code{exam_transactions.csv}.}
\examples{
data("data_tidy_baskets", package = "DataTidyRodo")
dim(data_tidy_baskets)
}
\keyword{datasets}
