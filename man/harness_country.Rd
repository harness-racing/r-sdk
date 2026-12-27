\name{harness_country}
\alias{harness_country}
\title{One country in full, with its racecourses and how fresh its results are}
\description{
One country in full, with its racecourses and how fresh its results are.
}
\usage{
harness_country(code)
}
\arguments{
  \item{code}{a country's two letters, such as \code{SE}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call. Where it takes a day, that is yesterday.

Endpoint: \code{GET /v1/countries/\{code\}}. Documentation: \url{https://harnessracingapi.com/documentation/country}
}
