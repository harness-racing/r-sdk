\name{harness_horse_form}
\alias{harness_horse_form}
\title{A horse's form line, rolling km time and consistency over its last starts}
\description{
A horse's form line, rolling km time and consistency over its last starts.
}
\usage{
harness_horse_form(id, starts = NULL)
}
\arguments{
  \item{id}{a horse id, such as \code{hr_hs_94ah7z3h}.}
  \item{starts}{how many recent starts, up to 20. 10 when left out.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Analyst plan: \url{https://harnessracingapi.com/pricing}

Period: The horse's latest starts up to now: 10, or as many as starts says. Counted: sample is the starts it rests on and timed those with a km time; consistency is the share of sample in the first three. Scratched runners: Not counted: a horse that did not start has no start. Missing odds: No odds are used, so a runner without them counts like any other. Later races: Included: it is the form as it stands today. For a race already run, \code{harness_form_guide()} gives the form as it stood.

Endpoint: \code{GET /v1/stats/horses/\{id\}/form}. Documentation: \url{https://harnessracingapi.com/documentation/stats-horse-form}
}
