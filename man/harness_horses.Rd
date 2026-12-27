\name{harness_horses}
\alias{harness_horses}
\title{Horses by country, sex or year of birth}
\description{
Horses by country, sex or year of birth.
}
\usage{
harness_horses(country = NULL, born = NULL, sex = NULL, page = NULL, cursor = NULL,
  limit = NULL, max = NULL)
}
\arguments{
  \item{country}{one or more countries by their two letters, such as \code{"SE"} or \code{c("SE", "NO")}.}
  \item{born}{a year of birth.}
  \item{sex}{\code{mare}, \code{gelding} or \code{stallion}.}
  \item{page}{which page, from 1.}
  \item{cursor}{where a page starts, from \code{meta(x)$next_cursor}.}
  \item{limit}{rows a page, up to 50.}
  \item{max}{how many rows to read in all, asking for further pages as needed. One page when left out, and \code{Inf} for every row.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Archive, Complete or Analyst plan: \url{https://harnessracingapi.com/pricing}

Endpoint: \code{GET /v1/horses}. Documentation: \url{https://harnessracingapi.com/documentation/horses}
}
