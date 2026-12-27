\name{harness_race_runners}
\alias{harness_race_runners}
\title{Only the runners of one race}
\description{
Only the runners of one race. In saddle cloth order before the start, in finishing order after it.
}
\usage{
harness_race_runners(id)
}
\arguments{
  \item{id}{a race id, such as \code{hr_rc_3v98srd8}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Live, Complete or Analyst plan: \url{https://harnessracingapi.com/pricing}

Endpoint: \code{GET /v1/races/\{id\}/runners}. Documentation: \url{https://harnessracingapi.com/documentation/race-runners}
}
