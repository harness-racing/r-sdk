\name{harness_draw_bias}
\alias{harness_draw_bias}
\title{The share of wins from each starting position at a racecourse}
\description{
The share of wins from each starting position at a racecourse, for a distance and a start method.
}
\usage{
harness_draw_bias(racecourse, distance = NULL, start = NULL, years = NULL)
}
\arguments{
  \item{racecourse}{a racecourse id, such as \code{hr_tk_rgvaf8vv}.}
  \item{distance}{the distance in metres, within 50 m.}
  \item{start}{autostart or standing.}
  \item{years}{how many seasons back, at most 10. 5 when left out.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Analyst plan: \url{https://harnessracingapi.com/pricing}

Period: The last 5 seasons, this one included, or as many as years says, 1 to 10. Counted: starts is every start from that post in a race with the whole field known; the shares are shares of it. Scratched runners: Not counted: a horse that did not start has no start. Missing odds: No odds are used, so a runner without them counts like any other. Later races: Included, up to the last nightly build. For a race already run, \code{harness_form_guide()} gives the share for each runner's post before it.

Endpoint: \code{GET /v1/stats/draw-bias}. Documentation: \url{https://harnessracingapi.com/documentation/stats-draw}
}
