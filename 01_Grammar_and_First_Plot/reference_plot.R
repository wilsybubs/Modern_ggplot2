print(
  ggplot(mpg, aes(displ, hwy)) +
    geom_point(colour = "#2C7FB8", alpha = 0.7) +
    labs(
      title = "Larger engines tend to have lower highway efficiency",
      x = "Engine displacement (litres)",
      y = "Highway fuel economy (mpg)"
    ) +
    theme_minimal()
)
