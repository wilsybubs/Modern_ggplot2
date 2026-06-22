course_root <- getOption(
  "modern_ggplot2.course_dir",
  file.path(swirl:::swirl_courses_dir(), "Modern_ggplot2")
)
source(file.path(course_root, "_shared", "init_common.R"), local = TRUE)
set.seed(42)
band_data <- data.frame(
  year = 2000:2010,
  estimate = cumsum(rnorm(11, 0.4, 0.25)) + 5
)
band_data$lower <- band_data$estimate - 0.7
band_data$upper <- band_data$estimate + 0.7
