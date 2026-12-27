\name{harness_horse}
\alias{harness_horse}
\title{A horse's profile, with its record and best km time}
\description{
A horse's profile, with its record and best km time.
}
\usage{
harness_horse(id)
}
\arguments{
  \item{id}{a horse id, such as \code{hr_hs_94ah7z3h}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Archive, Complete or Analyst plan: \url{https://harnessracingapi.com/pricing}

Endpoint: \code{GET /v1/horses/\{id\}}. Documentation: \url{https://harnessracingapi.com/documentation/horse}
}
