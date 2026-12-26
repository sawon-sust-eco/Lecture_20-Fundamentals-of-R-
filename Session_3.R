#Conditions
# if number > 0 (condition); (Positive)
# if number < 0 (condition); (Negative)

#if....else condtion (Syntax)
if (condition){
  #decision (if block)
} else (condition) {
  #decision (else block)
}

#example
num <- -12
if (num>0) {print("positive")
} else {print("negative")
    }
i <- 11
if (i %%2==0) {print("even")
  } else {print("odd")
  }

#if..else...if and else condtion (Syntax)
if (condition){
  #decision (if block)
} else (condition) {
  #decision (else block)
}

#example
num <- 0
if (num>0) {
  print("positive")
} else if (num<0) {
  print("negative")
} else {
    print("zero")
  }

# not a global approach 
num2 <- 5 
if (num2>0) {print("positive")}


#Loop/iteration 
#sequence 
#start = 1, end = 20 1 to 20
#colon operator (:)
1:10

#for loop syntax
for (var in seq) {
  #do something (task)
}


for (i in 1:5){
  print("Bangladesh")
}

#print 1-10 (increemnt)
for (i in 1:10){
  print(i)
}


#print 10-1 (decrement)
for (i in 10:1){
  print(i)
}
  

#print only even number 
for (i in 1:10){
  #condition
  if (i%%2==0){
    print(i)
  }
}

#print only odd number 
for (i in 1:10){
  #condition
  if (i%%2==1){
    print(i)
  }
}

#we use vector for creating subset, seq etc. 
# vector creation
# 1D dimensional data vector
# collection ~c() function 

num_vec <- c(12,17,22,25,51) #item
char_vac <- c("male", "female", "male", "male")
class(char_vac)
class(num_vec)

#subset 
num_vec <- c(12,17,22,25,51)
num_vec [3]

#range/seq 
num_vec[2:4]

#sequence / range (vector)
#start : end, gap/step: 1
seq <- 1:20
class(seq)
print(seq)


# seq () function
#seq (start, end, step)
seq(1, 20, 4)

#we use factor only for categorical data
#factor (levels ~ group)
gender <- c("male", "female", "male", "male")

gender <- factor (c("male", "female", "male", "male"))

#matrix 
matrix(1:9)
matrix(1:9, nrow=3)
matrix(1:9, nrow=3, ncol=3)
matrix(1:9, nrow=3, ncol=3, byrow=TRUE)

mat <- matrix(1:9, nrow=3, ncol=3, byrow=TRUE)
dim(mat)

# data frame 
df <- data.frame(
  age= c(22,25,51,50), 
  gender = c("m", "f")
  
)
 
#access column 
df$age
df$gender

# ifelse() function 
ages <- c(18, 24,15,45,21,17,16)
ifelse(ages>18, "adult", "child")







  

