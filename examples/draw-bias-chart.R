# Does the starting position matter? The share of wins from each one, saved as draw-bias.png. Needs the Analyst plan.
#
# Run: HARNESS_RACING_API_KEY=... Rscript examples/draw-bias-chart.R hr_tk_rgvaf8vv
library(harnessracing)

id <- c(commandArgs(trailingOnly = TRUE), "hr_tk_rgvaf8vv")[1]
course <- harness_racecourse(id)
draw <- harness_draw_bias(id, start = "autostart")
if (!nrow(draw)) stop("No races from an autostart are held there.", call. = FALSE)

png("draw-bias.png", width = 1200, height = 700, res = 130)
barplot(draw$win_share, names.arg = draw$post, xlab = "Starting position", ylab = "Won, %", main = course$name)
invisible(dev.off())
cat("Saved draw-bias.png:", course$name, "-", nrow(draw), "starting positions\n")
