\name{data_tidy_chicken_bone}
\alias{data_tidy_chicken_bone}
\docType{data}
\title{Chicken skull and leg bone measurements}
\description{Skull dimensions and femur and tibia lengths for chickens.}
\usage{data_tidy_chicken_bone}
\format{A data frame with 276 rows and 4 columns.
Each row represents one chicken.
\describe{
  \item{\code{skull_length}}{Length of the skull.}
  \item{\code{skull_breadth}}{Breadth of the skull.}
  \item{\code{femur_length}}{Length of the femur.}
  \item{\code{tibia_length}}{Length of the tibia.}
}}
\source{Miguel Rodo, \pkg{DataTidy23RodoHonsMult}, branch \code{2024}.
Source material: \code{chickenbone.txt}.
\url{https://github.com/MiguelRodo/DataTidy23RodoHonsMult/blob/31ac32de63dcc18a9dea54334e54ddda195316f3/data/data_tidy_chicken_bone.rda}}
\examples{
data("data_tidy_chicken_bone", package = "DataTidyRodo")
dim(data_tidy_chicken_bone)
}
\keyword{datasets}
