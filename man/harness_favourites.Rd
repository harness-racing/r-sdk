\name{harness_favourites}
\alias{harness_favourites}
\title{How often the favourite wins, by country, racecourse or season}
\description{
How often the favourite wins, by country, racecourse or season.
}
\usage{
harness_favourites(country = NULL, racecourse = NULL, season = NULL)
}
\arguments{
  \item{country}{one or more countries by their two letters, such as \code{"SE"} or \code{c("SE", "NO")}.}
  \item{racecourse}{a racecourse id, such as \code{hr_tk_rgvaf8vv}.}
  \item{season}{a year, such as 2026.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Analyst plan: \url{https://harnessracingapi.com/pricing}

Period: Every season held, or the one asked for. Counted: races is every race where 3 runners or more have a final price; fav_win_rate is a share of them. Scratched runners: Not counted: a horse that did not start has no start. Missing odds: A race with fewer than 3 priced runners is left out, and a runner without a price cannot be the favourite. Later races: Included, up to the last nightly build.

Endpoint: \code{GET /v1/stats/favourites}. Documentation: \url{https://harnessracingapi.com/documentation/stats-favourites}
}
