\name{harness_speed_figures}
\alias{harness_speed_figures}
\title{Speed figures of every runner between two days}
\description{
Speed figures of every runner between two days, at most 31, each beside the horse's best and latest figure before that race.
}
\usage{
harness_speed_figures(from, to, country = NULL, racecourse = NULL, page = NULL, cursor =
  NULL, limit = NULL, max = NULL)
}
\arguments{
  \item{from}{the first day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{to}{the last day, at most 31 days in all.}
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
This call needs the Analyst plan: \url{https://harnessracingapi.com/pricing}

Period: The days between from and to, 31 at most, and for best_before and last_figure every figure each horse had before its race's day. Counted: Every runner of every finished race, with or without a time. figures_before is how many earlier figures best_before and last_figure come from. Scratched runners: Not counted: a horse that did not start has no start. Missing odds: No odds are used, so a runner without them counts like any other. Later races: Not in best_before or last_figure: each rests on the winners held before the day it was run. figure is the race's own result, on a scale set by every season. Where cold-blooded and warm-blooded trotters race at one racecourse the two are scored apart, a split drawn from every season.

Endpoint: \code{GET /v1/stats/speed}. Documentation: \url{https://harnessracingapi.com/documentation/stats-speed-days}
}
