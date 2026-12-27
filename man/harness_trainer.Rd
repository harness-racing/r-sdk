\name{harness_trainer}
\alias{harness_trainer}
\title{A trainer's profile and record}
\description{
A trainer's profile and record.
}
\usage{
harness_trainer(id)
}
\arguments{
  \item{id}{a trainer id, such as \code{hr_tr_9p8y38xe}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Archive, Complete or Analyst plan: \url{https://harnessracingapi.com/pricing}

Endpoint: \code{GET /v1/trainers/\{id\}}. Documentation: \url{https://harnessracingapi.com/documentation/trainer}
}
