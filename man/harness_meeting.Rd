\name{harness_meeting}
\alias{harness_meeting}
\title{One meeting with every race on its card}
\description{
One meeting with every race on its card.
}
\usage{
harness_meeting(id)
}
\arguments{
  \item{id}{a meeting id.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Live, Complete or Analyst plan: \url{https://harnessracingapi.com/pricing}

Endpoint: \code{GET /v1/meetings/\{id\}}. Documentation: \url{https://harnessracingapi.com/documentation/meeting}
}
