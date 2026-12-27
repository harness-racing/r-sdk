\name{harness_driver_distances}
\alias{harness_driver_distances}
\title{A driver's strike rate, place rate and average km time for each distance band}
\description{
A driver's strike rate, place rate and average km time for each distance band.
}
\usage{
harness_driver_distances(id, season = NULL, racecourse = NULL)
}
\arguments{
  \item{id}{a driver id, such as \code{hr_dr_edf8pqmw}.}
  \item{season}{a year, such as 2026.}
  \item{racecourse}{a racecourse id, such as \code{hr_tk_rgvaf8vv}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Analyst plan: \url{https://harnessracingapi.com/pricing}

Period: Every season held, or the one asked for. Counted: starts is every start in a race with the whole field known; the rates are shares of it. Scratched runners: Not counted: a horse that did not start has no start. Missing odds: No odds are used, so a runner without them counts like any other. Later races: Included, up to the last nightly build.

Endpoint: \code{GET /v1/stats/drivers/\{id\}/distances}. Documentation: \url{https://harnessracingapi.com/documentation/stats-driver-distances}
}
