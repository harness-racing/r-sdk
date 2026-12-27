\name{harness_horse_km_curve}
\alias{harness_horse_km_curve}
\title{A horse's km time start by start over its career, with the fitted trend}
\description{
A horse's km time start by start over its career, with the fitted trend.
}
\usage{
harness_horse_km_curve(id)
}
\arguments{
  \item{id}{a horse id, such as \code{hr_hs_94ah7z3h}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Analyst plan: \url{https://harnessracingapi.com/pricing}

Period: The horse's whole career. Counted: Each timed start is a point; trend_per_year is fitted through all of them, 3 or more. Scratched runners: Not counted: a horse that did not start has no start. Missing odds: No odds are used, so a runner without them counts like any other. Later races: Included. Each point has its date, so later ones can be left out; trend_per_year and best are over the whole career.

Endpoint: \code{GET /v1/stats/horses/\{id\}/km-curve}. Documentation: \url{https://harnessracingapi.com/documentation/stats-horse-curve}
}
