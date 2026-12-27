\name{harness_driver_racecourses}
\alias{harness_driver_racecourses}
\title{A driver's strike rate at each racecourse}
\description{
A driver's strike rate at each racecourse.
}
\usage{
harness_driver_racecourses(id, season = NULL)
}
\arguments{
  \item{id}{a driver id, such as \code{hr_dr_edf8pqmw}.}
  \item{season}{a year, such as 2026.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Analyst plan: \url{https://harnessracingapi.com/pricing}

Period: Every season held, or the one asked for. Counted: drives is every start held in a finished race. Older races of which only the winner is held are in it too, which lifts a win rate. Scratched runners: Not counted: a horse that did not start has no start. Missing odds: No odds are used, so a runner without them counts like any other. Later races: Included, up to the last nightly build.

Endpoint: \code{GET /v1/stats/drivers/\{id\}/racecourses}. Documentation: \url{https://harnessracingapi.com/documentation/stats-driver-courses}
}
