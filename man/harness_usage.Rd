\name{harness_usage}
\alias{harness_usage}
\title{Your plan, the calls you made today and your limits}
\description{
Your plan, the calls you made today and your limits. It does not count as a call.
}
\usage{
harness_usage()
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call. Where it takes a day, that is yesterday.

Endpoint: \code{GET /v1/usage}. Documentation: \url{https://harnessracingapi.com/documentation/usage}
}
