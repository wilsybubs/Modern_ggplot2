course_root <- getOption(
  "modern_ggplot2.course_dir",
  file.path(swirl:::swirl_courses_dir(), "Modern_ggplot2")
)
source(file.path(course_root, "_shared", "init_common.R"), local = TRUE)
prop_data <- class_counts
prop_data$proportion <- prop_data$n / sum(prop_data$n)
