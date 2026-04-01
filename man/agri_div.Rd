\name{agri_div}
\alias{agri_div}
\title{
Agricultural Diversification Indices
}

\description{
The agri_div function computes major agricultural crop diversification
indices from crop area or production data across years and zones.
}

\usage{
agri_div(data, summary = c("none","year","zone","overall"))
}

\arguments{
  \item{data}{
Input data frame containing Year, Zone, and crop variables (C1, C2, ...).
Each row represents crop area or production for a particular year and zone.
}

  \item{summary}{
Option to summarise diversification indices. The options include:
"none" (default) – returns row-wise indices,
"year" – returns year-wise mean indices,
"zone" – returns zone-wise mean indices,
"overall" – returns overall mean indices.
}
}

\details{
This function calculates commonly used crop diversification indices
based on crop share proportions. The indices computed include:

Herfindahl Index (HI), Simpson Index (SI), Entropy Index (EN),
Ogive Index (OI), and Maximum Proportion Index (IMP).

These indices help measure the degree of crop diversification or
concentration in agricultural systems.
}

\value{
  \item{HI}{Herfindahl Index indicating crop concentration.}
  \item{SI}{Simpson Index indicating crop diversification.}
  \item{EN}{Normalized Entropy Index measuring diversification.}
  \item{OI}{Ogive Index measuring deviation from equal crop distribution.}
  \item{IMP}{Maximum Proportion Index representing dominance of a single crop.}
  \item{Diversification}{Interpretation of diversification level (Low, Moderate, High).}
}

\references{
Joshi, P. K., Gulati, A., Birthal, P. S., & Tewari, L. (2004).
Agriculture diversification in South Asia: patterns, determinants,
and policy implications. Economic and Political Weekly.

Rathod, S., Surendra, H. S., Munirajappa, R., & Gowda, D. M. (2011).
Statistical appraisal on the extent of agriculture diversification in different district of Karnataka. Mysore Journal of Agricultural Sciences, 45(4), 788–794.

Simpson, E. H. (1949). Measurement of diversity. Nature, 163, 688.
}

\author{
Santosha Rathod, Mrinmoy Ray, Prabhat Kumar, Rahul Patil, Anil Kumar
}

\seealso{
herfindahl_index, simpson_index, entropy_index
}

\examples{
data <- data.frame(
Year = c(2020,2020,2021,2021),
Zone = c("North","South","North","South"),
Rice = c(100,80,90,70),
Wheat = c(80,60,70,50),
Maize = c(40,30,35,20),
Pulses = c(20,10,25,15)
)

agri_div(data)

agri_div(data, summary = "year")

agri_div(data, summary = "zone")
}

\keyword{agriculture}
\keyword{diversification}
\keyword{indices}
