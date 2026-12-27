\name{harness_racecourse}
\alias{harness_racecourse}
\title{One racecourse}
\description{
One racecourse: its lap, surface, direction and home straight where published, and how many races are held.
}
\usage{
harness_racecourse(id)
}
\arguments{
  \item{id}{a racecourse id, such as \code{hr_tk_rgvaf8vv}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call. Where it takes a day, that is yesterday.

Endpoint: \code{GET /v1/racecourses/\{id\}}. Documentation: \url{https://harnessracingapi.com/documentation/racecourse}
}
