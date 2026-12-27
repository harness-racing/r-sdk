\name{harness_ratings}
\alias{harness_ratings}
\title{One comparable rating for every horse still racing, highest first}
\description{
One comparable rating for every horse still racing, highest first. It is the average of the best 3 of its last 6 speed figures in a year.
}
\usage{
harness_ratings(country = NULL, horse = NULL, active = NULL, min_figures = NULL, page =
  NULL, cursor = NULL, limit = NULL, max = NULL)
}
\arguments{
  \item{country}{one or more countries by their two letters, such as \code{"SE"} or \code{c("SE", "NO")}.}
  \item{horse}{one horse id, for its rating alone.}
  \item{active}{only horses that ran in this many days, 7 to 730. 180 when left out.}
  \item{min_figures}{how many of its last 6 figures the horse must have, 2 to 6. 2 when left out.}
  \item{page}{which page, from 1.}
  \item{cursor}{where a page starts, from \code{meta(x)$next_cursor}.}
  \item{limit}{rows a page, up to 50.}
  \item{max}{how many rows to read in all, asking for further pages as needed. One page when left out, and \code{Inf} for every row.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Analyst plan: \url{https://harnessracingapi.com/pricing}

Period: The 365 days before the last nightly build. Counted: figures is how many of the horse's last 6 speed figures it has, 2 or more; rating is the average of the best 3 of them. Scratched runners: Not counted: a horse that did not start has no start. Missing odds: No odds are used, so a runner without them counts like any other. Later races: Included: it is the rating as it stands today, with no past one kept. For what was known before a race already run, use \code{best_before} and \code{last_figure} from \code{harness_speed_figures()}.

Endpoint: \code{GET /v1/ratings/horses}. Documentation: \url{https://harnessracingapi.com/documentation/ratings-horses}
}
