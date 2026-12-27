\name{harness_countries}
\alias{harness_countries}
\title{Every country held, with its first day of results and what they carry}
\description{
Every country held, with its first day of results and what they carry.
}
\usage{
harness_countries()
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call. Where it takes a day, that is yesterday.

Endpoint: \code{GET /v1/countries}. Documentation: \url{https://harnessracingapi.com/documentation/countries}
}
