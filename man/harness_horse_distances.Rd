\name{harness_horse_distances}
\alias{harness_horse_distances}
\title{A horse's win rate, place rate and km time for each distance band}
\description{
A horse's win rate, place rate and km time for each distance band.
}
\usage{
harness_horse_distances(id)
}
\arguments{
  \item{id}{a horse id, such as \code{hr_hs_94ah7z3h}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Analyst plan: \url{https://harnessracingapi.com/pricing}

Period: The horse's whole career, up to the last nightly build. Counted: starts is every start held in that row, over 800 to 4,500 metres; the rates are shares of it. Scratched runners: Not counted: a horse that did not start has no start. Missing odds: No odds are used, so a runner without them counts like any other. Later races: Included. For its form before a race already run, use \code{harness_form_guide()}.

Endpoint: \code{GET /v1/stats/horses/\{id\}/distances}. Documentation: \url{https://harnessracingapi.com/documentation/stats-horse-distances}
}
