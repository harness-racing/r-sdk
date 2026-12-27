\name{harness_age_sex}
\alias{harness_age_sex}
\title{Win rates and km times by age and sex}
\description{
Win rates and km times by age and sex.
}
\usage{
harness_age_sex(country = NULL, season = NULL)
}
\arguments{
  \item{country}{one or more countries by their two letters, such as \code{"SE"} or \code{c("SE", "NO")}.}
  \item{season}{a year, such as 2026.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Analyst plan: \url{https://harnessracingapi.com/pricing}

Period: Every season held, or the one asked for. Counted: runners is every start by a horse aged 2 to 15 whose year of birth and sex are held. Scratched runners: Not counted: a horse that did not start has no start. Missing odds: No odds are used, so a runner without them counts like any other. Later races: Included, up to the last nightly build.

Endpoint: \code{GET /v1/stats/age-sex}. Documentation: \url{https://harnessracingapi.com/documentation/stats-age-sex}
}
