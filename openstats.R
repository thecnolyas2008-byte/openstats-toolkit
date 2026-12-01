# OpenStats Toolkit
# Statistical analysis tools for students

validate_data <- function(x) {
  if (!is.numeric(x) || length(x) < 2 ||
      any(!is.finite(x))) {
    stop("Provide at least two finite numeric values.")
  }
}

descriptive_stats <- function(x) {
  validate_data(x)
  list(
    count = length(x),
    mean = mean(x),
    median = median(x),
    variance = var(x),
    standard_deviation = sd(x),
    minimum = min(x),
    maximum = max(x),
    quartiles = quantile(x),
    IQR = IQR(x)
  )
}

validate_pair <- function(x, y) {
  validate_data(x)
  validate_data(y)
  if (length(x) != length(y)) {
    stop("Vectors must have the same length.")
  }
}

covariance_analysis <- function(x, y) {
  validate_pair(x, y)
  cov(x, y)
}

correlation_analysis <- function(x, y) {
  validate_pair(x, y)
  if (sd(x) == 0 || sd(y) == 0) {
    stop("Correlation requires nonconstant vectors.")
  }
  cor(x, y)
}

linear_regression <- function(x, y) {
  validate_pair(x, y)
  if (sd(x) == 0) {
    stop("The explanatory variable must vary.")
  }
  lm(y ~ x)
}

plot_histogram <- function(x) {
  validate_data(x)
  hist(x, col = "steelblue",
       main = "Data Distribution",
       xlab = "Values")
}

plot_boxplot <- function(x) {
  validate_data(x)
  boxplot(x, col = "lightblue",
          main = "Statistical Distribution")
}

plot_regression <- function(x, y) {
  model <- linear_regression(x, y)
  plot(x, y, pch = 19, col = "steelblue",
       main = "Linear Regression",
       xlab = "X variable",
       ylab = "Y variable")
  abline(model, col = "red", lwd = 2)
}
