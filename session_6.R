#Install packages 
install.packages("tidyverse")
install.packages("gtsummary")
install.packages("gt")

#load required packages
library(tidyverse)
library(gtsummary)
library(gt)

#load the data 
raw_data <- read.csv("data/raw/r_practice_students.csv")

#check the data structure
glimpse(raw_data)

#Convert char to factor (because these are categorical variables)
raw_data$gender <- as.factor(raw_data$gender)
raw_data$private_tuition <- as.factor(raw_data$private_tuition)

summary(raw_data)

#Check missing values
is.na(raw_data)
sum(is.na(raw_data))
colSums(is.na(raw_data))

#IF there is any missing values then impute missing values with mean/median
clean_data <- raw_data |> 
  mutate(attendance_percent=ifelse(
    is.na(attendance_percent),
    mean(attendance_percent, na.rm = TRUE), 
    attendance_percent
  ))

#check missing values
colSums(is.na(clean_data))

#duplicated rows
duplicated(clean_data)
sum(duplicated(clean_data))

#export the clean data
write.csv(clean_data, "data/processed/practice_data_clean.csv")

#import data
data <- read.csv("data/processed/practice_data_clean.csv", row.names = NULL)
data <- read.csv("data/processed/practice_data_clean.csv") %>%
  select(-X)
names(data)
head(data)
view(data)

#statistical Summary
# 1. numeric summary
# two types     
# 1. numeric variable
# center (mean, median, mode)
# dispersion/variation(sd, var)
# center +/- variation

# min 
min(data$parent_monthly_income_bdt)
#max
max(data$parent_monthly_income_bdt)

#range 
max(data$parent_monthly_income_bdt) - min(data$parent_monthly_income_bdt)

#mean
mean(data$parent_monthly_income_bdt)
#standard deviation (sd)
sd(data$parent_monthly_income_bdt)

#Statistical Presentation: Mean (SD)
#Mean = where the observation are centered.
#Sd = how much the observation vary around the center



#median
median(data$parent_monthly_income_bdt)

#quantile (25% = Q1)
#About 25% of observations (sample) have an "Your variable" <=value

quantile(data$parent_monthly_income_bdt, .25)
#Interpretation 1: About 25% of observation have monthly income <= 37919.5 
#Interpretation 1: About 75% of observation have monthly income >= 37919.5 

#quantile (50% = Q2)
#About 50% of observations (sample) have an "Your variable" <=value

quantile(data$parent_monthly_income_bdt, .5)
#Interpretation 1: About 50% of observation have monthly income <= 61594.5 
#Interpretation 1: About 50% of observation have monthly income >= 61594.5 

#quantile (75% = Q3)
#About 75% of observations (sample) have an "Your variable" <=value

quantile(data$parent_monthly_income_bdt, .75)
#Interpretation 1: About 75% of observation have monthly income <= 85951 
#Interpretation 1: About 25% of observation have monthly income >= 85951

# statistic ~ Interpretation
# If quantile(variable, 0.25) ~ 25% <= Q1
# If quantile(variable, 0.5) ~ 50% <= Q2
# If quantile(variable, 0.75) ~ 75% <= Q3


#calculate Inter Quartile Range IQR = Q3-Q1
quantile(data$parent_monthly_income_bdt, .75) - quantile(data$parent_monthly_income_bdt, .25)

#Statistical Presentation: Median (IQR) 
#Median = tells you the center 
#IQR = tells you where the middle 50% of observations lie

#impact of outliers 
#vector of ages
#Mean sensitive to outlier
ages <- c(11, 22, 14,15, 19)
mean(ages)

ages2 <- c(11, 22, 14,15, 19, 120)
mean(ages2)
 
#Median is not sensitive to outliers (because it is based on the positions)
ages <- c(11, 22, 14,15, 19)
median(ages)

ages2 <- c(11, 22, 14,15, 19, 120)
median(ages2)

# Range is sensitive to outliers
max(ages) - min(ages)
max(ages2) - min(ages2)

# IQR is not sensitive to outliers (it based on positions and tells us how far the data is)
quantile(ages, .75) - quantile(ages, .25)
quantile(ages2, .75) - quantile(ages2, .25)


# In summary Numeric Analysis
# 1. Min, max, range
# 2. Mean, sd
# 3. median, IQR
# 4. fivenum summary: min, Q1, Q2, Q3, max
fivenum(data$parent_monthly_income_bdt)

#2. categorical summary  
#1. frequency (counts)
table(data$gender)

#2. percentage (%)
prop.table(table(data$gender))
prop.table(table(data$gender))*100

table(data$gender, data$private_tuition)
prop.table(table(data$gender, data$private_tuition))
prop.table(table(data$gender, data$private_tuition))*100


#Create table
# Table 1. Descriptive statistics
data |> 
  select(1:7) |> 
  tbl_summary() |> 
  as_gt() |> 
  gtsave("results/tables/Table1.docx")


# 2. Graphical summary (data visualization)

# Numerical Summary 
