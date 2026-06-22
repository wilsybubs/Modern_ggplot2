course_root <- getOption(
  "modern_ggplot2.course_dir",
  file.path(swirl:::swirl_courses_dir(), "Modern_ggplot2")
)
source(file.path(course_root, "_shared", "init_common.R"), local = TRUE)
change_data <- data.frame(
  country = c("A", "B", "C", "D", "E"),
  change = c(-4.5, -1.2, 0, 2.3, 6.1)
)
