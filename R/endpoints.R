# Every endpoint of the Harness Racing API, one function each.

# Results: Finished races, with every runner

harness_results_yesterday <- function(country = NULL, page = NULL, cursor = NULL, limit = NULL, max = NULL) {
  harness_get("/v1/results/yesterday", list(country = country, page = page, cursor = cursor, limit = limit), max =
    max)
}

harness_results <- function(date = NULL, country = NULL, racecourse = NULL, page = NULL, cursor = NULL, limit = NULL,
                            max = NULL) {
  harness_get("/v1/results", list(date = date, country = country, racecourse = racecourse, page = page, cursor =
    cursor, limit = limit), max = max)
}

harness_results_latest <- function(since = NULL, country = NULL, limit = NULL) {
  harness_get("/v1/results/latest", list(since = since, country = country, limit = limit))
}

harness_result <- function(race) {
  harness_get("/v1/results/{race}", list(race = race))
}

# Racecards and meetings: Races to come, and what changed on them

harness_meetings <- function(date = NULL, country = NULL, page = NULL, cursor = NULL, limit = NULL, max = NULL) {
  harness_get("/v1/meetings", list(date = date, country = country, page = page, cursor = cursor, limit = limit), max
    = max)
}

harness_meeting <- function(id) {
  harness_get("/v1/meetings/{id}", list(id = id))
}

harness_racecards <- function(date = NULL, country = NULL, racecourse = NULL, page = NULL, cursor = NULL, limit =
                              NULL, max = NULL) {
  harness_get("/v1/racecards", list(date = date, country = country, racecourse = racecourse, page = page, cursor =
    cursor, limit = limit), max = max)
}

harness_day <- function(date = NULL, country = NULL, racecourse = NULL, page = NULL, cursor = NULL, limit = NULL, max
                        = NULL) {
  harness_get("/v1/days", list(date = date, country = country, racecourse = racecourse, page = page, cursor =
    cursor, limit = limit), max = max)
}

harness_race <- function(id) {
  harness_get("/v1/races/{id}", list(id = id))
}

harness_race_runners <- function(id) {
  harness_get("/v1/races/{id}/runners", list(id = id))
}

harness_entries <- function(horse = NULL, driver = NULL, trainer = NULL, from = NULL, to = NULL, country = NULL, page
                            = NULL, cursor = NULL, limit = NULL, max = NULL) {
  harness_get("/v1/entries", list(horse = horse, driver = driver, trainer = trainer, from = from, to = to, country =
    country, page = page, cursor = cursor, limit = limit), max = max)
}

harness_changes <- function(since = NULL, race = NULL, country = NULL, racecourse = NULL, kind = NULL, page = NULL,
                            cursor = NULL, limit = NULL, max = NULL) {
  harness_get("/v1/changes", list(since = since, race = race, country = country, racecourse = racecourse, kind =
    kind, page = page, cursor = cursor, limit = limit), max = max)
}

# Archive: As far back as each country goes

harness_archive_results <- function(from, to, country = NULL, racecourse = NULL, gait = NULL, distance_min = NULL,
                                    distance_max = NULL, start = NULL, going = NULL, page = NULL, cursor = NULL, limit
                                    = NULL, max = NULL) {
  harness_get("/v1/archive/results", list(from = from, to = to, country = country, racecourse = racecourse, gait =
    gait, distance_min = distance_min, distance_max = distance_max, start = start, going = going, page = page,
    cursor = cursor, limit = limit), max = max)
}

harness_archive_meetings <- function(from, to, country = NULL, racecourse = NULL, page = NULL, cursor = NULL, limit =
                                     NULL, max = NULL) {
  harness_get("/v1/archive/meetings", list(from = from, to = to, country = country, racecourse = racecourse, page =
    page, cursor = cursor, limit = limit), max = max)
}

harness_archive_changes <- function(updated_since = NULL, country = NULL, racecourse = NULL, kind = NULL, cursor =
                                    NULL, limit = NULL, max = NULL) {
  harness_get("/v1/archive/changes", list(updated_since = updated_since, country = country, racecourse = racecourse,
    kind = kind, cursor = cursor, limit = limit), max = max)
}

harness_search <- function(q, type = NULL, country = NULL, limit = NULL) {
  harness_get("/v1/search", list(q = q, type = type, country = country, limit = limit))
}

# Horses, drivers and trainers: Profiles, records and starts

harness_horses <- function(country = NULL, born = NULL, sex = NULL, page = NULL, cursor = NULL, limit = NULL, max =
                           NULL) {
  harness_get("/v1/horses", list(country = country, born = born, sex = sex, page = page, cursor = cursor, limit =
    limit), max = max)
}

harness_horse <- function(id) {
  harness_get("/v1/horses/{id}", list(id = id))
}

harness_horse_starts <- function(id, from = NULL, to = NULL, racecourse = NULL, country = NULL, distance_min = NULL,
                                 distance_max = NULL, start = NULL, gait = NULL, going = NULL, page = NULL, cursor =
                                 NULL, limit = NULL, max = NULL) {
  harness_get("/v1/horses/{id}/starts", list(id = id, from = from, to = to, racecourse = racecourse, country =
    country, distance_min = distance_min, distance_max = distance_max, start = start, gait = gait, going = going,
    page = page, cursor = cursor, limit = limit), max = max)
}

harness_horse_earnings <- function(id) {
  harness_get("/v1/horses/{id}/earnings", list(id = id))
}

harness_drivers <- function(country = NULL, page = NULL, cursor = NULL, limit = NULL, max = NULL) {
  harness_get("/v1/drivers", list(country = country, page = page, cursor = cursor, limit = limit), max = max)
}

harness_driver <- function(id) {
  harness_get("/v1/drivers/{id}", list(id = id))
}

harness_driver_starts <- function(id, from, to, page = NULL, cursor = NULL, limit = NULL, max = NULL) {
  harness_get("/v1/drivers/{id}/starts", list(id = id, from = from, to = to, page = page, cursor = cursor, limit =
    limit), max = max)
}

harness_trainers <- function(country = NULL, page = NULL, cursor = NULL, limit = NULL, max = NULL) {
  harness_get("/v1/trainers", list(country = country, page = page, cursor = cursor, limit = limit), max = max)
}

harness_trainer <- function(id) {
  harness_get("/v1/trainers/{id}", list(id = id))
}

harness_trainer_starts <- function(id, from, to, page = NULL, cursor = NULL, limit = NULL, max = NULL) {
  harness_get("/v1/trainers/{id}/starts", list(id = id, from = from, to = to, page = page, cursor = cursor, limit =
    limit), max = max)
}

# Statistics: horses and races: Speed, form and ratings

harness_race_speed <- function(id) {
  harness_get("/v1/stats/races/{id}/speed", list(id = id))
}

harness_speed_figures <- function(from, to, country = NULL, racecourse = NULL, page = NULL, cursor = NULL, limit =
                                  NULL, max = NULL) {
  harness_get("/v1/stats/speed", list(from = from, to = to, country = country, racecourse = racecourse, page = page,
    cursor = cursor, limit = limit), max = max)
}

harness_ratings <- function(country = NULL, horse = NULL, active = NULL, min_figures = NULL, page = NULL, cursor =
                            NULL, limit = NULL, max = NULL) {
  harness_get("/v1/ratings/horses", list(country = country, horse = horse, active = active, min_figures =
    min_figures, page = page, cursor = cursor, limit = limit), max = max)
}

harness_form_guide <- function(id, as_of = NULL) {
  harness_get("/v1/stats/races/{id}/form-guide", list(id = id, as_of = as_of))
}

harness_horse_form <- function(id, starts = NULL) {
  harness_get("/v1/stats/horses/{id}/form", list(id = id, starts = starts))
}

harness_horse_km_curve <- function(id) {
  harness_get("/v1/stats/horses/{id}/km-curve", list(id = id))
}

harness_horse_distances <- function(id) {
  harness_get("/v1/stats/horses/{id}/distances", list(id = id))
}

harness_horse_racecourses <- function(id) {
  harness_get("/v1/stats/horses/{id}/racecourses", list(id = id))
}

harness_horse_rest <- function(id) {
  harness_get("/v1/stats/horses/{id}/rest", list(id = id))
}

harness_head_to_head <- function(a, b) {
  harness_get("/v1/stats/head-to-head", list(a = a, b = b))
}

# Statistics: drivers and trainers: Strike rates and records

harness_driver_stats <- function(id, season = NULL) {
  harness_get("/v1/stats/drivers/{id}", list(id = id, season = season))
}

harness_driver_racecourses <- function(id, season = NULL) {
  harness_get("/v1/stats/drivers/{id}/racecourses", list(id = id, season = season))
}

harness_driver_distances <- function(id, season = NULL, racecourse = NULL) {
  harness_get("/v1/stats/drivers/{id}/distances", list(id = id, season = season, racecourse = racecourse))
}

harness_trainer_stats <- function(id, season = NULL) {
  harness_get("/v1/stats/trainers/{id}", list(id = id, season = season))
}

harness_trainer_racecourses <- function(id, season = NULL, country = NULL, page = NULL, limit = NULL, max = NULL) {
  harness_get("/v1/stats/trainers/{id}/racecourses", list(id = id, season = season, country = country, page = page,
    limit = limit), max = max)
}

harness_trainer_rest <- function(id, season = NULL, country = NULL) {
  harness_get("/v1/stats/trainers/{id}/rest", list(id = id, season = season, country = country))
}

harness_pairs <- function(driver = NULL, trainer = NULL, country = NULL, limit = NULL) {
  harness_get("/v1/stats/pairs", list(driver = driver, trainer = trainer, country = country, limit = limit))
}

harness_hot_form <- function(type = NULL, country = NULL, limit = NULL) {
  harness_get("/v1/stats/hot-form", list(type = type, country = country, limit = limit))
}

harness_leaders <- function(type, by = NULL, country = NULL, season = NULL, limit = NULL) {
  harness_get("/v1/stats/leaders", list(type = type, by = by, country = country, season = season, limit = limit))
}

# Statistics: racecourses and trends: What a track does to a race

harness_draw_bias <- function(racecourse, distance = NULL, start = NULL, years = NULL) {
  harness_get("/v1/stats/draw-bias", list(racecourse = racecourse, distance = distance, start = start, years =
    years))
}

harness_start_method <- function(racecourse, distance = NULL) {
  harness_get("/v1/stats/start-method", list(racecourse = racecourse, distance = distance))
}

harness_par_times <- function(id) {
  harness_get("/v1/stats/racecourses/{id}/par", list(id = id))
}

harness_track_records <- function(id) {
  harness_get("/v1/stats/racecourses/{id}/records", list(id = id))
}

harness_breaks <- function(by, id = NULL, country = NULL, limit = NULL) {
  harness_get("/v1/stats/breaks", list(by = by, id = id, country = country, limit = limit))
}

harness_age_sex <- function(country = NULL, season = NULL) {
  harness_get("/v1/stats/age-sex", list(country = country, season = season))
}

harness_trends <- function(measure, country = NULL, from = NULL) {
  harness_get("/v1/stats/trends", list(measure = measure, country = country, from = from))
}

# Countries and coverage: What is held, and how fresh it is

harness_countries <- function() {
  harness_get("/v1/countries")
}

harness_country <- function(code) {
  harness_get("/v1/countries/{code}", list(code = code))
}

harness_racecourses <- function(country = NULL, page = NULL, cursor = NULL, limit = NULL, max = NULL) {
  harness_get("/v1/racecourses", list(country = country, page = page, cursor = cursor, limit = limit), max = max)
}

harness_racecourse <- function(id) {
  harness_get("/v1/racecourses/{id}", list(id = id))
}

harness_coverage <- function(country = NULL) {
  harness_get("/v1/coverage", list(country = country))
}

harness_status <- function() {
  harness_get("/v1/status")
}

harness_usage <- function() {
  harness_get("/v1/usage")
}

# Pool games and prices: The Swedish pool games, and win prices

harness_games <- function(date = NULL, from = NULL, to = NULL, status = NULL, type = NULL, country = NULL, page =
                          NULL, cursor = NULL, limit = NULL, max = NULL) {
  harness_get("/v1/games", list(date = date, from = from, to = to, status = status, type = type, country = country,
    page = page, cursor = cursor, limit = limit), max = max)
}

harness_game <- function(id) {
  harness_get("/v1/games/{id}", list(id = id))
}

harness_game_form <- function(id) {
  harness_get("/v1/games/{id}/form", list(id = id))
}

harness_game_shares <- function(id, before = NULL) {
  harness_get("/v1/games/{id}/shares", list(id = id, before = before))
}

harness_odds <- function(race) {
  harness_get("/v1/odds/{race}", list(race = race))
}

harness_odds_history <- function(race) {
  harness_get("/v1/odds/{race}/history", list(race = race))
}

harness_odds_movers <- function(country = NULL, limit = NULL) {
  harness_get("/v1/odds/movers", list(country = country, limit = limit))
}

harness_favourites <- function(country = NULL, racecourse = NULL, season = NULL) {
  harness_get("/v1/stats/favourites", list(country = country, racecourse = racecourse, season = season))
}

harness_odds_bands <- function(country = NULL, season = NULL) {
  harness_get("/v1/stats/odds-bands", list(country = country, season = season))
}
