\name{harness_search}
\alias{harness_search}
\title{Horses, drivers, trainers and racecourses by name}
\description{
Horses, drivers, trainers and racecourses by name.
}
\usage{
harness_search(q, type = NULL, country = NULL, limit = NULL)
}
\arguments{
  \item{q}{at least 3 letters of a name.}
  \item{type}{\code{horse}, \code{driver}, \code{trainer} or \code{racecourse}.}
  \item{country}{one or more countries by their two letters, such as \code{"SE"} or \code{c("SE", "NO")}.}
  \item{limit}{rows a page, up to 50.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Archive, Complete or Analyst plan: \url{https://harnessracingapi.com/pricing}

Endpoint: \code{GET /v1/search}. Documentation: \url{https://harnessracingapi.com/documentation/search}
}
