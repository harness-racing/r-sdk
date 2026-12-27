\name{harness_trainer_starts}
\alias{harness_trainer_starts}
\title{Every runner a trainer sent out between two days, newest first}
\description{
Every runner a trainer sent out between two days, newest first.
}
\usage{
harness_trainer_starts(id, from, to, page = NULL, cursor = NULL, limit = NULL, max =
  NULL)
}
\arguments{
  \item{id}{a trainer id, such as \code{hr_tr_9p8y38xe}.}
  \item{from}{the first day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{to}{the last day, as \code{YYYY-MM-DD} or a \code{Date}.}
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

Endpoint: \code{GET /v1/trainers/\{id\}/starts}. Documentation: \url{https://harnessracingapi.com/documentation/trainer-starts}
}
