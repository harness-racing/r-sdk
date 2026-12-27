\name{harness_odds_movers}
\alias{harness_odds_movers}
\title{Runners whose win price moved most in the last hour, in races off in the next 3 hours}
\description{
Runners whose win price moved most in the last hour, in races off in the next 3 hours.
}
\usage{
harness_odds_movers(country = NULL, limit = NULL)
}
\arguments{
  \item{country}{one or more countries by their two letters, such as \code{"SE"} or \code{c("SE", "NO")}.}
  \item{limit}{rows a page, up to 50.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Live, Complete or Analyst plan: \url{https://harnessracingapi.com/pricing}

Endpoint: \code{GET /v1/odds/movers}. Documentation: \url{https://harnessracingapi.com/documentation/odds-movers}
}
