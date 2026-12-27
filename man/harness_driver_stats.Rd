\name{harness_driver_stats}
\alias{harness_driver_stats}
\title{A driver's strike rate and place rate, for the season and the last 14 and 30 days}
\description{
A driver's strike rate and place rate, for the season and the last 14 and 30 days.
}
\usage{
harness_driver_stats(id, season = NULL)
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

Period: The season asked for, this one by default, and the 30 and 14 days before the last nightly build. Counted: drives is every start held in a finished race. Older races of which only the winner is held are in it too, which lifts a win rate; \code{harness_driver_distances()} counts whole fields only. Scratched runners: Not counted: a horse that did not start has no start. Missing odds: Only profit uses odds. with_odds is how many drives had a final price; the others are left out of profit, never taken as a loss. Later races: Included. The season runs to its end or to the last build, and the 30 and 14 days are the latest ones. For a race already run, \code{harness_form_guide()} gives the driver's 30 days before it.

Endpoint: \code{GET /v1/stats/drivers/\{id\}}. Documentation: \url{https://harnessracingapi.com/documentation/stats-driver}
}
