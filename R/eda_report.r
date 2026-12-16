# Load packages
library(tidyverse)

# Load and clean the data
source("R/clean_data.r")

# Look at the cleaned data
head(APD_clean)

# Summary statistics
summary(APD_clean)

# Distribution of time on scene
# Distribution of time on scene
time_plot <- ggplot(
  APD_clean,
  aes(x = Unit.Time.on.Scene.Minutes)
) +
  geom_histogram(bins = 30) +
  labs(
    title = "Distribution of Time on Scene",
    x = "Time on Scene (minutes)",
    y = "Number of Incidents"
  )

# Save plot
ggsave(
  "Output/time_on_scene_distribution.png",
  time_plot,
  width = 8,
  height = 5
)


# Time on scene by category match
category_plot <- ggplot(
  APD_clean,
  aes(
    x = Category.Match,
    y = Unit.Time.on.Scene.Minutes
  )
) +
  geom_boxplot() +
  labs(
    title = "Time on Scene by Category Match",
    x = "Category Match",
    y = "Time on Scene (minutes)"
  )

# Save plot
ggsave(
  "Output/time_on_scene_category_match.png",
  category_plot,
  width = 8,
  height = 5
)
