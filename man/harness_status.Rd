\name{harness_status}
\alias{harness_status}
\title{Whether results are arriving, and when each country's last came in}
\description{
Whether results are arriving, and when each country's last came in.
}
\usage{
harness_status()
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call. Where it takes a day, that is yesterday.

Endpoint: \code{GET /v1/status}. Documentation: \url{https://harnessracingapi.com/documentation/status}
}
