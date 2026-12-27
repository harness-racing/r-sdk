# A horse's record, its best distances and its latest starts. Needs the Analyst plan.
#
# Run: HARNESS_RACING_API_KEY=... Rscript examples/horse-report.R hr_hs_94ah7z3h
library(harnessracing)

id <- c(commandArgs(trailingOnly = TRUE), "hr_hs_94ah7z3h")[1]
horse <- harness_horse(id)
cat(sprintf("%s: %d starts, %d wins.\n\n", horse$name, horse$starts, horse$wins))
print(harness_horse_distances(id)[, c("band", "starts", "wins", "win_rate", "avg_km")], row.names = FALSE)
starts <- harness_horse_starts(id, limit = 10)
cat("\nLatest starts\n")
print(starts[, c("race.date", "race.racecourse.name", "race.distance_m", "place", "km_time")], row.names = FALSE)
