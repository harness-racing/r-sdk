# Yesterday's winners, racecourse by racecourse. Works on the free key.
#
# Run: HARNESS_RACING_API_KEY=... Rscript examples/quickstart.R SE
library(harnessracing)

country <- commandArgs(trailingOnly = TRUE)
races <- harness_results_yesterday(country = if (length(country)) country, max = Inf)
if (!nrow(races)) stop("No races were finished yesterday.", call. = FALSE)
for (n in seq_len(nrow(races))) {
  if (n == 1 || races$meeting[n] != races$meeting[n - 1]) cat("\n", races$racecourse.name[n], ", ", races$country[n], "\n", sep = "")
  runners <- races$runners[[n]]
  first <- runners[which(runners$place == 1), ]
  if (nrow(first)) cat(sprintf("  %2d  %-28s %s\n", races$number[n], first$horse.name[1], first$km_time[1]))
}
