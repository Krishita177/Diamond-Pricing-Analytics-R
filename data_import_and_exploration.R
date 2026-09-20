#Diamond Pricing Analytics
#Step 1: Data Import and Initial Exploration

#Load required package
library(readr)

#Import the diamonds dataset
diamonds <- read_csv("../data/diamonds.csv")

#Check number of rows and columns
dim(diamonds)

#Check column names
names(diamonds)

#Chcek the structure of the dataset
str(diamonds)

#View the first six rows
head(diamonds)

#Check for missing values
colSums(is.na(diamonds))

#Check for duplicate rows
sum(duplicated(diamonds))

#Summary statistics for numeric variables
summary(diamonds)
