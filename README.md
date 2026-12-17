# APD Mental Health Incident Analysis

An exploratory and predictive analysis of Austin Police Department (APD) mental health first response incidents, examining how **unit time on scene** varies across incident characteristics, response hours, and changes in problem category.

## Project Overview

Mental health-related calls can require different levels of response and time from law enforcement. This project analyzes publicly available Austin Police Department data to investigate patterns in how long units remain on scene during mental health first response incidents.

The analysis focuses on the relationship between **unit time on scene**, **response hour**, and whether the initial and final problem categories of an incident matched or changed.

The project uses R for data cleaning, exploratory data analysis, visualization, and predictive modeling.

## Research Questions

1. How is unit time on scene distributed across mental health incidents?
2. Do incidents with changed initial and final problem categories have longer times on scene?
3. Does the relationship between category matching and time on scene vary by response hour?
4. Can response hour and category matching be used to predict unit time on scene?

## Dataset

The dataset used is the **Austin Police Department Mental Health First Response Incidents** dataset from the City of Austin Open Data Portal.

The analysis uses incident-level information including:

- Response hour
- Unit time on scene
- Initial problem category
- Final problem category
- Whether the initial and final categories matched

The original dataset is publicly available through the City of Austin Open Data Portal.

## Methods

### Data Cleaning

The data was cleaned and transformed using R and the `tidyverse` package.

Key preparation steps included:

- Selecting variables relevant to the research questions
- Converting variables to appropriate data types
- Creating a response-hour variable
- Comparing initial and final problem categories
- Creating a category-match indicator
- Preparing the data for visualization and modeling

The cleaning workflow is contained in:

`R/clean_data.r`

### Exploratory Data Analysis

Exploratory analysis was conducted using `ggplot2`.

Visualizations examine:

- Distribution of response hours
- Distribution of unit time on scene
- Initial problem categories
- Final problem categories
- Unit time on scene by category matching
- Median unit time across response hours and category matching

The analysis workflow is contained in:

`R/eda_report.r`

### Predictive Modeling

A regression decision tree was used to examine whether response hour and category matching could predict unit time on scene.

The model was fit using `rpart()` with:

- **Outcome:** Unit time on scene
- **Predictors:** Category matching and response hour

Model performance was evaluated using **Root Mean Squared Error (RMSE)** based on the model residuals.

An actual-versus-predicted plot was also created to visualize model predictions.

## Key Findings

### Response Time

Response hour was concentrated around the afternoon, with a median response hour of approximately **2 PM**.

### Unit Time on Scene

Unit time on scene was right-skewed, with some incidents lasting substantially longer than the typical incident.

The mean time on scene was approximately **106 minutes**, while the median was approximately **69 minutes**.

### Problem Category Matching

Most incidents had the same initial and final problem category.

Approximately:

- **78%** of incidents had matching categories
- **22%** had changed categories

Incidents with changed categories generally had longer times on scene than incidents where the categories matched.

The median time on scene was approximately:

- **63 minutes** for matching categories
- **90 minutes** for changed categories

### Response Hour Patterns

The difference between matching and changed categories was not constant throughout the day.

Changed-category incidents generally showed longer times on scene across response hours, with variation throughout the day.

### Predictive Modeling

A regression decision tree was used to examine whether response hour and category matching could predict unit time on scene.

The model was fit using `rpart()` with:

- **Outcome:** Unit time on scene
- **Predictors:** Category matching and response hour

Model performance was evaluated using **Root Mean Squared Error (RMSE)** based on the model residuals.

### Predictive Modeling

The regression decision tree produced an **RMSE of approximately 248 minutes**.

This indicates that the model's predictions had substantial error when estimating unit time on scene. **These two variables alone are not sufficient to accurately predict unit time on scene.**

Response hour and category matching may help describe patterns in the data, but they do not capture many other factors that can affect how long an incident remains active. Factors such as location, number of responding units, incident priority, and characteristics of the specific call could contribute to the large variation in time on scene.

The result suggests that these variables are more useful for identifying broad patterns than for accurately predicting the exact duration of an incident.

## Visualizations

### Response Hour

![Response Hour Distribution](Output/response_hour.png)

### Unit Time on Scene

![Unit Time on Scene Distribution](Output/unit_time_on_scene.png)

### Initial Problem Categories

![Initial Problem Categories](Output/initial_problem_categories.png)

### Final Problem Categories

![Final Problem Categories](Output/final_problem_categories.png)

### Matching vs. Changed Categories

![Matching vs Changed Categories](Output/matched_vs_changed.png)

### Median Time by Response Hour

![Median Time by Response Hour](Output/median_time_by_response_hour.png)

### Decision Tree

![Decision Tree](Output/decision_tree.png)


## Project Structure

```text
apd_mental_health_analysis/
│
├── Data/
│   └── APD dataset
│
├── Output/
│   ├── response_hour.png
│   ├── unit_time_on_scene.png
│   ├── initial_problem_categories.png
│   ├── final_problem_categories.png
│   ├── matched_vs_changed.png
│   ├── median_time_by_response_hour.png
│   ├── decision_tree.png
│
│
├── R/
│   ├── clean_data.r
│   └── eda_report.r
│
├── apd_project.Rmd
└── README.md
```

## Reproducibility

To reproduce the analysis:

1. Clone this repository.
2. Open the project directory in RStudio or VS Code.
3. Run the data-cleaning script:

```r
source("R/clean_data.r")
```

4. Run the analysis script:

```r
source("R/eda_report.r")
```

The generated visualizations will be saved to the `Output/` folder.

## Tools & Skills

**Programming & Analysis**

- R
- R Markdown
- Data cleaning
- Exploratory data analysis
- Statistical analysis
- Predictive modeling

**Libraries**

- tidyverse
- ggplot2
- rpart
- rpart.plot

**Data Science Concepts**

- Data wrangling
- Data visualization
- Feature creation
- Regression decision trees
- Model evaluation
- RMSE

## Project Goals

This project demonstrates a reproducible workflow for taking a publicly available dataset from raw data through cleaning, exploratory analysis, visualization, and predictive modeling.

It also explores how operational characteristics of mental health-related incidents may be associated with the amount of time APD units spend on scene.