\name{harness_par_times}
\alias{harness_par_times}
\title{The par winning km time at a racecourse, by distance and month}
\description{
The par winning km time at a racecourse, by distance and month.
}
\usage{
harness_par_times(id)
}
\arguments{
  \item{id}{a racecourse id, such as \code{hr_tk_rgvaf8vv}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Analyst plan: \url{https://harnessracingapi.com/pricing}

Period: This season and the five before it, or every season when those hold fewer than 5 races in that month. Counted: races is the winners with a km time that par_km is the middle of, 3 or more. Scratched runners: Not counted: a horse that did not start has no start. Missing odds: No odds are used, so a runner without them counts like any other. Later races: Included, up to the last nightly build.

Endpoint: \code{GET /v1/stats/racecourses/\{id\}/par}. Documentation: \url{https://harnessracingapi.com/documentation/stats-par}
}
