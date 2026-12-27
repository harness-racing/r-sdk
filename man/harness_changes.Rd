\name{harness_changes}
\alias{harness_changes}
\title{Races that changed since a time}
\description{
Races that changed since a time: new cards, scratchings, driver changes, start times and results. With one race id, its card as it stood before the start, with every change to it.
}
\usage{
harness_changes(since = NULL, race = NULL, country = NULL, racecourse = NULL, kind =
  NULL, page = NULL, cursor = NULL, limit = NULL, max = NULL)
}
\arguments{
  \item{since}{a time in UTC, as \code{YYYY-MM-DDTHH:MM:SSZ} or a \code{POSIXct}, at most 24 hours back. 15 minutes ago when left out.}
  \item{race}{one race id, for every change to it, however long ago.}
  \item{country}{one or more countries by their two letters, such as \code{"SE"} or \code{c("SE", "NO")}.}
  \item{racecourse}{a racecourse id, such as \code{hr_tk_rgvaf8vv}.}
  \item{kind}{one kind of change: \code{card}, \code{result}, \code{scratching}, \code{driver_change}, \code{off_time}, \code{result_amended} or \code{runners}.}
  \item{page}{which page, from 1.}
  \item{cursor}{where a page starts, from \code{meta(x)$next_cursor}.}
  \item{limit}{rows a page, up to 50.}
  \item{max}{how many rows to read in all, asking for further pages as needed. One page when left out, and \code{Inf} for every row.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Live, Complete or Analyst plan: \url{https://harnessracingapi.com/pricing}

Endpoint: \code{GET /v1/changes}. Documentation: \url{https://harnessracingapi.com/documentation/changes}
}
