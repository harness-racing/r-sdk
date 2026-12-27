\name{harnessracing-package}
\alias{harnessracing-package}
\alias{harnessracing}
\docType{package}
\title{The Harness Racing API from R}
\description{
One function for each call of the Harness Racing API. Lists come back as data frames, ready to study.
}
\details{
Get a free key at \url{https://harnessracingapi.com/signup}, then use \code{\link{harness_key}} or set \code{HARNESS_RACING_API_KEY} in your \code{.Renviron} file.
The documentation shows the fields of each answer: \url{https://harnessracingapi.com/documentation}
}
\examples{
\dontrun{
harness_key("your key")
harness_results_yesterday(country = "SE")
}
}
\keyword{package}
