\name{harness_games}
\alias{harness_games}
\title{Pool games such as V75, V85 and V86, past ones and those to come}
\description{
Pool games such as V75, V85 and V86, past ones and those to come: each leg's race and winning numbers. Payouts are on the Analyst plan.
}
\usage{
harness_games(date = NULL, from = NULL, to = NULL, status = NULL, type = NULL, country =
  NULL, page = NULL, cursor = NULL, limit = NULL, max = NULL)
}
\arguments{
  \item{date}{one day, as \code{YYYY-MM-DD} or a \code{Date}, or \code{today}, \code{tomorrow} or \code{yesterday}.}
  \item{from}{the first of several days, in place of \code{date}.}
  \item{to}{the last of several days.}
  \item{status}{one or more of \code{upcoming}, \code{racing}, \code{result} and \code{no_result}.}
  \item{type}{one or more game types: \code{V75}, \code{V85}, \code{V86}, \code{V64}, \code{V65}, \code{GS75}, \code{V5}, \code{V4} or \code{V3}.}
  \item{country}{one or more countries by their two letters, such as \code{"SE"} or \code{c("SE", "NO")}.}
  \item{page}{which page, from 1.}
  \item{cursor}{where a page starts, from \code{meta(x)$next_cursor}.}
  \item{limit}{rows a page, up to 50.}
  \item{max}{how many rows to read in all, asking for further pages as needed. One page when left out, and \code{Inf} for every row.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call. Where it takes a day, that is yesterday.

Endpoint: \code{GET /v1/games}. Documentation: \url{https://harnessracingapi.com/documentation/games}
}
