\name{harness_result}
\alias{harness_result}
\title{One finished race with every runner, its times and prize money}
\description{
One finished race with every runner, its times and prize money.
}
\usage{
harness_result(race)
}
\arguments{
  \item{race}{a race id, such as \code{hr_rc_3v98srd8}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Live, Complete or Analyst plan: \url{https://harnessracingapi.com/pricing}

Endpoint: \code{GET /v1/results/\{race\}}. Documentation: \url{https://harnessracingapi.com/documentation/result}
}
