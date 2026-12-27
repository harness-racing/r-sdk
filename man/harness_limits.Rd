\name{harness_limits}
\alias{harness_limits}
\title{What is left of your limits}
\description{
The limits as the last answer reported them, or \code{NULL} before the first call. It makes no call of its own.
}
\usage{
harness_limits()
}
\value{
A list: \code{limit} and \code{remaining} are calls a minute, \code{reset} is as the API sent it, and
\code{quota_remaining} is what is left of the day on a free key or the month on a paid plan. An item is \code{NULL} where the answer did not say.
}
