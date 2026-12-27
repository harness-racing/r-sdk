# Harness Racing API: R client

The official R client for the [Harness Racing API](https://harnessracingapi.com): trotting and pacing results, racecards, horses, drivers and trainers, speed figures, ratings and racecourse statistics from more than 20 countries, as data frames.

[Website](https://harnessracingapi.com) · [Documentation](https://harnessracingapi.com/documentation) · [Get a free key](https://harnessracingapi.com/signup) · [Plans](https://harnessracingapi.com/pricing) · [Support](https://harnessracingapi.com/support)

```r
library(harnessracing)

harness_key("your key")
races <- harness_results_yesterday(country = c("SE", "FR"), max = Inf)
races[, c("racecourse.name", "number", "distance_m", "start")]
```

That runs on the free key.

## Contents

- [What the data covers](#what-the-data-covers)
- [Install](#install)
- [Quick start](#quick-start)
- [What the free key opens](#what-the-free-key-opens)
- [Recipes](#recipes): [every runner in one table](#every-runner-in-one-table) · [a horse's career](#a-horses-career) · [draw bias](#draw-bias) · [ratings and speed figures](#ratings-and-speed-figures) · [km times over the years](#km-times-over-the-years) · [today's racecards](#todays-racecards) · [drivers and trainers](#drivers-and-trainers) · [a longer period](#a-longer-period)
- [Every endpoint](#every-endpoint)
- [Paging](#paging)
- [Errors](#errors)
- [Limits and retries](#limits-and-retries)
- [Settings](#settings)
- [Questions](#questions)

## What the data covers

| | |
|---|---|
| **Results** | More than a million races since 2015, and older ones back to the 1980s in some countries. Each runner has its place, and mostly its km time |
| **Racecards** | Declared runners, drivers, trainers and starting positions, with scratchings and driver changes as they come in |
| **Horses, drivers, trainers** | One id each in every country they race in, with their record and every start |
| **Speed and form** | Speed figures against the usual winning time, ratings built each night, form guides as they stood before the race |
| **Racecourses** | Draw bias, start method, par times, track records and how often horses break |
| **Conditions** | The going, and the weather at the start, where they are held |
| **Pool games and prices** | V75, V85, V86 and the other Swedish pool games, and win prices |

France, Sweden, Norway, Finland, Italy, the United States, Canada, Australia and New Zealand are among the countries. How far back each one goes, and what its results carry, differs. `harness_countries()` and `harness_coverage()` list it, both on the free key.

## Install

```r
install.packages("remotes")
remotes::install_github("harness-racing/r-sdk")
```

R 4.0 or newer. It uses [curl](https://cran.r-project.org/package=curl) and [jsonlite](https://cran.r-project.org/package=jsonlite), and nothing else.

## Quick start

1. Get a [free key](https://harnessracingapi.com/signup).
2. Give it once in each session with `harness_key("your key")`, or keep it as `HARNESS_RACING_API_KEY` in your `.Renviron` file.
3. Ask for something:

```r
library(harnessracing)

races <- harness_results_yesterday(max = Inf)
table(races$country, races$gait)
```

Lists come back as data frames. What the API nests is laid flat, so the racecourse's name is the column `racecourse.name`. The runners of a race are a data frame of their own, in the column `runners`:

```r
races <- harness_results_yesterday()
runners <- races$runners[[1]]        # the first race
runners[, c("place", "horse.name", "driver.name", "km_time")]
```

A single record comes back as a named list:

```r
course <- harness_racecourse("hr_tk_rgvaf8vv")
course$name                          # "Vincennes"
course$races                         # races held there
harness_usage()$calls_today
```

Every function has its own help page, such as `?harness_draw_bias`, which also says what a figure counts and what it leaves out. What a call must have goes first, and everything else is an argument with the API's own name. Dates can be text or a `Date`.

There are more ready-to-run scripts in [`examples/`](examples).

## What the free key opens

10 of the 68 endpoints here, marked **Free** in [the table below](#every-endpoint), at 10 calls a minute and 100 a day. It reads yesterday: every race in every country, with every runner.

A call your plan does not reach is an error of the class `harness_upgrade_required`, and says which plan opens it.

## Recipes

### Every runner in one table

```r
races <- harness_results_yesterday(country = "SE", max = Inf)
if (nrow(races)) {
  runners <- do.call(rbind, Map(function(race, r) {
    cbind(race = race, r[, c("place", "number", "horse.name", "km_time", "status")])
  }, races$id, races$runners))
  rownames(runners) <- NULL
  head(runners)
}
```

### A horse's career

```r
found <- harness_search("so mystifying", type = "horse")
found[, c("id", "name", "country")]

starts <- harness_horse_starts("hr_hs_94ah7z3h", max = Inf)
starts[, c("race.date", "race.racecourse.name", "race.distance_m", "place", "km_time")]

harness_horse_distances("hr_hs_94ah7z3h")          # how it does over each distance
```

### Draw bias

```r
# Vincennes, over 2,100 metres from an autostart
draw <- harness_draw_bias("hr_tk_rgvaf8vv", distance = 2100, start = "autostart")
draw[, c("post", "starts", "wins", "win_share")]
barplot(draw$win_share, names.arg = draw$post, xlab = "Starting position", ylab = "Won, %")
```

`win_share` is the percentage of starts from that position that won.

### Ratings and speed figures

```r
best <- harness_ratings("SE", limit = 10)
best[, c("rank", "horse.name", "rating", "last_run")]

# Every runner of one race, beside what was known of it before
speed <- harness_race_speed("hr_rc_3v98srd8")
speed[, c("place", "horse.name", "figure", "best_before")]

form <- harness_form_guide("hr_rc_3v98srd8")
form[, c("horse.name", "form", "last_figure", "driver_win_rate")]
```

### Km times over the years

```r
years <- harness_trends("km_time", country = "SE", from = 2005)
plot(years$year, years$value, type = "b", xlab = "", ylab = "Average winning km time, seconds")
```

### Today's racecards

```r
cards <- harness_racecards("today", country = "FR", max = Inf)
if (nrow(cards)) cards[, c("off_local", "racecourse.name", "number", "name", "distance_m")]

# When do these horses run next?
harness_entries(horse = c("hr_hs_94ah7z3h", "hr_hs_grcaqtgg"))
```

When nothing matches, you get an empty data frame. Check `nrow()` before you pick columns.

### Drivers and trainers

```r
top <- harness_leaders("driver", by = "wins", country = "FR", season = 2026, limit = 10)
top[, c("rank", "name.name", "runs", "wins")]

# One driver by distance, and one trainer by days of rest
harness_driver_distances("hr_dr_edf8pqmw")[, c("band", "starts", "win_rate", "avg_km")]
harness_trainer_rest("hr_tr_9p8y38xe")[, c("band", "starts", "win_rate")]
```

In the statistics `win_rate` is a percentage. In a driver's or trainer's profile it is a share, so 0.155 there is 15.5%.

### A longer period

```r
# At most 31 days a call, so a longer one goes month by month
months <- seq(as.Date("2026-09-01"), as.Date("2026-11-01"), by = "month")
autumn <- lapply(months, function(first) {
  last <- seq(first, by = "month", length.out = 2)[2] - 1
  harness_archive_meetings(first, last, country = "NO", max = Inf)
})
sapply(autumn, nrow)
```

## Every endpoint

Each endpoint links to its own page in the documentation, with every parameter. The Complete plan opens everything marked **Live** or **Archive**, and the Analyst plan opens everything.

### Results

| Function | Endpoint | What it gives | Plan |
|---|---|---|---|
| `harness_results_yesterday()` | [`GET /v1/results/yesterday`](https://harnessracingapi.com/documentation/results-yesterday) | Every race from yesterday, at each racecourse's own day, with every runner | Free |
| `harness_results()` | [`GET /v1/results`](https://harnessracingapi.com/documentation/results) | Every finished race of a day, with every runner's place, km time and prize money | Live |
| `harness_results_latest()` | [`GET /v1/results/latest`](https://harnessracingapi.com/documentation/results-latest) | Results that came in since a time you give, newest first | Live |
| `harness_result()` | [`GET /v1/results/{race}`](https://harnessracingapi.com/documentation/result) | One finished race with every runner, its times and prize money | Live |

### Racecards and meetings

| Function | Endpoint | What it gives | Plan |
|---|---|---|---|
| `harness_meetings()` | [`GET /v1/meetings`](https://harnessracingapi.com/documentation/meetings) | Race meetings by day and country, with their number of races and first start | Live |
| `harness_meeting()` | [`GET /v1/meetings/{id}`](https://harnessracingapi.com/documentation/meeting) | One meeting with every race on its card | Live |
| `harness_racecards()` | [`GET /v1/racecards`](https://harnessracingapi.com/documentation/racecards) | Races to come, with every declared runner, driver, trainer and starting position | Live |
| `harness_day()` | [`GET /v1/days`](https://harnessracingapi.com/documentation/day) | Every meeting of a day with its full card | Live |
| `harness_race()` | [`GET /v1/races/{id}`](https://harnessracingapi.com/documentation/race) | One race before or after the start, with every runner, the going and the weather | Live |
| `harness_race_runners()` | [`GET /v1/races/{id}/runners`](https://harnessracingapi.com/documentation/race-runners) | Only the runners of one race | Live |
| `harness_entries()` | [`GET /v1/entries`](https://harnessracingapi.com/documentation/entries) | When the horses, drivers or trainers you follow run next, soonest first | Live |
| `harness_changes()` | [`GET /v1/changes`](https://harnessracingapi.com/documentation/changes) | Races that changed since a time: new cards, scratchings, driver changes, start times and results | Live |

### Archive

| Function | Endpoint | What it gives | Plan |
|---|---|---|---|
| `harness_archive_results()` | [`GET /v1/archive/results`](https://harnessracingapi.com/documentation/archive-results) | Every result between two days, by country, racecourse, gait, distance, start or going | Archive |
| `harness_archive_meetings()` | [`GET /v1/archive/meetings`](https://harnessracingapi.com/documentation/archive-meetings) | Every meeting between two days, with its number of races | Archive |
| `harness_archive_changes()` | [`GET /v1/archive/changes`](https://harnessracingapi.com/documentation/archive-changes) | Races of any year that were added, filled in, corrected or removed since a time, oldest first | Archive |
| `harness_search()` | [`GET /v1/search`](https://harnessracingapi.com/documentation/search) | Horses, drivers, trainers and racecourses by name | Archive |

### Horses, drivers and trainers

| Function | Endpoint | What it gives | Plan |
|---|---|---|---|
| `harness_horses()` | [`GET /v1/horses`](https://harnessracingapi.com/documentation/horses) | Horses by country, sex or year of birth | Archive |
| `harness_horse()` | [`GET /v1/horses/{id}`](https://harnessracingapi.com/documentation/horse) | A horse's profile, with its record and best km time | Archive |
| `harness_horse_starts()` | [`GET /v1/horses/{id}/starts`](https://harnessracingapi.com/documentation/horse-starts) | Every start of a horse's career, newest first, with its place, driver and km time | Archive |
| `harness_horse_earnings()` | [`GET /v1/horses/{id}/earnings`](https://harnessracingapi.com/documentation/horse-earnings) | A horse's prize money year by year, with starts and wins | Archive |
| `harness_drivers()` | [`GET /v1/drivers`](https://harnessracingapi.com/documentation/drivers) | Drivers by country, with their starts and wins | Archive |
| `harness_driver()` | [`GET /v1/drivers/{id}`](https://harnessracingapi.com/documentation/driver) | A driver's profile and record | Archive |
| `harness_driver_starts()` | [`GET /v1/drivers/{id}/starts`](https://harnessracingapi.com/documentation/driver-starts) | Every runner a driver drove between two days, newest first | Archive |
| `harness_trainers()` | [`GET /v1/trainers`](https://harnessracingapi.com/documentation/trainers) | Trainers by country, with their runners and wins | Archive |
| `harness_trainer()` | [`GET /v1/trainers/{id}`](https://harnessracingapi.com/documentation/trainer) | A trainer's profile and record | Archive |
| `harness_trainer_starts()` | [`GET /v1/trainers/{id}/starts`](https://harnessracingapi.com/documentation/trainer-starts) | Every runner a trainer sent out between two days, newest first | Archive |

### Statistics: horses and races

| Function | Endpoint | What it gives | Plan |
|---|---|---|---|
| `harness_race_speed()` | [`GET /v1/stats/races/{id}/speed`](https://harnessracingapi.com/documentation/stats-speed) | A speed figure for every runner of a race, beside its best and latest figure before that day | Analyst |
| `harness_speed_figures()` | [`GET /v1/stats/speed`](https://harnessracingapi.com/documentation/stats-speed-days) | Speed figures of every runner between two days, at most 31, each beside the horse's best and latest figure before that race | Analyst |
| `harness_ratings()` | [`GET /v1/ratings/horses`](https://harnessracingapi.com/documentation/ratings-horses) | One comparable rating for every horse still racing, highest first | Analyst |
| `harness_form_guide()` | [`GET /v1/stats/races/{id}/form-guide`](https://harnessracingapi.com/documentation/stats-form-guide) | Every declared runner's form line, last figure, driver's strike rate and draw share, as they stood before the race | Analyst |
| `harness_horse_form()` | [`GET /v1/stats/horses/{id}/form`](https://harnessracingapi.com/documentation/stats-horse-form) | A horse's form line, rolling km time and consistency over its last starts | Analyst |
| `harness_horse_km_curve()` | [`GET /v1/stats/horses/{id}/km-curve`](https://harnessracingapi.com/documentation/stats-horse-curve) | A horse's km time start by start over its career, with the fitted trend | Analyst |
| `harness_horse_distances()` | [`GET /v1/stats/horses/{id}/distances`](https://harnessracingapi.com/documentation/stats-horse-distances) | A horse's win rate, place rate and km time for each distance band | Analyst |
| `harness_horse_racecourses()` | [`GET /v1/stats/horses/{id}/racecourses`](https://harnessracingapi.com/documentation/stats-horse-courses) | A horse's win rate, place rate and km time at each racecourse | Analyst |
| `harness_horse_rest()` | [`GET /v1/stats/horses/{id}/rest`](https://harnessracingapi.com/documentation/stats-horse-rest) | How a horse runs by the days since its last start | Analyst |
| `harness_head_to_head()` | [`GET /v1/stats/head-to-head`](https://harnessracingapi.com/documentation/stats-h2h) | Every race two horses met in, and who finished in front | Analyst |

### Statistics: drivers and trainers

| Function | Endpoint | What it gives | Plan |
|---|---|---|---|
| `harness_driver_stats()` | [`GET /v1/stats/drivers/{id}`](https://harnessracingapi.com/documentation/stats-driver) | A driver's strike rate and place rate, for the season and the last 14 and 30 days | Analyst |
| `harness_driver_racecourses()` | [`GET /v1/stats/drivers/{id}/racecourses`](https://harnessracingapi.com/documentation/stats-driver-courses) | A driver's strike rate at each racecourse | Analyst |
| `harness_driver_distances()` | [`GET /v1/stats/drivers/{id}/distances`](https://harnessracingapi.com/documentation/stats-driver-distances) | A driver's strike rate, place rate and average km time for each distance band | Analyst |
| `harness_trainer_stats()` | [`GET /v1/stats/trainers/{id}`](https://harnessracingapi.com/documentation/stats-trainer) | A trainer's strike rate and place rate, for the season and the last 14 and 30 days | Analyst |
| `harness_trainer_racecourses()` | [`GET /v1/stats/trainers/{id}/racecourses`](https://harnessracingapi.com/documentation/stats-trainer-courses) | How a trainer's runners do at each racecourse | Analyst |
| `harness_trainer_rest()` | [`GET /v1/stats/trainers/{id}/rest`](https://harnessracingapi.com/documentation/stats-trainer-rest) | How a trainer's horses run after a break, by the days since their last start | Analyst |
| `harness_pairs()` | [`GET /v1/stats/pairs`](https://harnessracingapi.com/documentation/stats-pairs) | How a driver does for a trainer, or the best pairs in a country | Analyst |
| `harness_hot_form()` | [`GET /v1/stats/hot-form`](https://harnessracingapi.com/documentation/stats-hot) | The drivers, trainers or horses winning most over the last 14 days | Analyst |
| `harness_leaders()` | [`GET /v1/stats/leaders`](https://harnessracingapi.com/documentation/stats-leaders) | The season's leaders by wins or prize money | Analyst |

### Statistics: racecourses and trends

| Function | Endpoint | What it gives | Plan |
|---|---|---|---|
| `harness_draw_bias()` | [`GET /v1/stats/draw-bias`](https://harnessracingapi.com/documentation/stats-draw) | The share of wins from each starting position at a racecourse, for a distance and a start method | Analyst |
| `harness_start_method()` | [`GET /v1/stats/start-method`](https://harnessracingapi.com/documentation/stats-start) | Autostart against standing start at a racecourse: wins, breaks and km times | Analyst |
| `harness_par_times()` | [`GET /v1/stats/racecourses/{id}/par`](https://harnessracingapi.com/documentation/stats-par) | The par winning km time at a racecourse, by distance and month | Analyst |
| `harness_track_records()` | [`GET /v1/stats/racecourses/{id}/records`](https://harnessracingapi.com/documentation/stats-records) | The fastest winning km time at each distance and start, with the horse that set it | Analyst |
| `harness_breaks()` | [`GET /v1/stats/breaks`](https://harnessracingapi.com/documentation/stats-breaks) | How often runners break into a gallop or are disqualified, by horse, driver or racecourse | Analyst |
| `harness_age_sex()` | [`GET /v1/stats/age-sex`](https://harnessracingapi.com/documentation/stats-age-sex) | Win rates and km times by age and sex | Analyst |
| `harness_trends()` | [`GET /v1/stats/trends`](https://harnessracingapi.com/documentation/stats-trends) | One measure year by year: the winning km time, the field size, favourites or breaks | Analyst |

### Countries and coverage

| Function | Endpoint | What it gives | Plan |
|---|---|---|---|
| `harness_countries()` | [`GET /v1/countries`](https://harnessracingapi.com/documentation/countries) | Every country held, with its first day of results and what they carry | Free |
| `harness_country()` | [`GET /v1/countries/{code}`](https://harnessracingapi.com/documentation/country) | One country in full, with its racecourses and how fresh its results are | Free |
| `harness_racecourses()` | [`GET /v1/racecourses`](https://harnessracingapi.com/documentation/racecourses) | Every racecourse with results, by country | Free |
| `harness_racecourse()` | [`GET /v1/racecourses/{id}`](https://harnessracingapi.com/documentation/racecourse) | One racecourse: its lap, surface, direction and home straight where published, and how many races are held | Free |
| `harness_coverage()` | [`GET /v1/coverage`](https://harnessracingapi.com/documentation/coverage) | What is held against what was raced, by country and season since 2015 | Free |
| `harness_status()` | [`GET /v1/status`](https://harnessracingapi.com/documentation/status) | Whether results are arriving, and when each country's last came in | Free |
| `harness_usage()` | [`GET /v1/usage`](https://harnessracingapi.com/documentation/usage) | Your plan, the calls you made today and your limits | Free |

### Pool games and prices

| Function | Endpoint | What it gives | Plan |
|---|---|---|---|
| `harness_games()` | [`GET /v1/games`](https://harnessracingapi.com/documentation/games) | Pool games such as V75, V85 and V86, past ones and those to come: each leg's race and winning numbers | Free |
| `harness_game()` | [`GET /v1/games/{id}`](https://harnessracingapi.com/documentation/game) | One pool game with its legs and winning numbers | Free |
| `harness_game_form()` | [`GET /v1/games/{id}/form`](https://harnessracingapi.com/documentation/game-form) | Every leg of a pool game with its runners in one call: each horse's form and days off, and its driver's and trainer's records | Live |
| `harness_game_shares()` | [`GET /v1/games/{id}/shares`](https://harnessracingapi.com/documentation/game-shares) | Every runner's share of a pool game at up to nine set times before the first leg, and at the end | Analyst |
| `harness_odds()` | [`GET /v1/odds/{race}`](https://harnessracingapi.com/documentation/odds) | The win price of every runner: the latest before the start, and the final one once run | Live |
| `harness_odds_history()` | [`GET /v1/odds/{race}/history`](https://harnessracingapi.com/documentation/odds-history) | Every win price read for a race, runner by runner | Live |
| `harness_odds_movers()` | [`GET /v1/odds/movers`](https://harnessracingapi.com/documentation/odds-movers) | Runners whose win price moved most in the last hour, in races off in the next 3 hours | Live |
| `harness_favourites()` | [`GET /v1/stats/favourites`](https://harnessracingapi.com/documentation/stats-favourites) | How often the favourite wins, by country, racecourse or season | Analyst |
| `harness_odds_bands()` | [`GET /v1/stats/odds-bands`](https://harnessracingapi.com/documentation/stats-odds-bands) | Runners grouped by final price: how often each group wins, beside what the price said | Analyst |

## Paging

Lists come a page at a time, up to 50 rows each. `max` says how many rows you want in all, and the pages are read and joined for you:

```r
harness_horse_starts("hr_hs_94ah7z3h")                # one page
harness_horse_starts("hr_hs_94ah7z3h", max = 100)     # the last 100
harness_horse_starts("hr_hs_94ah7z3h", max = Inf)     # every start
```

Each page is one call.

## Errors

Every error has the class `harness_error`, and one more that says what went wrong, so `tryCatch` can tell them apart. Those the API sends also carry `status`, `code` and `docs`, a link that explains it.

| Class | When |
|---|---|
| `harness_unauthorized` | No key, or one the API does not know |
| `harness_upgrade_required` | The endpoint or the day is on a bigger plan, which `plan_needed` names |
| `harness_not_found` | No such race, horse, driver, trainer or racecourse |
| `harness_invalid` | A parameter is missing, malformed or unknown; the message names it |
| `harness_rate_limited` | Too many calls this minute, and the retries ran out |
| `harness_quota_exceeded` | The day's calls are spent. They start again at midnight UTC |
| `harness_server_error` | Something went wrong on the API's side, or a figure is still being built |
| `harness_no_answer` | No answer came back |

```r
race <- tryCatch(
  harness_race("hr_rc_3v98srd8"),
  harness_not_found = function(e) "no such race",
  harness_upgrade_required = function(e) paste("Plan needed:", e$plan_needed)
)
```

The API's own list is on the [errors page](https://harnessracingapi.com/documentation/errors).

## Limits and retries

- Over the minute's limit, the client waits as long as the API asks, then tries again.
- Server errors and lost connections are tried twice more, with a growing wait.
- A spent quota, a bad request or a missing plan is an error at once.
- `harness_limits()` holds the limits from the last answer, and `harness_usage()` reads them in full without counting as a call.

The limits for each plan are on the [plans page](https://harnessracingapi.com/pricing).

## Settings

```r
options(
  harness.timeout = 30,            # seconds for one call
  harness.max_retries = 2,
  harness.max_retry_delay = 60     # a longer wait is an error instead
)
```

Any path can also be asked for directly: `harness_get("/v1/horses/{id}/earnings", list(id = "hr_hs_94ah7z3h"))`.

## Questions

**Is there a free harness racing API?** Yes. A [free key](https://harnessracingapi.com/signup) reads yesterday's results in every country, with every runner.

**Does it cover trotting and pacing?** Both, and monté. The column `gait` says which.

**What is a km time?** The time a horse took for each kilometre, such as `1:14.2`. It makes races over different distances easier to compare.

**Are the statistics safe for testing an idea on old races?** Form guides and the figures `best_before` and `last_figure` count only what came before the race. Most other statistics run up to last night. Each help page says which.

**Can I use it with the tidyverse?** Yes. Lists are ordinary data frames, so they go straight into dplyr and ggplot2.

**Is there a Python or PHP version?** Yes, the [Python client](https://github.com/harness-racing/python-sdk) and the [PHP client](https://github.com/harness-racing/php-sdk). They also cover webhooks and the live stream, which this one leaves out.

**Can an AI assistant use it?** Yes. The API has its own [MCP server](https://harnessracingapi.com/documentation/mcp) for Claude and other assistants.

**Something is wrong or missing.** For the data or your account, use the [support page](https://harnessracingapi.com/support). For this client, open an [issue](https://github.com/harness-racing/r-sdk/issues).

## Licence

The code is MIT licensed, see [LICENSE](LICENSE). The data is under the [API's terms](https://harnessracingapi.com/terms).
