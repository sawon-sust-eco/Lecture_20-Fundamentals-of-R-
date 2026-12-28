# summary of this session 
# 1. missing value handling
# 2. col and row binding
# 3. data layout transform(wide  to long and long to wide)
# 4. left join


#load package
library(tidyverse)

#check built-in data set
data()
CO2
BOD

#load built-in data set
data("airquality")

#view first 6 rows
head(airquality)

#view last 6 rows
tail(airquality)

#Dataset dimensions
dim(airquality)

#column names
names(airquality)

#data structure
glimpse(airquality)

#Summary statistics
summary(airquality)


#problem with missing values
mean(airquality$Temp)
mean(airquality$Ozone)



#How to deal with missing values
#1. remove missing values
mean(airquality$Ozone, na.rm = T)
median(airquality$Ozone, na.rm = T)

#find missing values(if NA=TRUE, if not = FALSE)
is.na(airquality)

#count total missing values
sum(is.na(airquality))

#find missing values per column
colSums(is.na(airquality))

#find rows with no missing values
airquality[complete.cases(airquality),]

#find rows with missing values
airquality[!complete.cases(airquality),]

#find rows number with no missing values by using which() function 
which(complete.cases(airquality)) 

#find rows number with missing values by using which() function
which(!complete.cases(airquality))

#remove rows containing NA
airquality_clean <- na.omit(airquality)
sum(is.na(airquality_clean))

#imputation
#1. if numeric variables (filling missing values with center(mean/median))
airquality_clean2 <- airquality |> 
  mutate(Ozone=ifelse(
    is.na(Ozone), 
    mean(Ozone, na.rm=T), Ozone
  )) |> 
  mutate(Solar.R=ifelse(
    is.na(Solar.R), 
    mean(Solar.R, na.rm=T),
    Solar.R
  ))
mean(airquality_clean2$Ozone)
colSums(is.na(airquality_clean2))

#export
write.csv(airquality_clean2, "data/processed/airquality_clean2.csv", row.names = FALSE)
#import
data <- read.csv("data/processed/airquality_clean2.csv")

#create data-frame
df1 <- data.frame(
  ID = 1:3,
  name =c("A", "B", "C")
)

df2 <- data.frame(
  Age =c(20,21, 35),
  score=c(80,83,59)
)


#How to combine rows and columns
#cbing- column bind- combine by column (row must be similar)
cbind(df1, df2) #came from built-in fn of R
bind_cols(df1, df2) #came from tidyverse

#rbing- rows bind- combine by rows (column must be similar)

df3 <- data.frame(
  ID = 1:3,
  Name = c("A", "B", "C")
)

df4 <- data.frame(
  ID = 4:6,
  Name = c("D", "E", "F")
)

rbind(df3, df4) #came from built-in fn of R
bind_rows(df3, df4) #came from tidyverse

#wide data
#this is wide  format becaue week1, week2 and week3 are different columns
wide_df <- data.frame(
  ID = c(1,2,3), 
  Name = c("A", "B","C"),
  week1 = c(10,20,30),
  Week2 = c(15,25,35),
  week3 = c(20,30,40)
)

#covert wide to long data
long_df <- wide_df |> 
  pivot_longer(
    cols = 3:5, 
    names_to = "Week",
    values_to = "Value"
  )

#convert long data to wide data
long_df |> 
  pivot_wider(
    names_from = "Week",
    values_from = "Value"
  )

#merge data
df1 <- data.frame(
  ID = c(1,2,3,4),
  Name = c("A", "B", "C", "D")
)

df2 <- data.frame(
  ID = c(1,2,3,5),
  Age = c(20,25,30,35)
)

#left_join()keeps all observations from the first data frame

#if the columnn name is the same
df1 |> 
  left_join(
    df2, by ="ID"
  )
# ID 1 -matched
# ID 2 -mathced
# ID 3 -mathced
# ID 4 -no mathced- NA


#if the columnn name is not the same
df1 <- data.frame(
  ID = c(1,2,3,4),
  Name = c("A", "B", "C", "D")
)

df2 <- data.frame(
  ID2 = c(1,2,3,5),
  Age = c(20,25,30,35)
)

df1 |> 
  left_join(
    df2, by= c("ID"= "ID2")
  )



