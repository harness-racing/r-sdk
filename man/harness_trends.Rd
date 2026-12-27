\name{harness_trends}
\alias{harness_trends}
\title{One measure year by year}
\description{
One measure year by year: the winning km time, the field size, favourites or breaks.
}
\usage{
harness_trends(measure, country = NULL, from = NULL)
}
\arguments{
  \item{measure}{\code{km_time}, \code{field_size}, \code{favourites} or \code{breaks}.}
  \item{country}{one or more countries by their two letters, such as \code{"SE"} or \code{c("SE", "NO")}.}
  \item{from}{the first year.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Analyst plan: \url{https://harnessracingapi.com/pricing}

Period: Year by year, from 2000 or the year in from. Counted: races is what that year's value rests on: timed winners, whole fields, races with 3 priced runners or more, or, for breaks, runners. Scratched runners: Not counted: a horse that did not start has no start. Missing odds: Only the favourites measure uses odds; a race with fewer than 3 priced runners is left out of it. Later races: Each year holds its own races only; this year's run to the last nightly build.

Endpoint: \code{GET /v1/stats/trends}. Documentation: \url{https://harnessracingapi.com/documentation/stats-trends}
}
