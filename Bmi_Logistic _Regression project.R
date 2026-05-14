# Install packages 
library(haven)
# install the file
brfss <- read_xpt(file.choose())

dim(brfss)
names(brfss)[1:30]

# Chcek the variables 
names(brfss)[grepl("BMI|EXER|AGE|SEX|SMOK", names(brfss))]

# To check the BMI variable for this analysis
table(brfss$'_BMI5', useNA = "ifany")
table(brfss$'_BMI5CAT', useNA = "ifany")
table(brfss$'_RFBMI5', useNA = "ifany")

#Install tidyverse 
library(tidyverse)
library(dplyr)

# Remove 9 number which is unknown data 
brfss_clean <- brfss %>%
  filter(`_RFBMI5` != 9)

table(brfss_clean$`_RFBMI5`)

# Chcek the age variable 
table(brfss$`DIABAGE4`, useNA = "ifany")
table(brfss$`CNCRAGE`, useNA = "ifany")
table(brfss$`CAGEG`, useNA = "ifany")
table(brfss$`_AGE65YR`, useNA = "ifany")
table(brfss$`_AGEG5YR`, useNA = "ifany")
table(brfss$`_AGE80`, useNA = "ifany")
table(brfss$`_AGE_G`, useNA = "ifany")

# keep the _AGEG5YR variable age 

# Now for exercise variable 
table(brfss$`EXERANY2`, useNA = "ifany")
table(brfss$`EXEROFT1`, useNA = "ifany")
table(brfss$`EXERHMM1`, useNA = "ifany")
table(brfss$`EXEROFT2`, useNA = "ifany")
table(brfss$`EXERHMM2`, useNA = "ifany")
table(brfss$`ARTHEXER`, useNA = "ifany")

# Create analysis ready dataset 
brfss_analysis <- brfss

# REmove obesity missing 
brfss_analysis <- brfss_analysis %>%
  filter(`_RFBMI5` != 9)

#Remove exercise missing 
brfss_analysis <- brfss_analysis %>%
  filter(`EXERANY2` != 7,
         `EXERANY2` != 9)

# Remove 14 grom age which has missing data 
brfss_analysis <- brfss_analysis %>%
  filter(`_AGEG5YR` != 14)

# Check all the cleaned dataset
table(brfss_analysis$`_RFBMI5`)
table(brfss_analysis$`EXERANY2`)
table(brfss_analysis$`_AGEG5YR`)

# Take the sex variable 
table(brfss$`LANDSEX2`, useNA = "ifany")
table(brfss$`CELLSEX2`, useNA = "ifany")
table(brfss$`SEXVAR`, useNA = "ifany")
table(brfss$`BIRTHSEX`, useNA = "ifany")
table(brfss$`ACEHVSEX`, useNA = "ifany")
table(brfss$`_SEX`, useNA = "ifany")

# smoking variable
table(brfss$`SMOKE100`, useNA = "ifany")
table(brfss$`SMOKDAY2`, useNA = "ifany")
table(brfss$`MARJSMOK`, useNA = "ifany")
table(brfss$`_SMOKER3`, useNA = "ifany")
table(brfss$`_RFSMOK3`, useNA = "ifany")

# Use SEXVAR FOR SEX 
# Now smoking variable 
brfss_analysis <- brfss_analysis %>%
  filter(`_RFSMOK3` != 9)

table(brfss_analysis$`_RFSMOK3`)

# What each variable means 
# _RFSMOK3 <- 1- No, 2- yes 
# SEXVAR <- 1- male, 2- female
# _RFBMI5- Adults who have a body mass index greater than 25.00 (Overweight or Obese)
# 1- no ,2 - yes 
# EXERANY2 <- 1- yes, 2- no

# Recode smoking variable 
brfss_analysis <- brfss_analysis %>%
  mutate(smoker = ifelse(`_RFSMOK3` == 2,
                         "Yes",
                         "No"))

table(brfss_analysis$smoker)

# Recode gender variable 
brfss_analysis<- brfss_analysis %>% mutate(sex = ifelse(SEXVAR == 2,
                                                        "Female",
                                                        "Male"))
table(brfss_analysis$sex)

# Sort the variable age 
brfss_analysis <- brfss_analysis %>%
  mutate(age_group = case_when(
    `_AGEG5YR` >= 1 & `_AGEG5YR` <= 4 ~ "Young Adult",
    `_AGEG5YR` >= 5 & `_AGEG5YR` <= 8 ~ "Middle Age",
    `_AGEG5YR` >= 9 & `_AGEG5YR` <= 13 ~ "Older Adult"
  ))


table(brfss_analysis$age_group)

# sort the ohysical activity variable 
brfss_analysis <- brfss_analysis %>%
  mutate(physical_activity = ifelse(`EXERANY2` == 1,
                                    "Active",
                                    "Inactive"))

table(brfss_analysis$physical_activity)

# sort bmi variable 
brfss_analysis <- brfss_analysis %>%
  mutate(weight_status = ifelse(`_RFBMI5` == 1,
                                    "Healthy Weight",
                                    "Overweight/Obese"))
table(brfss_analysis$weight_status)

# For cross tabulation table 
table(brfss_analysis$physical_activity,
      brfss_analysis$weight_status)

prop.table(table(brfss_analysis$physical_activity,
                 brfss_analysis$weight_status),
           1
)

# Chi-square test 
chisq.test(table(brfss_analysis$physical_activity,
                 brfss_analysis$weight_status)
           )
# plot the graph 

library(ggplot2)

ggplot(brfss_analysis,
       aes(x = physical_activity,
           fill = weight_status)) +
  geom_bar(position = "fill") +
  labs(
    title = "Weight Status by Physical Activity",
    x = "Physical Activity",
    y = "Proportion",
    fill = "Weight status"
  )

# Logistic regression
model1 <- glm(weight_status ~ physical_activity, data = brfss_analysis,
    family = binomial)

# Convert weight_status outcome into factor variable 
brfss_analysis$weight_status <- as.factor(
  brfss_analysis$weight_status
)
#Crude model
model1 <- glm(weight_status ~ physical_activity,
              data = brfss_analysis,
              family = binomial
              )
summary(model1)
exp(coef(model1))

# Add confounding factors to the model
model2 <- glm(weight_status ~ physical_activity +
                age_group +
                sex +
                smoker,
              data = brfss_analysis,
              family = binomial)

summary(model2)

exp(coef(model2))  

# library ggplot2
library(ggplot2)
# Weight status by physical Activity
ggplot(brfss_analysis,
       aes(x = physical_activity,
           fill = weight_status)) +
  geom_bar(position = "fill") +
  labs(
    title = "Weightb status by physical activity",
    x = "Physical Activity",
    y = "Proportion",
    fill = "Weight Status"
  ) +
  theme_minimal()
  
# Weight status by Age group 
ggplot(brfss_analysis,
       aes(x = age_group,
           fill = weight_status)) +
  geom_bar(position = "fill") +
  labs(
    title = "Weight Status by Age Group",
    x = "Age Group",
    y = "Proportion",
    fill = "Weight Status"
  ) +
  theme_minimal()

# Weight status by Sex
ggplot(brfss_analysis,
       aes(x = sex,
           fill = weight_status)) +
  geom_bar(position = "fill") +
  labs(
    title = "Weight Status by Sex",
    x = "Sex",
    y = "Proportion",
    fill = "Weight Status"
  ) +
  theme_minimal()

# Smoking and weight status 
ggplot(brfss_analysis,
       aes(x = smoker,
           fill = weight_status)) +
  geom_bar(position = "fill") +
  labs(
    title = "Weight Status by Smoking Status",
    x = "Smoking Status",
    y = "Proportion",
    fill = "Weight Status"
  ) +
  theme_minimal()


ggplot(brfss_analysis,
       aes(x = physical_activity,
           fill = weight_status)) +
  geom_bar(position = "fill") +
  scale_y_continuous(labels = scales::percent) +
  labs(
    title = "Weight Status by Physical Activity",
    x = "Physical Activity",
    y = "Percentage",
    fill = "Weight Status"
  ) +
  theme_minimal()

library(ggplot2)
library(dplyr)
library(scales)

physical_activity_plot <- ggplot(brfss_analysis,
                                 aes(x = physical_activity,
                                     fill = weight_status)) +
  geom_bar(position = "fill",
           width = 0.7) +
  scale_y_continuous(labels = percent_format()) +
  labs(
    title = "Weight Status by Physical Activity",
    subtitle = "BRFSS Population Health Analysis",
    x = "Physical Activity Status",
    y = "Percentage",
    fill = "Weight Status",
    caption = "Source: BRFSS"
  ) +
  theme_minimal(base_size = 15) +
  theme(
    plot.title = element_text(face = "bold", size = 20),
    plot.subtitle = element_text(size = 13),
    axis.title = element_text(face = "bold"),
    legend.title = element_text(face = "bold"),
    panel.grid.minor = element_blank()
  ) 
physical_activity_plot



age_plot <- ggplot(brfss_analysis,
                   aes(x = age_group,
                       fill = weight_status)) +
  geom_bar(position = "fill",
           width = 0.7) +
  scale_y_continuous(labels = percent_format()) +
  labs(
    title = "Weight Status Across Age Groups",
    subtitle = "BRFSS Population Health Analysis",
    x = "Age Group",
    y = "Percentage",
    fill = "Weight Status",
    caption = "Source: BRFSS"
  ) +
  theme_minimal(base_size = 15) +
  theme(
    plot.title = element_text(face = "bold", size = 20),
    plot.subtitle = element_text(size = 13),
    axis.title = element_text(face = "bold"),
    legend.title = element_text(face = "bold"),
    panel.grid.minor = element_blank()
  )
age_plot


intstall.packages("broom")
age_plot <- ggplot(brfss_analysis,
       aes(x = age_group,
           fill = weight_status)) +
  geom_bar(position = "fill",
           width = 0.7) +
  scale_y_continuous(labels = percent_format()) +
  labs(
    title = "Weight Status Across Age Groups",
    subtitle = "BRFSS Population Health Analysis",
    x = "Age Group",
    y = "Percentage",
    fill = "Weight Status",
    caption = "Source: BRFSS"
  ) +
  theme_minimal(base_size = 15) +
  theme(
    plot.title = element_text(face = "bold", size = 20),
    plot.subtitle = element_text(size = 13),
    axis.title = element_text(face = "bold"),
    legend.title = element_text(face = "bold"),
    panel.grid.minor = element_blank()
  )

install.packages("broom")

library(broom)
library(ggplot2)

# Extract odds ratio
forest_data <- tidy(model2,
                    exponentiate = TRUE,
                    conf.int = TRUE)

forest_data

# Remove intercept
forest_data <- forest_data[-1,]

# Create forest plot
ggplot(forest_data,
       aes(x = estimate,
           y = term)) +
  
  geom_point(size = 3) +
  
  geom_errorbarh(aes(xmin = conf.low,
                     xmax = conf.high),
                 height = 0.2) +
  
  geom_vline(xintercept = 1,
             linetype = "dashed",
             color = "red") +
  
  labs(
    title = "Factors Associated with Overweight/Obesity",
    x = "Odds Ratio (95% CI)",
    y = ""
  ) +
  
  theme_minimal(base_size = 14)



library(ggplot2)

forest_data$term <- c(
  "Young Adult",
  "Older Adult",
  "Physically Inactive",
  "Male",
  "Smoker"
)

ggplot(forest_data,
       aes(x = estimate,
           y = term)) +
  
  geom_point(size = 4,
             color = "#1B4965") +
  
  geom_errorbarh(aes(xmin = conf.low,
                     xmax = conf.high),
                 height = 0.2,
                 linewidth = 1,
                 color = "#1B4965") +
  
  geom_vline(xintercept = 1,
             linetype = "dashed",
             color = "red",
             linewidth = 1) +
  
  labs(
    title = "Factors Associated with Overweight/Obesity",
    subtitle = "Adjusted Odds Ratios from Logistic Regression Model",
    x = "Odds Ratio (95% Confidence Interval)",
    y = NULL,
    caption = "Source: BRFSS Public Health Data"
  ) +
  
  theme_minimal(base_size = 15) +
  
  theme(
    plot.title = element_text(face = "bold",
                              size = 20),
    
    plot.subtitle = element_text(size = 13),
    
    axis.title.x = element_text(face = "bold"),
    
    panel.grid.minor = element_blank()
  )

# Export it
ggsave("forest_plot.png",
       width = 10,
       height = 6,
       dpi = 300)

# The final version 

# Create odds ratio table with 95% CI
forest_data <- tidy(model2,
                    exponentiate = TRUE,
                    conf.int = TRUE) %>%
  filter(term != "(Intercept)") %>%
  mutate(
    term = recode(term,
                  "physical_activityInactive" = "Inactive vs Active",
                  "age_groupYoung Adult" = "Young Adult vs Middle Age",
                  "age_groupOlder Adult" = "Older Adult vs Middle Age",
                  "sexMale" = "Male vs Female",
                  "smokerYes" = "Smoker vs Non-Smoker"),
    
    term = factor(term,
                  levels = c("Smoker vs Non-Smoker",
                             "Male vs Female",
                             "Inactive vs Active",
                             "Older Adult vs Middle Age",
                             "Young Adult vs Middle Age"))
  )

# Final forest plot
forest_plot <- ggplot(forest_data,
                      aes(x = estimate,
                          y = term)) +
  
  geom_point(size = 4,
             color = "#1B4965") +
  
  geom_errorbarh(aes(xmin = conf.low,
                     xmax = conf.high),
                 height = 0.20,
                 linewidth = 1,
                 color = "#1B4965") +
  
  geom_vline(xintercept = 1,
             linetype = "dashed",
             color = "#B22222",
             linewidth = 1) +
  
  labs(
    title = "Factors Associated with Overweight/Obesity",
    subtitle = "Adjusted Odds Ratios from Logistic Regression Model",
    x = "Odds Ratio (95% Confidence Interval)",
    y = NULL,
    caption = "Source: BRFSS | Model adjusted for physical activity, age group, sex, and smoking status"
  ) +
  
  theme_minimal(base_size = 15) +
  
  theme(
    plot.title = element_text(face = "bold", size = 20),
    plot.subtitle = element_text(size = 13),
    axis.title.x = element_text(face = "bold"),
    axis.text.y = element_text(size = 12),
    panel.grid.minor = element_blank(),
    plot.caption = element_text(size = 10)
  )

forest_plot

# Save high-resolution image
ggsave("final_forest_plot_brfss.png",
       plot = forest_plot,
       width = 10,
       height = 6,
       dpi = 300)

