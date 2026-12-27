\name{harness_form_guide}
\alias{harness_form_guide}
\title{Every declared runner's form line}
\description{
Every declared runner's form line, last figure, driver's strike rate and draw share, as they stood before the race. Only earlier results count.
}
\usage{
harness_form_guide(id, as_of = NULL)
}
\arguments{
  \item{id}{a race id, such as \code{hr_rc_3v98srd8}.}
  \item{as_of}{count only results from before this day, as \code{YYYY-MM-DD}. The race's own day when left out.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Analyst plan: \url{https://harnessracingapi.com/pricing}

Period: For form, the horse's last 6 starts; for driver_win_rate, 30 days; for post_win_share, the season of as_of and the four before it. All end the day before as_of. Counted: form_starts, figures_before, driver_drives and post_starts say what each one rests on. Under 10 drives or 30 starts the rate is null and the count still shown. post_starts counts whole fields; driver_drives every drive held. Scratched runners: Not counted: a horse that did not start has no start. Missing odds: No odds are used, so a runner without them counts like any other. Later races: Not included. Only results from before as_of count, which is the race's own day unless you name an earlier one. Races earlier on the same day are left out too.

Endpoint: \code{GET /v1/stats/races/\{id\}/form-guide}. Documentation: \url{https://harnessracingapi.com/documentation/stats-form-guide}
}
