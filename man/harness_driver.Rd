\name{harness_driver}
\alias{harness_driver}
\title{A driver's profile and record}
\description{
A driver's profile and record.
}
\usage{
harness_driver(id)
}
\arguments{
  \item{id}{a driver id, such as \code{hr_dr_edf8pqmw}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Archive, Complete or Analyst plan: \url{https://harnessracingapi.com/pricing}

Endpoint: \code{GET /v1/drivers/\{id\}}. Documentation: \url{https://harnessracingapi.com/documentation/driver}
}
