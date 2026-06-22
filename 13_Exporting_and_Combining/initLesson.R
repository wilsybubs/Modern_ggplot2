course_root <- getOption(
  "modern_ggplot2.course_dir",
  file.path(swirl:::swirl_courses_dir(), "Modern_ggplot2")
)
source(file.path(course_root, "_shared", "init_common.R"), local = TRUE)
plot_output_path <- tempfile(fileext = ".png")
p_left <- ggplot(mpg, aes(displ, hwy, colour = drv)) +
  geom_point() + theme_minimal() + theme(legend.position = "bottom")
p_right <- ggplot(mpg, aes(class, fill = drv)) +
  geom_bar(position = "fill") + theme_minimal() +
  theme(legend.position = "bottom")
