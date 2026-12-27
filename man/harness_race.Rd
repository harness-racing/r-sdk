\name{harness_race}
\alias{harness_race}
\title{One race before or after the start, with every runner, the going and the weather}
\description{
One race before or after the start, with every runner, the going and the weather.
}
\usage{
harness_race(id)
}
\arguments{
  \item{id}{a race id, such as \code{hr_rc_3v98srd8}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Live, Complete or Analyst plan: \url{https://harnessracingapi.com/pricing}

Endpoint: \code{GET /v1/races/\{id\}}. Documentation: \url{https://harnessracingapi.com/documentation/race}
}
