\name{harness_game_shares}
\alias{harness_game_shares}
\title{Every runner's share of a pool game at up to nine set times before the first leg}
\description{
Every runner's share of a pool game at up to nine set times before the first leg, and at the end.
}
\usage{
harness_game_shares(id, before = NULL)
}
\arguments{
  \item{id}{a game id, such as \code{hr_vg_6v97ew1b}.}
  \item{before}{one reading only: 240, 120, 60, 40, 30, 20, 10, 5 or 1 minutes before the first leg.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Analyst plan: \url{https://harnessracingapi.com/pricing}

Endpoint: \code{GET /v1/games/\{id\}/shares}. Documentation: \url{https://harnessracingapi.com/documentation/game-shares}
}
