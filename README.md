# Factors Associated with Overweight and Obesity: A Logistic Regression Analysis Using BRFSS Data

## Project Overview

This project explores the association between behavioral and demographic factors and overweight/obesity status using data from the Behavioral Risk Factor Surveillance System (BRFSS).

The objective of the analysis was to examine whether physical activity, age group, sex, and smoking status were associated with overweight or obesity at the population level using logistic regression modeling in R.

---

# Background

Overweight and obesity are major public health concerns associated with increased risk of cardiovascular disease, diabetes, hypertension, and other non-communicable diseases. Behavioral and demographic factors such as physical inactivity, smoking, age, and sex may influence obesity risk patterns across populations.

Using BRFSS survey data, this project applies epidemiological and statistical methods to explore these associations and demonstrate how regression modeling can be used to interpret population health relationships.

---

# Objectives

* Clean and prepare BRFSS survey data for analysis
* Recode categorical public health variables
* Explore associations between physical activity and weight status
* Perform chi-square testing for initial association assessment
* Build crude and adjusted logistic regression models
* Visualize adjusted odds ratios using a forest plot
* Interpret findings from a public health perspective

---

# Dataset

Source:
Behavioral Risk Factor Surveillance System (BRFSS)

The BRFSS is a large-scale population health survey that collects information on:

* health behaviors
* chronic conditions
* demographic characteristics
* preventive health practices

---

# Variables Used

## Outcome Variable

### Weight Status

* Healthy Weight
* Overweight/Obese

Derived from BRFSS BMI-related variables.

---

## Predictor Variables

### Physical Activity

* Active
* Inactive

### Age Group

* Young Adult
* Middle Age
* Older Adult

### Sex

* Male
* Female

### Smoking Status

* Smoker
* Non-Smoker

---

# Methods

## Data Preparation

The dataset was cleaned and recoded in R using dplyr. Missing and unknown responses were excluded before analysis.

## Exploratory Analysis

Cross-tabulations and proportional comparisons were used to explore the relationship between physical activity and weight status.

## Statistical Testing

A chi-square test was performed to assess the association between physical activity and overweight/obesity status.

## Logistic Regression

Both crude and adjusted logistic regression models were developed to estimate associations between predictor variables and overweight/obesity status.

The adjusted model included:

* physical activity
* age group
* sex
* smoking status

Odds ratios and 95% confidence intervals were extracted and visualized using a forest plot.

---

# Key Findings

* Physical inactivity showed higher odds of overweight/obesity after adjustment for demographic and behavioral factors.
* Younger adults demonstrated lower odds compared to middle-aged adults.
* Several associations remained statistically significant after adjustment.
* The project highlighted the importance of considering behavioral and demographic factors simultaneously when examining obesity-related outcomes.

---

# Tools and Libraries

* R
* tidyverse
* dplyr
* ggplot2
* broom

---

# Skills Demonstrated

* Public health data cleaning
* Variable recoding
* Epidemiological analysis
* Logistic regression modeling
* Odds ratio interpretation
* Forest plot visualization
* Statistical reasoning
* Public health data storytelling

---

# Limitations

This analysis was observational and based on self-reported survey data. Additional factors such as dietary intake, socioeconomic status, sleep, and comorbidities were not included in the final model and may influence obesity risk.

---

# Conclusion

This project demonstrates how statistical modeling and epidemiological reasoning can be applied to population health survey data to explore behavioral and demographic factors associated with overweight and obesity.

Beyond model building, the analysis emphasized the importance of interpretation, adjustment for confounding variables, and effective communication of statistical findings through data visualization.
# BRFSS Obesity Analysis

## Forest Plot Visualization

![Forest Plot](final_forest_plot_brfss.png)

This forest plot displays adjusted odds ratios from a logistic regression model examining factors associated with overweight and obesity using BRFSS public health data.
