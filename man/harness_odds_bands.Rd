\name{harness_odds_bands}
\alias{harness_odds_bands}
\title{Runners grouped by final price}
\description{
Runners grouped by final price: how often each group wins, beside what the price said.
}
\usage{
harness_odds_bands(country = NULL, season = NULL)
}
\arguments{
  \item{country}{one or more countries by their two letters, such as \code{"SE"} or \code{c("SE", "NO")}.}
  \item{season}{a year, such as 2026.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Analyst plan: \url{https://harnessracingapi.com/pricing}

Period: Every season held, or the one asked for. Counted: runners is every runner with a final price in that band. Scratched runners: Not counted: a horse that did not start has no start. Missing odds: A runner without a final price is in no band. Later races: Included, up to the last nightly build.

Endpoint: \code{GET /v1/stats/odds-bands}. Documentation: \url{https://harnessracingapi.com/documentation/stats-odds-bands}
}
