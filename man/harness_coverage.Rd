\name{harness_coverage}
\alias{harness_coverage}
\title{What is held against what was raced, by country and season since 2015}
\description{
What is held against what was raced, by country and season since 2015.
}
\usage{
harness_coverage(country = NULL)
}
\arguments{
  \item{country}{one or more countries by their two letters, such as \code{"SE"} or \code{c("SE", "NO")}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call. Where it takes a day, that is yesterday.

Endpoint: \code{GET /v1/coverage}. Documentation: \url{https://harnessracingapi.com/documentation/coverage}
}
