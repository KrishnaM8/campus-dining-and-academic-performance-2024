# undergraduate_research_2024
# Campus Dining and Student Academic Performance

## Overview

This repository contains a research study undertaken as part of the **Survey Design course curriculum** at Shiv Nadar University.

The study examines the relationship between **campus dining experiences and student academic performance**, focusing on meal quality, meal frequency, and the dining hall environment.

The research uses primary survey data collected from **100 students** and applies econometric methods in **Stata** to investigate whether dining-related factors are associated with differences in academic performance.

## Research Question

**How do various aspects of the dining hall affect the academic performance of Shiv Nadar University students?**

The study focuses on three primary dining-related factors:

* **Meal quality**
* **Meal frequency**
* **Dining hall environment**

Control variables include student income, year of study, and use of non-dining-hall food services.

## Data & Survey Design

Primary data was collected through a structured questionnaire distributed using Google Forms.

The study used **convenience sampling** and collected **100 responses** from students pursuing B.Sc. Economics, B.Sc. Economics and Finance, and Business Management. These groups were selected to maintain some comparability in academic workload and course structure.

## Academic Performance Index

To measure academic performance, the study developed an **Academic Performance Index (API)** ranging from 0 to 1.

The index combines six indicators across three dimensions:

* **Attendance**
* **Material engagement**
* **Grades**

The indicators capture both students' perceptions and their reported academic behaviour. Individual indicators were normalized before being combined into a weighted index.

For the regression analysis, the API was divided into three ordered categories:

* **Low:** below the 25th percentile
* **Medium:** between the 25th and 75th percentiles
* **High:** above the 75th percentile

## Methodology

The analysis was conducted in **Stata** and primarily used an **ordered probit regression**, given that the dependent variable is an ordinal measure of academic performance.

The main model examines the relationship between `api_category` and:

* `meal_qual`
* `meal_freq`
* `Dh_env`
* `income`
* `Year_st`
* `non_dh`

An **ordered logistic model** was also estimated and compared with the ordered probit specification. Residual normality was assessed using Q-Q plots and skewness/kurtosis tests, with the ordered probit model selected as the preferred specification.

### Additional Analysis

The study also included:

* Marginal effects
* Correlation analysis
* Dining-hall-specific comparisons
* Models excluding control variables
* Individual regressions for the main dining variables
* Sensitivity analysis across model specifications

## Key Findings

The main ordered probit model found **positive and statistically significant associations** between all three dining-related variables and academic performance:

| Variable                | Coefficient | Significance |
| ----------------------- | ----------: | -----------: |
| Meal quality            |       0.302 |    p = 0.014 |
| Meal frequency          |       0.469 |    p = 0.002 |
| Dining hall environment |       0.388 |    p = 0.002 |

The model had a pseudo R² of **0.2445** and was statistically significant overall.

The marginal effects indicated that:

* A one-unit increase in **meal quality** was associated with a **6.78 percentage-point increase** in the probability of being in the high-performance category.
* A one-unit increase in **meal frequency** was associated with a **10.51 percentage-point increase**.
* A one-unit improvement in **dining hall environment** was associated with an **8.69 percentage-point increase**.

The control variables, including income, year of study, and non-dining-hall usage, were not statistically significant in the main specification.

## Sensitivity Analysis

The main results remained broadly consistent across alternative specifications.

When control variables were removed, meal quality, meal frequency, and dining hall environment continued to show positive and statistically significant associations with academic performance. Individual regressions similarly produced positive coefficients for all three variables.

## Limitations

The study has several important limitations:

* The sample consists of only **100 respondents**.
* The use of **convenience sampling** limits generalizability.
* The data is **cross-sectional**, so the results establish associations rather than causal effects.
* Both dining-related variables and academic performance measures rely on **self-reported data**, creating potential recall and reporting biases.

The findings should therefore be interpreted as evidence of **statistical associations**, rather than causal effects of dining services on academic performance.

## Tools & Techniques

* **STATA**
* Survey research and questionnaire design
* Primary data collection
* Data cleaning and transformation
* Index construction and normalization
* Ordered probit regression
* Ordered logistic regression
* Marginal effects
* Correlation analysis
* Sensitivity analysis
* Residual diagnostics

## Context

This research was undertaken as part of the **Survey Design course curriculum at Shiv Nadar University**. The project combined survey design, primary data collection, and econometric analysis to examine a specific institutional question around campus dining and student academic performance.

The full research paper and associated analysis files are included in this repository.

