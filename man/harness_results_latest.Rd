\name{harness_results_latest}
\alias{harness_results_latest}
\title{Results that came in since a time you give, newest first}
\description{
Results that came in since a time you give, newest first. Made for asking again and again.
}
\usage{
harness_results_latest(since = NULL, country = NULL, limit = NULL)
}
\arguments{
  \item{since}{a time in UTC, as \code{YYYY-MM-DDTHH:MM:SSZ} or a \code{POSIXct}. That second itself is not included.}
  \item{country}{one or more countries by their two letters, such as \code{"SE"} or \code{c("SE", "NO")}.}
  \item{limit}{rows a page, up to 50.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Live, Complete or Analyst plan: \url{https://harnessracingapi.com/pricing}

Endpoint: \code{GET /v1/results/latest}. Documentation: \url{https://harnessracingapi.com/documentation/results-latest}
}
