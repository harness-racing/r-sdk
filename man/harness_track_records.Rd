\name{harness_track_records}
\alias{harness_track_records}
\title{The fastest winning km time at each distance and start, with the horse that set it}
\description{
The fastest winning km time at each distance and start, with the horse that set it.
}
\usage{
harness_track_records(id)
}
\arguments{
  \item{id}{a racecourse id, such as \code{hr_tk_rgvaf8vv}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Analyst plan: \url{https://harnessracingapi.com/pricing}

Period: Every season held. Counted: One time a row, the fastest: winners only. Scratched runners: Not counted: a horse that did not start has no start. Missing odds: No odds are used, so a runner without them counts like any other. Later races: Included. date is the day it was set, so a record set after your race can be told.

Endpoint: \code{GET /v1/stats/racecourses/\{id\}/records}. Documentation: \url{https://harnessracingapi.com/documentation/stats-records}
}
