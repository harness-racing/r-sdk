\name{harness_horse_earnings}
\alias{harness_horse_earnings}
\title{A horse's prize money year by year, with starts and wins}
\description{
A horse's prize money year by year, with starts and wins.
}
\usage{
harness_horse_earnings(id)
}
\arguments{
  \item{id}{a horse id, such as \code{hr_hs_94ah7z3h}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Archive, Complete or Analyst plan: \url{https://harnessracingapi.com/pricing}

Endpoint: \code{GET /v1/horses/\{id\}/earnings}. Documentation: \url{https://harnessracingapi.com/documentation/horse-earnings}
}
