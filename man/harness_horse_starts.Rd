\name{harness_horse_starts}
\alias{harness_horse_starts}
\title{Every start of a horse's career, newest first, with its place, driver and km time}
\description{
Every start of a horse's career, newest first, with its place, driver and km time.
}
\usage{
harness_horse_starts(id, from = NULL, to = NULL, racecourse = NULL, country = NULL,
  distance_min = NULL, distance_max = NULL, start = NULL, gait = NULL, going = NULL,
  page = NULL, cursor = NULL, limit = NULL, max = NULL)
}
\arguments{
  \item{id}{a horse id, such as \code{hr_hs_94ah7z3h}.}
  \item{from}{the first day. The whole career when left out.}
  \item{to}{the last day. Up to now when left out.}
  \item{racecourse}{a racecourse id, such as \code{hr_tk_rgvaf8vv}.}
  \item{country}{one or more countries by their two letters, such as \code{"SE"} or \code{c("SE", "NO")}.}
  \item{distance_min}{only races of at least this distance, in metres.}
  \item{distance_max}{only races of at most this distance, in metres.}
  \item{start}{only races from an autostart (behind the gate) or a standing start.}
  \item{gait}{only trot, pace or monte (ridden trot) races.}
  \item{going}{only races run on this going, one or more words, such as \code{fast}, \code{good}, \code{heavy} or \code{winter}.}
  \item{page}{which page, from 1.}
  \item{cursor}{where a page starts, from \code{meta(x)$next_cursor}.}
  \item{limit}{rows a page, up to 50.}
  \item{max}{how many rows to read in all, asking for further pages as needed. One page when left out, and \code{Inf} for every row.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Archive, Complete or Analyst plan: \url{https://harnessracingapi.com/pricing}

Endpoint: \code{GET /v1/horses/\{id\}/starts}. Documentation: \url{https://harnessracingapi.com/documentation/horse-starts}
}
