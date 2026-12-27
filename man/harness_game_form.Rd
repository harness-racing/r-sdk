\name{harness_game_form}
\alias{harness_game_form}
\title{Every leg of a pool game with its runners in one call}
\description{
Every leg of a pool game with its runners in one call: each horse's form and days off, and its driver's and trainer's records.
}
\usage{
harness_game_form(id)
}
\arguments{
  \item{id}{a game id, such as \code{hr_vg_6v97ew1b}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Live, Complete or Analyst plan: \url{https://harnessracingapi.com/pricing}

Endpoint: \code{GET /v1/games/\{id\}/form}. Documentation: \url{https://harnessracingapi.com/documentation/game-form}
}
