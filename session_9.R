#load the packages
library(tidyverse)
library(gtsummary)
library(gt)
library(easystats)


#Linear Regression
#import the data
qol_data <- read.csv("data/raw/Thalassemia_QOL.csv")
view(qol_data)

#effect of single variable on outcome
lm_model <- lm(Total_SF_Score ~ Economic_Class, data = qol_data)
report(lm_model) |> 
  summary()

glimpse(qol_data)

#tbl_uvregression
qol_data |> 
  select(1:8, Total_SF_Score) |> 
  tbl_uvregression(y= Total_SF_Score, method = lm) |> 
  bold_p(t = 0.05) |>   #significance level 
  as_gt() |> 
  gtsave("results/tables/qol_uv_table.docx")
  
#effect of multiple variables on outcome
mv_lm <- lm(Total_SF_Score ~ Economic_Class + Age_of_Participants + Gender + Marital_Status + Type_of_Family + Level_of_Education + Occupational_Status + Area_of_Residence, data = qol_data)
  tbl_regression(mv_lm) |> 
  bold_p( t = 0.05) |> 
  as_gt() |> 
  gtsave("results/tables/qol_mv_table,.docx")
  
  

#Logistic Regression
#import the data
diab_data <- read.csv("data/raw/pima-indians-diabetes.csv")
glimpse(diab_data)
diab_data$Diabates <- as.factor(diab_data$Diabates)

#effect of single variable on outcome
logreg_model <- glm(Diabates ~ Blood_Pressure, data = diab_data, family = "binomial")
report(logreg_model) |> 
    summary()

#tbl_uvregression
diab_data |> 
  tbl_uvregression(
    method = glm,
    y = Diabates, 
    include = c(age, Blood_Pressure, Glocuse, pregnencg.y, Tricep, Insuline, BMI, DPF),
    method.args = list(family = binomial),
    exponentiate = TRUE,
    pvalue_fun = label_style_pvalue(digits = 2)
  ) |> 
  bold_p(t = 0.05) |> 
  as_gt() |> 
  gtsave("results/tables/diab_uv_logreg_table.docx")


# Multiple Logistic Regression Model

logit_model <- glm(
  Diabates ~ pregnencg.y + Glocuse + Blood_Pressure +
    Tricep + Insuline + BMI + DPF + age,
  data = diab_data,
  family = binomial(link = "logit")
)
report(logit_model) |> 
  summary()

#tbl_regression
logit_model |> 
  tbl_regression(exponentiate = TRUE) |> 
  bold_p(t = 0.05) |> 
  as_gt() |> 
  gtsave("results/tables/diab_mv_logreg_table.docx")


#poison regression
dengue_data <- read.csv("data/raw/dengue-dataset.csv")
view(dengue_data)


#effect of single variable on outcome
# Estimate GLM model

glm_dengue_model <- glm(
  chuva ~ temperatura.media,
  data = dengue_data,
  family = gaussian(link = "identity")
)

report(glm_dengue_model) |> 
  Summary()


#UV_Poisson regression 
dengue_data |>
  select(
    casos.confirmados,
    chuva,
    temperatura.media,
    temperatura.mininima,
    temperatura.maxima
  ) |>
  tbl_uvregression(
    y = casos.confirmados,
    method = glm,
    method.args = list(
      family = poisson(link = "log")
    ),
    exponentiate = TRUE
  ) |> 
  bold_p( t = 0.05) |> 
  as_gt() |> 
  gtsave("results/tables/diab_uv_poisson_table.docx")


# Multiple Poisson Regression

mv_glm <- glm(
  casos.confirmados ~ chuva +
    temperatura.media +
    temperatura.mininima +
    temperatura.maxima,
  data = dengue_data,
  family = poisson(link = "log")
)

mv_glm |>
  tbl_regression() |>
  bold_p(t = 0.05) |>
  as_gt() |>
  gtsave("results/tables/diab_mv_poisson_table.docx")



#merge tables
#import the data
qol_data <- read.csv("data/raw/Thalassemia_QOL.csv")
view(qol_data)

#effect of single variable on outcome
lm_model <- lm(Total_SF_Score ~ Economic_Class, data = qol_data)
report(lm_model) |> 
  summary()

glimpse(qol_data)

#tbl_uvregression
tbl1 <- qol_data |> 
  select(1:8, Total_SF_Score) |> 
  tbl_uvregression(y= Total_SF_Score, method = lm) |> 
  bold_p(t = 0.05)

tbl1

#effect of multiple variables on outcome
mv_lm <- lm(Total_SF_Score ~ Economic_Class + Age_of_Participants + Gender + Marital_Status + Type_of_Family + Level_of_Education + Occupational_Status + Area_of_Residence, data = qol_data)

tbl2 <- mv_lm |> 
  tbl_regression() |> 
  bold_p( t = 0.05)  
tbl2

#merge table
?tbl_merge

tbl_merge(tbls = list(tbl1, tbl2),
          tab_spanner = c("**Univariate**", "**Multivariate**")) |> 
  as_gt() |> 
  gtsave("results/tables/merged_tables.docx")
  
