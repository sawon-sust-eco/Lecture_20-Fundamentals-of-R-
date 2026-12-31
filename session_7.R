#Load required packages
library(tidyverse)
library(gtsummary)
library(gt)

#Import data 
data <- read.csv("data/processed/practice_data_clean.csv", row.names = 1)


#Descriptive Summary
#source: https://www.danieldsjoberg.com/gtsummary/articles/tbl_summary.html
data |> 
  tbl_summary(
    type = c("private_tuition") ~ "categorical", 
    statistic = all_continuous() ~ "{mean}±{sd}"
  ) |> 
  as_gt() |> 
  gtsave("results/tables/Table2.docx")

#Difference comparative Table (Numeric ~ Category => Difference)
data |> 
  select(study_hours_per_day, exam_score, private_tuition, parent_monthly_income_bdt, attendance_percent, gender) |> 
  tbl_summary(by = gender) |> 
  as_gt() |> 
  gtsave("results/tables/Table2_Difference.docx")

#Association Comparative Table (Category ~ Category => Association)
data |>
  select(gender, private_tuition) |> 
  tbl_summary(
    by = gender,
    type = list(private_tuition ~ "categorical"),
    statistic = all_categorical() ~ "{n} ({p}%)") |> 
  as_gt() |> 
  gtsave("results/tables/Table3_Association.docx")

#check the statistically significant or not at 5% CI
data |> 
  select(gender, private_tuition, study_hours_per_day, attendance_percent, parent_monthly_income_bdt, exam_score) |> 
  tbl_summary(by = gender) |> 
  add_p() |> 
  bold_p(t=0.05) |> 
  as_gt() |> 
  gtsave("results/tables/Table4_Difference_Significance_Test.docx")


#Significance Test: Association Comparative Table (Category ~ Category => Association)
data |>
  select(gender, private_tuition) |> 
  tbl_summary(
    by = gender,
    type = list(private_tuition ~ "categorical"),
    statistic = all_categorical() ~ "{n} ({p}%)") |> 
  add_p() |> 
  bold_p(t = 0.05) |> 
  as_gt() |> 
  gtsave("results/tables/Table5_Association_Significance_test.docx")
