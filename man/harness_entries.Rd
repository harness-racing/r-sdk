\name{harness_entries}
\alias{harness_entries}
\title{When the horses, drivers or trainers you follow run next, soonest first}
\description{
When the horses, drivers or trainers you follow run next, soonest first. Name at least one of them. \code{meta(x)$no_entry} lists those on no card yet.
}
\usage{
harness_entries(horse = NULL, driver = NULL, trainer = NULL, from = NULL, to = NULL,
  country = NULL, page = NULL, cursor = NULL, limit = NULL, max = NULL)
}
\arguments{
  \item{horse}{one or more horse ids, up to 50.}
  \item{driver}{one or more driver ids, up to 50.}
  \item{trainer}{one or more trainer ids, up to 50.}
  \item{from}{the first day. From now on when left out.}
  \item{to}{the last day. Every card held when left out.}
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
This call needs the Live, Complete or Analyst plan: \url{https://harnessracingapi.com/pricing}

Endpoint: \code{GET /v1/entries}. Documentation: \url{https://harnessracingapi.com/documentation/entries}
}
