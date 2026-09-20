#Diamond Pricing Analytics
#Step 2: Data Cleaning

#Load required package
library(readr)

#Import the diamonds dataset
diamonds <- read_csv("../data/diamonds.csv")

#Remove unnecessary index column
diamonds <- diamonds[, -1]

#Check column name again
names(diamonds)

#Check for duplicate rows after removing index column
sum(duplicated(diamonds))

#Remove duplicate rows
diamonds <- diamonds[!duplicated(diamonds), ]

#Check the new number of rows
dim(diamonds)

#Confirm that duplicates are removed
sum(duplicated(diamonds))

#Check for missing values
colSums(is.na(diamonds))

#Count diamonds with zero dimensions
sum(diamonds$x == 0 | diamonds$y == 0 | diamonds$z == 0)

#View diamonds with zero dimensions
diamonds[diamonds$x == 0 | diamonds$y == 0 | diamonds$z == 0, ]

#Remove records with zero diamond dimensions
diamonds <- diamonds[diamonds$x > 0 & diamonds$y >0 & diamonds$z >0, ]

#Check the new number of rows
dim(diamonds)

#Confirm there are no zero dimensions remaining 
sum(diamonds$x == 0 | diamonds$y == 0 | diamonds$z == 0)

#Check for suspiciously large dimension vales
diamonds[diamonds$y == max(diamonds$y), ]
diamonds[diamonds$z == max(diamonds$z), ]

#Remove clearly anomalous dimension values identofied during data cleaning
diamonds <- diamonds[
  diamonds$y < 20 &
  diamonds$z <20,
]

#Check final number of rows and columns
dim(diamonds)

#Final duplicate check
sum(duplicated(diamonds))

#Final missing-value check
colSums(is.na(diamonds))
