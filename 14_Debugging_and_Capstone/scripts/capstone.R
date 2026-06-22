# Modern ggplot2 capstone
# Complete the code below so that final_plot satisfies the checklist.
#
# Checklist:
# - data: gap_2007
# - x: gdpPercap; y: lifeExp
# - colour: continent; size: pop
# - geom_point(alpha = 0.65)
# - geom_smooth(method = "lm", se = FALSE)
# - scale_x_log10(labels = scales::label_dollar())
# - facet_wrap(~continent)
# - exact title and axis labels shown below
# - theme_minimal() and legend at the bottom

final_plot <- ggplot(
  data = gap_2007,
  mapping = aes(
    x = gdpPercap,
    y = lifeExp
    # TODO: map continent to colour and pop to size
  )
) +
  # TODO: add points and a linear smoother
  # TODO: add a log10 x scale with dollar labels
  # TODO: facet by continent
  labs(
    title = "Life expectancy and income in 2007",
    x = "GDP per capita",
    y = "Life expectancy"
  )
  # TODO: add theme_minimal() and put the legend at the bottom
