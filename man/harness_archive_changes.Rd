\name{harness_archive_changes}
\alias{harness_archive_changes}
\title{Races of any year that were added}
\description{
Races of any year that were added, filled in, corrected or removed since a time, oldest first. For keeping a copy of your own up to date.
}
\usage{
harness_archive_changes(updated_since = NULL, country = NULL, racecourse = NULL, kind =
  NULL, cursor = NULL, limit = NULL, max = NULL)
}
\arguments{
  \item{updated_since}{a time in UTC, as \code{YYYY-MM-DDTHH:MM:SSZ} or a \code{POSIXct}. The last 7 days when left out.}
  \item{country}{one or more countries by their two letters, such as \code{"SE"} or \code{c("SE", "NO")}.}
  \item{racecourse}{a racecourse id, such as \code{hr_tk_rgvaf8vv}.}
  \item{kind}{one kind of change: \code{added}, \code{result}, \code{runners}, \code{corrected}, \code{filled} or \code{removed}.}
  \item{cursor}{where a page starts, from \code{meta(x)$next_cursor}.}
  \item{limit}{rows a page, up to 50.}
  \item{max}{how many rows to read in all, asking for further pages as needed. One page when left out, and \code{Inf} for every row.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Archive, Complete or Analyst plan: \url{https://harnessracingapi.com/pricing}

Endpoint: \code{GET /v1/archive/changes}. Documentation: \url{https://harnessracingapi.com/documentation/archive-changes}
}
