\name{harness_pairs}
\alias{harness_pairs}
\title{How a driver does for a trainer, or the best pairs in a country}
\description{
How a driver does for a trainer, or the best pairs in a country.
}
\usage{
harness_pairs(driver = NULL, trainer = NULL, country = NULL, limit = NULL)
}
\arguments{
  \item{driver}{a driver id.}
  \item{trainer}{a trainer id.}
  \item{country}{one or more countries by their two letters, such as \code{"SE"} or \code{c("SE", "NO")}.}
  \item{limit}{rows a page, up to 50.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Analyst plan: \url{https://harnessracingapi.com/pricing}

Period: Every season held. Counted: runners is every start held in a finished race. Older races of which only the winner is held are in it too, which lifts a win rate. Without a driver or a trainer named, only pairs with 30 runners or more are listed. Scratched runners: Not counted: a horse that did not start has no start. Missing odds: No odds are used, so a runner without them counts like any other. Later races: Included, up to the last nightly build.

Endpoint: \code{GET /v1/stats/pairs}. Documentation: \url{https://harnessracingapi.com/documentation/stats-pairs}
}
