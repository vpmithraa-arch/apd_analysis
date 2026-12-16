# APD Mental Health Incident Analysis
# Exploratory Data Analysis Report

library(tidyverse)
library(rpart)
library(rpart.plot)

# Load cleaned data
source("R/clean_data.r")

# ============================================================
# 1. RESPONSE HOUR
# ============================================================

response_hour_plot <- ggplot(data = APD_clean) +
  geom_histogram(
    aes(x = Response.Hour),
    binwidth = 1,
    color = "black",
    fill = "pink"
  ) +
  labs(
    title = "Distribution of Response Hour",
    x = "Hour of Day",
    y = "Number of Incidents"
  )

ggsave(
  "Output/response_hour.png",
  response_hour_plot,
  width = 10,
  height = 7,
  dpi = 300
)

# Summary statistics
response_hour_summary <- APD_clean |>
  summarize(
    mean = mean(Response.Hour),
    sd = sd(Response.Hour),
    median = median(Response.Hour),
    IQR = IQR(Response.Hour)
  )

print(response_hour_summary)


# ============================================================
# 2. UNIT TIME ON SCENE
# ============================================================

time_plot <- ggplot(
  APD_clean,
  aes(x = Unit.Time.on.Scene.Minutes)
) +
  geom_histogram(
    binwidth = 10,
    fill = "lavender",
    color = "black"
  ) +
  scale_x_continuous(
    breaks = seq(0, 500, 50),
    limits = c(0, 500)
  ) +
  labs(
    title = "Distribution of Unit Time on Scene",
    x = "Unit Time on Scene (Minutes)",
    y = "Number of Incidents"
  )

ggsave(
  "Output/unit_time_on_scene.png",
  time_plot,
  width = 10,
  height = 7,
  dpi = 300
)

# Summary statistics
time_summary <- APD_clean |>
  summarize(
    mean = mean(Unit.Time.on.Scene.Minutes),
    sd = sd(Unit.Time.on.Scene.Minutes),
    median = median(Unit.Time.on.Scene.Minutes),
    IQR = IQR(Unit.Time.on.Scene.Minutes)
  )

print(time_summary)


# ============================================================
# 3. INITIAL PROBLEM CATEGORY
# ============================================================

initial_category_plot <- ggplot(
  APD_clean,
  aes(x = Initial.Problem.Category)
) +
  geom_bar(fill = "yellow") +
  coord_flip() +
  labs(
    title = "Distribution of Most Common Initial Problem Categories",
    x = "Initial Problem Category",
    y = "Number of Incidents"
  )

ggsave(
  "Output/initial_problem_categories.png",
  initial_category_plot,
  width = 10,
  height = 7,
  dpi = 300
)

# Summary statistics
initial_category_summary <- APD_clean |>
  count(Initial.Problem.Category) |>
  mutate(proportion = n / sum(n))

print(initial_category_summary)


# ============================================================
# 4. FINAL PROBLEM CATEGORY
# ============================================================

final_category_plot <- ggplot(
  APD_clean,
  aes(x = Final.Problem.Category)
) +
  geom_bar(fill = "green") +
  coord_flip() +
  labs(
    title = "Distribution of Most Common Final Problem Categories",
    x = "Final Problem Category",
    y = "Number of Incidents"
  )

ggsave(
  "Output/final_problem_categories.png",
  final_category_plot,
  width = 10,
  height = 7,
  dpi = 300
)

# Summary statistics
final_category_summary <- APD_clean |>
  count(Final.Problem.Category) |>
  mutate(proportion = n / sum(n))

print(final_category_summary)


# ============================================================
# 5. MATCHED VS. CHANGED CATEGORIES
# ============================================================

match_summary <- APD_clean |>
  group_by(Category.Match) |>
  summarize(
    n = n(),
    mean_time = mean(Unit.Time.on.Scene.Minutes),
    median_time = median(Unit.Time.on.Scene.Minutes),
    IQR_time = IQR(Unit.Time.on.Scene.Minutes)
  )

print(match_summary)

match_plot <- ggplot(
  APD_clean,
  aes(
    x = Category.Match,
    y = Unit.Time.on.Scene.Minutes
  )
) +
  geom_boxplot(fill = "brown") +
  ylim(0, 500) +
  labs(
    title = "Time on Scene for Matched vs. Changed Categories",
    x = "Matched vs Changed Initial and Final Problem Categories",
    y = "Unit Time on Scene (Minutes)"
  )

ggsave(
  "Output/matched_vs_changed.png",
  match_plot,
  width = 10,
  height = 7,
  dpi = 300
)


# ============================================================
# 6. RESPONSE HOUR AND CATEGORY MATCH
# ============================================================

hour_match_summary <- APD_clean |>
  group_by(Response.Hour, Category.Match) |>
  summarise(
    n = n(),
    mean_time = mean(Unit.Time.on.Scene.Minutes),
    median_time = median(Unit.Time.on.Scene.Minutes),
    .groups = "drop"
  )

print(hour_match_summary)

hour_match_plot <- ggplot(
  hour_match_summary,
  aes(
    x = Response.Hour,
    y = median_time,
    color = Category.Match
  )
) +
  geom_line(linewidth = 1) +
  geom_point() +
  labs(
    title = "Median Time on Scene by Response Hour and Category Match",
    x = "Response Hour (24 Hour)",
    y = "Median Time on Scene (Minutes)",
    color = "Category Match"
  )

ggsave(
  "Output/median_time_by_response_hour.png",
  hour_match_plot,
  width = 10,
  height = 7,
  dpi = 300
)


# ============================================================
# 7. DECISION TREE MODEL
# ============================================================

# Make Category.Match a factor
APD_clean <- APD_clean |>
  mutate(Category.Match = as.factor(Category.Match))

# Split data into training and testing sets
set.seed(123)

train_rows <- sample(
  1:nrow(APD_clean),
  size = 0.8 * nrow(APD_clean)
)

train_data <- APD_clean[train_rows, ]
test_data <- APD_clean[-train_rows, ]

# Fit decision tree
tree_model <- rpart(
  Unit.Time.on.Scene.Minutes ~
    Category.Match + Response.Hour,
  data = train_data,
  method = "anova",
  control = rpart.control(
    minsplit = 100,
    cp = 0,
    maxdepth = 5
  )
)

# Print model
print(tree_model)

# Save decision tree
png(
  "Output/decision_tree.png",
  width = 10,
  height = 7,
  units = "in",
  res = 300
)

plot(tree_model)
text(tree_model)

dev.off()


# ============================================================
# 8. MODEL PREDICTIONS
# ============================================================

predictions <- predict(
  tree_model,
  newdata = test_data
)

# Calculate RMSE
rmse <- sqrt(
  mean(
    (
      predictions -
        test_data$Unit.Time.on.Scene.Minutes
    )^2
  )
)

print(rmse)

# Calculate MAE
mae <- mean(
  abs(
    predictions -
      test_data$Unit.Time.on.Scene.Minutes
  )
)

print(mae)


# ============================================================
# 9. ACTUAL VS. PREDICTED
# ============================================================

prediction_data <- data.frame(
  actual = test_data$Unit.Time.on.Scene.Minutes,
  predicted = predictions
)

print(head(prediction_data))

prediction_plot <- ggplot(
  prediction_data,
  aes(x = actual, y = predicted)
) +
  geom_point(alpha = 0.2) +
  geom_abline(
    slope = 1,
    intercept = 0,
    linetype = "dashed"
  ) +
  labs(
    title = "Predicted vs. Actual Time on Scene",
    x = "Actual Time on Scene (Minutes)",
    y = "Predicted Time on Scene (Minutes)"
  )

ggsave(
  "Output/predicted_vs_actual.png",
  prediction_plot,
  width = 10,
  height = 7,
  dpi = 300
)


# ============================================================
# END OF ANALYSIS
# ============================================================

print("EDA report completed.")
print("Plots have been saved to the Output folder.")