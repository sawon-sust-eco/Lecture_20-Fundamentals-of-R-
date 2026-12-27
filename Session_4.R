# install tidyverse ecosystem
install.packages("tidyverse")


# Load packages in Rstudio
library(tidyverse)

# install dplyr
install.packages("dplyr")
library(dplyr)

#import data
data <- read.csv("data/raw/r_practice_students.csv")
data <- read.csv("data/raw/r_practice_students.csv")
View(data)

#data exploration
#1. display first few columns
head(data)
head(data, 20)

#2. display last few columns
tail(data)
tail(data, 20)

#3. sampling
sample_data <- sample_n(data, 30)
sample_frac <- sample_frac(data, .20)

#4. data structure
glimpse(data)

# 5. access column
data$gender

# 6. if categorical in char, then it converts into factor
data$gender <- as.factor(data$gender)
data$private_tuition <- as.factor(data$private_tuition)

# 7. summary
summary(data)


#Data manipulation
#1. desired column selection
#select single column using column name 
select(data, study_hours_per_day)

#select multiple column using column name 
select(data, gender, private_tuition)

#select single column using column number
select(data, 1)

#select multiple column using column number
select(data, 1,3,5)
select(data, c(1,3,5))

#select column using range
select(data, 1:4)

#select data starts_with() function
select(data, starts_with("s"))
select(data, ends_with("t"))

names(data)

#2. filtering rows (<, >, >=,<=, ==, AND, Or)
study_hours_per_day_greater_than_3 <- filter(data, study_hours_per_day>3)

study_hours_per_day_less_than_3 <- filter(data, study_hours_per_day<3)
private_tuition <- filter(data, private_tuition =="Yes")
p_t_and_s_h <- filter(data, study_hours_per_day>3 & private_tuition=="Yes")
p_t_and_s_h <- filter(data, study_hours_per_day>3 | private_tuition=="Yes")


#3. Create New variable 
data <- mutate(data, exam_grade= ifelse(exam_score>80, "Best Result", "Good Result" ))



#4. rename column 
data <- rename(data, tuition=private_tuition)

#select and filter
#1. select column from data (student_id, tuition, exam_score)
#2. create new data variable "selected_data"
#3. filter on "selected_data"


selected_data <- select(data, student_id, tuition, exam_score)
filter(selected_data, tuition== "Yes")

filter(selected_data, exam_score>80)


#pipe operator (CLT+SHIFT+M)
data |> 
  select(student_id, tuition, exam_score) |> 
  filter(exam_score>80)
  
#grouping and summarise data 
data |> 
  group_by(gender) |> 
  summarise(mean_score = mean(exam_score), sd_score=sd(exam_score))
  

  


#summary of today's session
#1. select
#2. filter
#3. mutate
#4. rename
#5. group_by
#6. summarise

  
  
  
  