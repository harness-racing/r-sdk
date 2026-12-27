\name{harness_breaks}
\alias{harness_breaks}
\title{How often runners break into a gallop or are disqualified, by horse, driver or racecourse}
\description{
How often runners break into a gallop or are disqualified, by horse, driver or racecourse.
}
\usage{
harness_breaks(by, id = NULL, country = NULL, limit = NULL)
}
\arguments{
  \item{by}{\code{horse}, \code{driver} or \code{racecourse}.}
  \item{id}{one id, or left out for a table.}
  \item{country}{one or more countries by their two letters, such as \code{"SE"} or \code{c("SE", "NO")}.}
  \item{limit}{rows a page, up to 50.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Analyst plan: \url{https://harnessracingapi.com/pricing}

Period: Every season held. Counted: runners is those in races whose places cover every finisher, and break_rate a share of them. Without an id, only names with 200 runners or more are listed, 20 for a horse. Scratched runners: Not counted: a horse that did not start has no start. Missing odds: No odds are used, so a runner without them counts like any other. Later races: Included, up to the last nightly build.

Endpoint: \code{GET /v1/stats/breaks}. Documentation: \url{https://harnessracingapi.com/documentation/stats-breaks}
}
