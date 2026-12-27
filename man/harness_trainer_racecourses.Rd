\name{harness_trainer_racecourses}
\alias{harness_trainer_racecourses}
\title{How a trainer's runners do at each racecourse}
\description{
How a trainer's runners do at each racecourse.
}
\usage{
harness_trainer_racecourses(id, season = NULL, country = NULL, page = NULL, limit =
  NULL, max = NULL)
}
\arguments{
  \item{id}{a trainer id, such as \code{hr_tr_9p8y38xe}.}
  \item{season}{a year, such as 2026.}
  \item{country}{one or more countries by their two letters, such as \code{"SE"} or \code{c("SE", "NO")}.}
  \item{page}{which page, from 1.}
  \item{limit}{rows a page, up to 50.}
  \item{max}{how many rows to read in all, asking for further pages as needed. One page when left out, and \code{Inf} for every row.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Analyst plan: \url{https://harnessracingapi.com/pricing}

Period: Every season held, or the one asked for. Counted: starts is every start in a race with the whole field known; the rates are shares of it. Scratched runners: Not counted: a horse that did not start has no start. Missing odds: Only profit uses odds. with_odds is how many starts had a final price; the others are left out of profit, never taken as a loss. Later races: Included, up to the last nightly build.

Endpoint: \code{GET /v1/stats/trainers/\{id\}/racecourses}. Documentation: \url{https://harnessracingapi.com/documentation/stats-trainer-courses}
}
