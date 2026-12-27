\name{harness_key}
\alias{harness_key}
\title{Give your key for this session}
\description{
Used by every call until R is closed. Without it the key is read from \code{HARNESS_RACING_API_KEY}, which can be kept in your
\code{.Renviron} file. Get a free key at \url{https://harnessracingapi.com/signup}
}
\usage{
harness_key(key = NULL)
}
\arguments{
  \item{key}{your key. Left out, nothing changes.}
}
\value{
\code{TRUE} when there is a key to use, invisibly. The key itself is never shown.
}
