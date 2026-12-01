# OpenStats Toolkit - Educational examples
# All datasets below are fictional.

source("openstats.R")

grades <- c(10, 12, 14, 15, 16, 17, 18, 19)

print(descriptive_stats(grades))

study_hours <- c(1, 2, 3, 4, 5, 6)
exam_scores <- c(9, 11, 12, 14, 16, 18)

print(covariance_analysis(study_hours, exam_scores))

print(correlation_analysis(study_hours, exam_scores))

print(summary(linear_regression(
  study_hours, exam_scores
)))

plot_histogram(grades)
plot_boxplot(grades)
plot_regression(study_hours, exam_scores)
