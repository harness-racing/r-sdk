\name{harness_leaders}
\alias{harness_leaders}
\title{The season's leaders by wins or prize money}
\description{
The season's leaders by wins or prize money.
}
\usage{
harness_leaders(type, by = NULL, country = NULL, season = NULL, limit = NULL)
}
\arguments{
  \item{type}{\code{driver}, \code{trainer} or \code{horse}.}
  \item{by}{\code{wins} or \code{prize}.}
  \item{country}{one or more countries by their two letters, such as \code{"SE"} or \code{c("SE", "NO")}.}
  \item{season}{a year, such as 2026.}
  \item{limit}{rows a page, up to 50.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Analyst plan: \url{https://harnessracingapi.com/pricing}

Period: The season asked for, this one by default. Counted: runs is every start held in a finished race. Older races of which only the winner is held are in it too, which lifts a win rate. Scratched runners: Not counted: a horse that did not start has no start. Missing odds: No odds are used, so a runner without them counts like any other. Later races: Included: the season runs to its end or to the last nightly build.

Endpoint: \code{GET /v1/stats/leaders}. Documentation: \url{https://harnessracingapi.com/documentation/stats-leaders}
}
