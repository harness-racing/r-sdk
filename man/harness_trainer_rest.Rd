\name{harness_trainer_rest}
\alias{harness_trainer_rest}
\title{How a trainer's horses run after a break, by the days since their last start}
\description{
How a trainer's horses run after a break, by the days since their last start.
}
\usage{
harness_trainer_rest(id, season = NULL, country = NULL)
}
\arguments{
  \item{id}{a trainer id, such as \code{hr_tr_9p8y38xe}.}
  \item{season}{a year, such as 2026.}
  \item{country}{one or more countries by their two letters, such as \code{"SE"} or \code{c("SE", "NO")}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Analyst plan: \url{https://harnessracingapi.com/pricing}

Period: Every season held, or the one asked for. Counted: starts is every start in a race with the whole field known; the days are counted from the horse's start before, whoever trained it then. Scratched runners: Not counted: a horse that did not start has no start. Missing odds: Only profit uses odds. with_odds is how many starts had a final price; the others are left out of profit, never taken as a loss. Later races: Included, up to the last nightly build.

Endpoint: \code{GET /v1/stats/trainers/\{id\}/rest}. Documentation: \url{https://harnessracingapi.com/documentation/stats-trainer-rest}
}
