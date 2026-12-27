\name{harness_archive_results}
\alias{harness_archive_results}
\title{Every result between two days, by country, racecourse, gait, distance, start or going}
\description{
Every result between two days, by country, racecourse, gait, distance, start or going.
}
\usage{
harness_archive_results(from, to, country = NULL, racecourse = NULL, gait = NULL,
  distance_min = NULL, distance_max = NULL, start = NULL, going = NULL, page = NULL,
  cursor = NULL, limit = NULL, max = NULL)
}
\arguments{
  \item{from}{the first day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{to}{the last day. At most 31 days from the first, or any number of years with \code{gait}, \code{distance_min}, \code{distance_max}, \code{start} or \code{going}.}
  \item{country}{one or more countries by their two letters, such as \code{"SE"} or \code{c("SE", "NO")}.}
  \item{racecourse}{a racecourse id, such as \code{hr_tk_rgvaf8vv}.}
  \item{gait}{only trot, pace or monte (ridden trot) races.}
  \item{distance_min}{only races of at least this distance, in metres. A mile is 1609.}
  \item{distance_max}{only races of at most this distance, in metres.}
  \item{start}{only races from an autostart (behind the gate) or a standing start.}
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

Endpoint: \code{GET /v1/archive/results}. Documentation: \url{https://harnessracingapi.com/documentation/archive-results}
}
