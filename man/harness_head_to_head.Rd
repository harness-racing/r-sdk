\name{harness_head_to_head}
\alias{harness_head_to_head}
\title{Every race two horses met in, and who finished in front}
\description{
Every race two horses met in, and who finished in front.
}
\usage{
harness_head_to_head(a, b)
}
\arguments{
  \item{a}{a horse id.}
  \item{b}{the other horse's id.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Analyst plan: \url{https://harnessracingapi.com/pricing}

Period: Every race both horses ran in, the latest 500 at most. Counted: meetings is those races. A horse with a place is ahead of one without; with neither placed, neither is ahead. Scratched runners: A race that either was scratched from is not a meeting. Missing odds: No odds are used, so a runner without them counts like any other. Later races: Included. Each race has its date, so later ones can be left out.

Endpoint: \code{GET /v1/stats/head-to-head}. Documentation: \url{https://harnessracingapi.com/documentation/stats-h2h}
}
