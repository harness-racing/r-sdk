the <- new.env(parent = emptyenv())
the$key <- NULL
the$limits <- NULL
the$sleep <- Sys.sleep

`%or%` <- function(a, b) if (is.null(a)) b else a

harness_key <- function(key = NULL) {
  if (!is.null(key)) the$key <- trimws(key)
  invisible(nzchar(find_key()))
}

find_key <- function() the$key %or% trimws(Sys.getenv("HARNESS_RACING_API_KEY"))

harness_limits <- function() the$limits

meta <- function(x) attr(x, "meta", exact = TRUE)

harness_get <- function(path, params = list(), max = NULL) {
  if (!is.null(max) && (!is.numeric(max) || length(max) != 1 || is.na(max) || max < 1)) {
    stop("max is a number of rows, 1 or more, or Inf for all of them.", call. = FALSE)
  }
  body <- ask(path, params)
  if (!is.null(max)) body <- further(body, path, params, max)
  shape(body$data, body$meta)
}

# Reads the pages after the first one until there are enough rows, and joins them.
further <- function(body, path, params, max) {
  place <- where_rows(body$data)
  if (is.null(place)) return(body)
  rows <- pick(body$data, place)
  while (length(rows) < max) {
    where <- following(body$meta)
    if (is.null(where)) break
    left <- params[setdiff(names(params), c("page", "cursor"))]
    page <- ask(path, c(left, where))
    new <- pick(page$data, place)
    # A cursor that never moves on must not loop for ever.
    if (!length(new) && identical(following(page$meta), where)) break
    rows <- c(rows, new)
    body$meta <- page$meta
  }
  rows <- utils::head(rows, max)
  if (nzchar(place)) body$data[[place]] <- rows else body$data <- rows
  body
}

# What asks for the next page: a cursor, or a page number on the lists that only count their pages.
following <- function(m) {
  if (is.character(m$next_cursor) && nzchar(m$next_cursor)) return(list(cursor = m$next_cursor))
  if (is.numeric(m$next_page) && !"next_cursor" %in% names(m)) return(list(page = m$next_page))
  NULL
}

# Where an answer keeps its rows: "" for a plain list, a name when they sit beside other details, or NULL.
where_rows <- function(data) {
  if (is.null(names(data))) return("")
  for (n in c("runners")) if (is.list(data[[n]]) && is.null(names(data[[n]]))) return(n)
  NULL
}

pick <- function(data, place) if (nzchar(place)) data[[place]] else data

# Rows as a data frame with what is nested laid flat, and a single record as a named list.
shape <- function(data, meta) {
  text <- jsonlite::toJSON(data, auto_unbox = TRUE, null = "null", digits = NA)
  out <- jsonlite::fromJSON(text, simplifyVector = TRUE, simplifyMatrix = FALSE, flatten = TRUE)
  if (length(data) == 0 && is.null(names(data))) out <- data.frame()
  attr(out, "meta") <- meta
  out
}

value <- function(v, name) {
  if (inherits(v, "POSIXt")) {
    if (grepl("since$", name)) return(format(v, "%Y-%m-%dT%H:%M:%SZ", tz = "UTC"))
    return(format(v, "%Y-%m-%d", tz = "UTC"))
  }
  if (inherits(v, "Date")) return(format(v, "%Y-%m-%d"))
  if (is.logical(v)) return(tolower(as.character(v)))
  if (is.numeric(v)) return(format(v, scientific = FALSE, trim = TRUE, digits = 15))
  paste(as.character(v), collapse = ",")
}

build_url <- function(path, params) {
  params <- Filter(Negate(is.null), params)
  for (name in regmatches(path, gregexpr("(?<=\\{)\\w+(?=\\})", path, perl = TRUE))[[1]]) {
    v <- params[[name]]
    if (is.null(v) || length(v) != 1 || is.na(v) || !nzchar(value(v, name))) stop(name, " is required for this call.", call. = FALSE)
    path <- sub(paste0("{", name, "}"), curl::curl_escape(value(v, name)), path, fixed = TRUE)
    params[[name]] <- NULL
  }
  if (!startsWith(path, "/")) path <- paste0("/", path)
  url <- paste0(sub("/+$", "", getOption("harness.base_url", "https://api.harnessracingapi.com")), path)
  if (!length(params)) return(url)
  pairs <- vapply(names(params), function(n) paste0(curl::curl_escape(n), "=", curl::curl_escape(value(params[[n]], n))), "")
  paste0(url, "?", paste(pairs, collapse = "&"))
}

# One answer. Waits out the minute's limit, and tries again after a server error or a lost connection.
ask <- function(path, params) {
  url <- build_url(path, params)
  key <- find_key()
  if (!nzchar(key)) {
    stop("No API key. Use harness_key(\"...\"), or set HARNESS_RACING_API_KEY in .Renviron. Get a free key at https://harnessracingapi.com/signup", call. = FALSE)
  }
  tries <- getOption("harness.max_retries", 2)
  for (attempt in 0:tries) {
    got <- fetch(url, key)
    if (!inherits(got, "condition")) return(got)
    wait <- if (attempt < tries) retry_in(got, attempt)
    if (is.null(wait)) stop(got)
    the$sleep(wait)
  }
}

# Seconds to wait before the next try, or NULL to give up. Never for a spent quota, a bad request or a missing plan.
retry_in <- function(e, attempt) {
  if (!inherits(e, c("harness_rate_limited", "harness_server_error", "harness_no_answer"))) return(NULL)
  longest <- getOption("harness.max_retry_delay", 60)
  if (!is.null(e$retry_after)) return(if (e$retry_after <= longest) e$retry_after)
  min(longest, 0.5 * 2^attempt * (1 + stats::runif(1) / 4))
}

# The body of an answer, or a condition that says what went wrong.
fetch <- function(url, key) {
  h <- curl::new_handle(
    # A redirect is never followed, so the key only ever goes to the API.
    followlocation = FALSE, timeout = getOption("harness.timeout", 30),
    useragent = paste0("harnessracing-r/", utils::packageVersion("harnessracing"), " R/", getRversion())
  )
  curl::handle_setheaders(h, `X-API-Key` = key, Accept = "application/json")
  got <- tryCatch(curl::curl_fetch_memory(url, h), error = identity)
  if (inherits(got, "error")) return(problem("no_answer", paste("The Harness Racing API could not be reached:", conditionMessage(got))))
  heads <- curl::parse_headers_list(got$headers)
  number <- function(name) if (grepl("^[0-9]+$", heads[[name]] %or% "")) as.numeric(heads[[name]])
  the$limits <- list(
    limit = number("x-ratelimit-limit"), remaining = number("x-ratelimit-remaining"),
    reset = number("x-ratelimit-reset"), quota_remaining = number("x-quota-remaining")
  )
  text <- rawToChar(got$content)
  Encoding(text) <- "UTF-8"
  body <- tryCatch(jsonlite::fromJSON(text, simplifyVector = FALSE), error = function(e) NULL)
  status <- got$status_code
  if (status >= 200 && status < 300 && is.list(body) && "data" %in% names(body)) return(body)
  error <- if (is.list(body) && is.list(body$error)) body$error else list()
  kind <- if (status < 300) "bad_answer"
    else if (status == 401) "unauthorized"
    else if (status == 403) "upgrade_required"
    else if (status %in% c(404, 410)) "not_found"
    else if (status %in% c(400, 422)) "invalid"
    else if (status == 429) (if (identical(error$code, "quota_exceeded")) "quota_exceeded" else "rate_limited")
    else if (status >= 500) "server_error" else "refused"
  problem(kind, error$message %or% paste0("The API sent an answer this client could not read (HTTP ", status, ")."),
    status = status, code = error$code %or% paste0("http_", status), docs = error$docs, plan_needed = error$plan_needed,
    error = error, retry_after = number("retry-after"))
}

problem <- function(kind, message, ...) {
  structure(class = c(paste0("harness_", kind), "harness_error", "error", "condition"), list(message = message, call = NULL, ...))
}
