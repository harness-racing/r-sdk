\name{harness_odds_history}
\alias{harness_odds_history}
\title{Every win price read for a race, runner by runner}
\description{
Every win price read for a race, runner by runner.
}
\usage{
harness_odds_history(race)
}
\arguments{
  \item{race}{a race id, such as \code{hr_rc_3v98srd8}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Live, Complete or Analyst plan: \url{https://harnessracingapi.com/pricing}

Endpoint: \code{GET /v1/odds/\{race\}/history}. Documentation: \url{https://harnessracingapi.com/documentation/odds-history}
}
