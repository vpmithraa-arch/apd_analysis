
# Load packages
library(tidyverse)

# Load dataset
APD_mental_health <- read.csv(
  "Data/APD_Mental_Health_First_Response_Incidents_20261009.csv"
)

# Convert Unit Time on Scene from character to numeric
APD_mental_health <- APD_mental_health |>
  mutate(
    Unit.Time.on.Scene = str_replace_all(
      Unit.Time.on.Scene,
      ",",
      ""
    )
  ) |>
  mutate(
    Unit.Time.on.Scene = as.numeric(Unit.Time.on.Scene)
  )

# Remove the 6 missing Unit Time on Scene values
APD_mental_health <- APD_mental_health |>
  drop_na(Unit.Time.on.Scene)

# Create a smaller dataset with the variables
# used in the analysis
APD_clean <- APD_mental_health |>
  mutate(
    Unit.Time.on.Scene.Minutes =
      Unit.Time.on.Scene / 60
  ) |>
  select(
    Response.Hour,
    Unit.Time.on.Scene.Minutes,
    Initial.Problem.Category,
    Final.Problem.Category
  )

# Create a variable showing whether the
# initial and final categories match
APD_clean <- APD_clean |>
  mutate(
    Category.Match = if_else(
      Initial.Problem.Category ==
        Final.Problem.Category,
      "Matched",
      "Changed"
    )
  )

