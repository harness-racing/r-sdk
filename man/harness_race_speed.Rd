\name{harness_race_speed}
\alias{harness_race_speed}
\title{A speed figure for every runner of a race}
\description{
A speed figure for every runner of a race, beside its best and latest figure before that day.
}
\usage{
harness_race_speed(id)
}
\arguments{
  \item{id}{a race id, such as \code{hr_rc_3v98srd8}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Analyst plan: \url{https://harnessracingapi.com/pricing}

Period: One race, and for best_before and last_figure every figure each horse had before that day. Counted: figure compares one km time with the winners at that racecourse, distance and start, 10 or more. figures_before is how many earlier figures best_before and last_figure come from. Scratched runners: Not counted: a horse that did not start has no start. Missing odds: No odds are used, so a runner without them counts like any other. Later races: Not in best_before or last_figure: each rests on the winners held before the day it was run. figure is the race's own result, on a scale set by every season. Where cold-blooded and warm-blooded trotters race at one racecourse the two are scored apart, a split drawn from every season.

Endpoint: \code{GET /v1/stats/races/\{id\}/speed}. Documentation: \url{https://harnessracingapi.com/documentation/stats-speed}
}
