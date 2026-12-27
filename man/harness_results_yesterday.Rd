\name{harness_results_yesterday}
\alias{harness_results_yesterday}
\title{Every race from yesterday, at each racecourse's own day, with every runner}
\description{
Every race from yesterday, at each racecourse's own day, with every runner.
}
\usage{
harness_results_yesterday(country = NULL, page = NULL, cursor = NULL, limit = NULL, max
  = NULL)
}
\arguments{
  \item{country}{one or more countries by their two letters, such as \code{"SE"} or \code{c("SE", "NO")}.}
  \item{page}{which page, from 1.}
  \item{cursor}{where a page starts, from \code{meta(x)$next_cursor}.}
  \item{limit}{rows a page, up to 50.}
  \item{max}{how many rows to read in all, asking for further pages as needed. One page when left out, and \code{Inf} for every row.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call. Where it takes a day, that is yesterday.

Endpoint: \code{GET /v1/results/yesterday}. Documentation: \url{https://harnessracingapi.com/documentation/results-yesterday}
}
