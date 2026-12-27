\name{harness_archive_meetings}
\alias{harness_archive_meetings}
\title{Every meeting between two days, with its number of races}
\description{
Every meeting between two days, with its number of races.
}
\usage{
harness_archive_meetings(from, to, country = NULL, racecourse = NULL, page = NULL,
  cursor = NULL, limit = NULL, max = NULL)
}
\arguments{
  \item{from}{the first day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{to}{the last day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{country}{one or more countries by their two letters, such as \code{"SE"} or \code{c("SE", "NO")}.}
  \item{racecourse}{a racecourse id, such as \code{hr_tk_rgvaf8vv}.}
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

Endpoint: \code{GET /v1/archive/meetings}. Documentation: \url{https://harnessracingapi.com/documentation/archive-meetings}
}
