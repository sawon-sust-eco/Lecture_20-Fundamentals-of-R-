#Install required packagess
install.packages("easystats")
install.packages("report")

#load the packages
library(tidyverse)
library(easystats)
library(report)
library(gtsummary)
library(gt)
#export the data 
data <- read.csv("data/processed/practice_data_clean.csv")
head(data)

#linear Regression 
#y(dependent) = mx(independent) + c
#linear model-lm(y ~ x)
#lm(exam_score ~ study_hour_per_day)

uv_lm <- lm(exam_score ~ study_hours_per_day, data = data)
uv_lm1 <- lm(exam_score ~ private_tuition, data = data)

#Report
report(uv_lm) |> 
  summary()

#built-in data
iris

#try for built-in data
uv_model <- lm(Sepal.Length ~ Species, data = iris)
report(model)

# multivariate LM
# y= m1x1+m2x2+m3x3+.........+c
mv_model1 <- lm(exam_score ~ study_hours_per_day+attendance_percent+parent_monthly_income_bdt+private_tuition, data = data)
mv_model1

#report
report(mv_model1) |> 
  summary()
#read diabetes data
dib_data <- read.csv("data/raw/pima-indians-diabetes.csv")

#data str
glimpse(dib_data)
dib_data$Diabates <- as.factor(dib_data$Diabates)


#uv logistic Regression

uv_logreg <- glm(Diabates ~ Blood_Pressure, data = dib_data, family = "binomial")
report(uv_logreg) |> 
  summary()

# MV Logistic Regression
mv_logreg <- glm(Diabates ~ Blood_Pressure + Glocuse + Tricep + Insuline + BMI + DPF + age, data = dib_data, family = 'binomial')
report(mv_logreg)  |> 
  summary(mv_logreg)

mv_logreg |> 
  tbl_regression(exponentiate = T) |> 
  bold_p(t = 0.05) |> 
  as_gt() |> 
  gtsave("results/tables/mv_logrg.docx")
