# OpenStats Toolkit - Automated tests

source("openstats.R")

x <- c(1, 2, 3, 4, 5)
y <- c(2, 4, 6, 8, 10)

results <- descriptive_stats(x)

stopifnot(results$mean == 3)
stopifnot(results$median == 3)
stopifnot(results$variance == 2.5)
stopifnot(results$minimum == 1)
stopifnot(results$maximum == 5)

stopifnot(isTRUE(all.equal(
  covariance_analysis(x, y), 5
)))

stopifnot(isTRUE(all.equal(
  correlation_analysis(x, y), 1
)))

model <- linear_regression(x, y)

stopifnot(isTRUE(all.equal(
  unname(coef(model)[2]), 2
)))

print("All tests passed successfully.")
