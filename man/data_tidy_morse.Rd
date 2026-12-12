\name{data_tidy_morse}
\alias{data_tidy_morse}
\docType{data}
\title{Morse code signal pairs}
\description{Responses to ordered pairs of Morse code signals for 26 letters and ten digits.}
\usage{data_tidy_morse}
\format{A data frame with 36 rows and 36 columns.
Rows and columns follow the same symbol order. Entries give the proportion of responses judging a pair to be the same. N1 to N0 denote the digits 1 through 9 and 0.
\describe{
  \item{\code{A}}{Response proportion for a pair ending in letter A.}
  \item{\code{B}}{Response proportion for a pair ending in letter B.}
  \item{\code{C}}{Response proportion for a pair ending in letter C.}
  \item{\code{D}}{Response proportion for a pair ending in letter D.}
  \item{\code{E}}{Response proportion for a pair ending in letter E.}
  \item{\code{F}}{Response proportion for a pair ending in letter F.}
  \item{\code{G}}{Response proportion for a pair ending in letter G.}
  \item{\code{H}}{Response proportion for a pair ending in letter H.}
  \item{\code{I}}{Response proportion for a pair ending in letter I.}
  \item{\code{J}}{Response proportion for a pair ending in letter J.}
  \item{\code{K}}{Response proportion for a pair ending in letter K.}
  \item{\code{L}}{Response proportion for a pair ending in letter L.}
  \item{\code{M}}{Response proportion for a pair ending in letter M.}
  \item{\code{N}}{Response proportion for a pair ending in letter N.}
  \item{\code{O}}{Response proportion for a pair ending in letter O.}
  \item{\code{P}}{Response proportion for a pair ending in letter P.}
  \item{\code{Q}}{Response proportion for a pair ending in letter Q.}
  \item{\code{R}}{Response proportion for a pair ending in letter R.}
  \item{\code{S}}{Response proportion for a pair ending in letter S.}
  \item{\code{T}}{Response proportion for a pair ending in letter T.}
  \item{\code{U}}{Response proportion for a pair ending in letter U.}
  \item{\code{V}}{Response proportion for a pair ending in letter V.}
  \item{\code{W}}{Response proportion for a pair ending in letter W.}
  \item{\code{X}}{Response proportion for a pair ending in letter X.}
  \item{\code{Y}}{Response proportion for a pair ending in letter Y.}
  \item{\code{Z}}{Response proportion for a pair ending in letter Z.}
  \item{\code{N1}}{Response proportion for a pair ending in digit 1.}
  \item{\code{N2}}{Response proportion for a pair ending in digit 2.}
  \item{\code{N3}}{Response proportion for a pair ending in digit 3.}
  \item{\code{N4}}{Response proportion for a pair ending in digit 4.}
  \item{\code{N5}}{Response proportion for a pair ending in digit 5.}
  \item{\code{N6}}{Response proportion for a pair ending in digit 6.}
  \item{\code{N7}}{Response proportion for a pair ending in digit 7.}
  \item{\code{N8}}{Response proportion for a pair ending in digit 8.}
  \item{\code{N9}}{Response proportion for a pair ending in digit 9.}
  \item{\code{N0}}{Response proportion for a pair ending in digit 0.}
}}
\source{Miguel Rodo, STA5069Z multivariate course data. Prepared in the 2026 lecture materials and sourced from the 2025 package branch.}
\examples{
data("data_tidy_morse", package = "DataTidyRodo")
dim(data_tidy_morse)
}
\keyword{datasets}
