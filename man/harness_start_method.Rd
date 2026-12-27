\name{harness_start_method}
\alias{harness_start_method}
\title{Autostart against standing start at a racecourse}
\description{
Autostart against standing start at a racecourse: wins, breaks and km times.
}
\usage{
harness_start_method(racecourse, distance = NULL)
}
\arguments{
  \item{racecourse}{a racecourse id, such as \code{hr_tk_rgvaf8vv}.}
  \item{distance}{the distance in metres, within 50 m.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Analyst plan: \url{https://harnessracingapi.com/pricing}

Period: Every season held. Counted: races and runners count whole fields. break_rate is a share of the runners in break_races, the races whose places cover every finisher. Scratched runners: Not counted: a horse that did not start has no start. Missing odds: No odds are used, so a runner without them counts like any other. Later races: Included, up to the last nightly build.

Endpoint: \code{GET /v1/stats/start-method}. Documentation: \url{https://harnessracingapi.com/documentation/stats-start}
}
