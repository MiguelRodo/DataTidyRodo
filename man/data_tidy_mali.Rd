\name{data_tidy_mali}
\alias{data_tidy_mali}
\docType{data}
\title{Crops and livestock on family farms in Mali}
\description{Family farm observations include distance to a road, crop measurements and counts of livestock.}
\usage{data_tidy_mali}
\format{A data frame with 76 rows and 9 columns.
Each row represents one family farm surveyed in the Sikasso region of Mali.
\describe{
  \item{\code{family}}{Number of people in the household.}
  \item{\code{dist_rd}}{Distance to the nearest passable road in kilometres.}
  \item{\code{cotton}}{Hectares of cotton planted in 2000.}
  \item{\code{maize}}{Hectares of maize planted in 2000.}
  \item{\code{sorg}}{Hectares of sorghum planted in 2000.}
  \item{\code{millet}}{Hectares of millet planted in 2000.}
  \item{\code{bull}}{Number of bullocks or draught animals.}
  \item{\code{cattle}}{Total number of cattle.}
  \item{\code{goats}}{Total number of goats.}
}}
\source{Miguel Rodo, \pkg{DataTidy23RodoHonsMult}, branch \code{2024}.
Source material: \code{MaliFamilyFarmData.csv}.
\url{https://github.com/MiguelRodo/DataTidy23RodoHonsMult/blob/31ac32de63dcc18a9dea54334e54ddda195316f3/data/data_tidy_mali.rda}}
\examples{
data("data_tidy_mali", package = "DataTidyRodo")
dim(data_tidy_mali)
}
\keyword{datasets}
