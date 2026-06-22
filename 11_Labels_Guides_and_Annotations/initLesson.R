course_root <- getOption(
  "modern_ggplot2.course_dir",
  file.path(swirl:::swirl_courses_dir(), "Modern_ggplot2")
)
source(file.path(course_root, "_shared", "init_common.R"), local = TRUE)
label_data <- gap_2007[gap_2007$country %in% c(
  "Belgium", "China", "India", "Japan", "United States"
), ]
