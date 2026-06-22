final_plot <- ggplot(
  gap_2007,
  aes(
    x = gdpPercap,
    y = lifeExp,
    colour = continent,
    size = pop
  )
) +
  geom_point(alpha = 0.65) +
  geom_smooth(method = "lm", se = FALSE) +
  scale_x_log10(labels = scales::label_dollar()) +
  facet_wrap(~continent) +
  labs(
    title = "Life expectancy and income in 2007",
    x = "GDP per capita",
    y = "Life expectancy"
  ) +
  theme_minimal() +
  theme(legend.position = "bottom")
