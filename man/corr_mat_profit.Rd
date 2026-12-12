\name{corr_mat_profit}
\alias{corr_mat_profit}
\docType{data}
\title{Correlations between profitability measures}
\description{Pairwise correlations for eight accounting and market measures for firms operating in 1977.}
\usage{corr_mat_profit}
\format{An 8 by 8 numeric correlation matrix. Rows and columns are ordered as historical return on assets, equity and sales, replacement return on assets, equity and sales, market Q ratio, and market relative excess value. The matrix has no dimension names.}
\source{Miguel Rodo, \pkg{DataTidy23RodoHonsMult}, branch \code{2024}.
The matrix is transcribed in \code{DataTidy.qmd}.
\url{https://github.com/MiguelRodo/DataTidy23RodoHonsMult/blob/31ac32de63dcc18a9dea54334e54ddda195316f3/data/corr_mat_profit.rda}}
\examples{
data("corr_mat_profit", package = "DataTidyRodo")
dim(corr_mat_profit)
}
\keyword{datasets}
