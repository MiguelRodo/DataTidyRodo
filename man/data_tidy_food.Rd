\name{data_tidy_food}
\alias{data_tidy_food}
\docType{data}
\title{Nutrient content of food portions}
\description{Seven original measurements for each food portion. Derived columns and cluster labels were omitted.}
\usage{data_tidy_food}
\format{A data frame with 961 rows and 7 columns.
Each row represents a food portion. The source provides no food names.
\describe{
  \item{\code{fat_grams}}{Total fat in grams.}
  \item{\code{food_energy_calories}}{Food energy in dietary calories.}
  \item{\code{carbohydrates_grams}}{Carbohydrate in grams.}
  \item{\code{protein_grams}}{Protein in grams.}
  \item{\code{cholesterol_mg}}{Cholesterol in milligrams.}
  \item{\code{weight_grams}}{Portion weight in grams.}
  \item{\code{saturated_fat_grams}}{Saturated fat in grams.}
}}
\source{Miguel Rodo, STA5069Z multivariate course data. Prepared in the 2026 lecture materials and sourced from the 2025 package branch.}
\examples{
data("data_tidy_food", package = "DataTidyRodo")
dim(data_tidy_food)
}
\keyword{datasets}
