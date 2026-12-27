\name{harness_day}
\alias{harness_day}
\title{Every meeting of a day with its full card}
\description{
Every meeting of a day with its full card. Each runner comes with its form line and the days since its last start, so one call does the work of many.
}
\usage{
harness_day(date = NULL, country = NULL, racecourse = NULL, page = NULL, cursor = NULL,
  limit = NULL, max = NULL)
}
\arguments{
  \item{date}{a day, as \code{YYYY-MM-DD} or a \code{Date}, or \code{today} (when left out), \code{yesterday} or \code{tomorrow}.}
  \item{country}{one or more countries by their two letters, such as \code{"SE"} or \code{c("SE", "NO")}.}
  \item{racecourse}{a racecourse id, such as \code{hr_tk_rgvaf8vv}.}
  \item{page}{which page, from 1.}
  \item{cursor}{where a page starts, from \code{meta(x)$next_cursor}.}
  \item{limit}{meetings a page, up to 10.}
  \item{max}{how many rows to read in all, asking for further pages as needed. One page when left out, and \code{Inf} for every row.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Live, Complete or Analyst plan: \url{https://harnessracingapi.com/pricing}

Endpoint: \code{GET /v1/days}. Documentation: \url{https://harnessracingapi.com/documentation/day}
}
