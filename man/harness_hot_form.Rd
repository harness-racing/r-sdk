\name{harness_hot_form}
\alias{harness_hot_form}
\title{The drivers, trainers or horses winning most over the last 14 days}
\description{
The drivers, trainers or horses winning most over the last 14 days.
}
\usage{
harness_hot_form(type = NULL, country = NULL, limit = NULL)
}
\arguments{
  \item{type}{\code{driver}, \code{trainer} or \code{horse}.}
  \item{country}{one or more countries by their two letters, such as \code{"SE"} or \code{c("SE", "NO")}.}
  \item{limit}{rows a page, up to 50.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Analyst plan: \url{https://harnessracingapi.com/pricing}

Period: The 14 days before the last nightly build. Counted: runs is every start in those days; names with 5 runs or more and a win are listed. Scratched runners: Not counted: a horse that did not start has no start. Missing odds: No odds are used, so a runner without them counts like any other. Later races: It is always the latest 14 days, so it says nothing of a past date.

Endpoint: \code{GET /v1/stats/hot-form}. Documentation: \url{https://harnessracingapi.com/documentation/stats-hot}
}
