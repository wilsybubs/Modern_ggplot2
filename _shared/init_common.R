suppressPackageStartupMessages(library(ggplot2))

course_root <- getOption(
  "modern_ggplot2.course_dir",
  file.path(swirl:::swirl_courses_dir(), "Modern_ggplot2")
)

gapminder <- utils::read.csv(
  file.path(course_root, "_shared", "data", "gapminder.csv"),
  stringsAsFactors = FALSE
)
gapminder$continent <- factor(
  gapminder$continent,
  levels = c("Africa", "Americas", "Asia", "Europe", "Oceania")
)

mpg <- ggplot2::mpg
diamonds <- ggplot2::diamonds
economics <- ggplot2::economics
economics_long <- ggplot2::economics_long
txhousing <- ggplot2::txhousing

gap_2007 <- gapminder[gapminder$year == 2007, ]
gap_selected <- gapminder[
  gapminder$country %in% c("Belgium", "China", "India", "United States"),
]

class_counts <- as.data.frame(table(mpg$class), stringsAsFactors = FALSE)
names(class_counts) <- c("class", "n")

continent_2007 <- stats::aggregate(
  cbind(pop, lifeExp, gdpPercap) ~ continent,
  data = gap_2007,
  FUN = mean
)

theme_course <- theme_minimal(base_size = 12) +
  theme(
    plot.title.position = "plot",
    panel.grid.minor = element_blank(),
    legend.position = "bottom"
  )
