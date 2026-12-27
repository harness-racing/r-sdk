\name{harness_game}
\alias{harness_game}
\title{One pool game with its legs and winning numbers}
\description{
One pool game with its legs and winning numbers.
}
\usage{
harness_game(id)
}
\arguments{
  \item{id}{a game id, such as \code{hr_vg_6v97ew1b}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call. Where it takes a day, that is yesterday.

Endpoint: \code{GET /v1/games/\{id\}}. Documentation: \url{https://harnessracingapi.com/documentation/game}
}
