\name{harness_odds}
\alias{harness_odds}
\title{The win price of every runner}
\description{
The win price of every runner: the latest before the start, and the final one once run.
}
\usage{
harness_odds(race)
}
\arguments{
  \item{race}{a race id, such as \code{hr_rc_3v98srd8}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Live, Complete or Analyst plan: \url{https://harnessracingapi.com/pricing}

Endpoint: \code{GET /v1/odds/\{race\}}. Documentation: \url{https://harnessracingapi.com/documentation/odds}
}
