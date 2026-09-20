#Diamond Pricing Analytics
#Business Insights and Recommendations

library(readr)

#Load the original dataset
diamonds <- read_csv("../data/diamonds.csv")

#Remove unnecessary index column 
diamonds <- diamonds[, -1]

#Remove duplicate records
diamonds <- diamonds[!duplicated(diamonds), ]

#Remove records with invalid zero dimensions
diamonds <- diamonds[
  diamonds$x > 0 &
  diamonds$y > 0 &
  diamonds$z > 0,
]

#Remove clearly anomalous dimension values identified during data cleaning 
diamonds <- diamonds[
  diamonds$y < 20 &
  diamonds$z < 20,
]

#Check final dataset
dim(diamonds)


#Step 1: Final Price Statistics
mean(diamonds$price)
median(diamonds$price)
sd(diamonds$price)
min(diamonds$price)
max(diamonds$price)


#Step 2: Relationship Between Carat and Price
cor(diamonds$carat, diamonds$price)


#Step 3: Average Price by Cut
aggregate(price ~ cut, data = diamonds, FUN = mean)


#Step 4: Average Price by Color
aggregate(price ~ color, data = diamonds, FUN = mean)


#Step 5: Average Price by Clarity
aggregate(price ~ clarity, data = diamonds, FUN = mean)


#Step 6: Multiple Regression Model
model_full <- lm(
  price ~ carat + cut + color + clarity + depth + table + x + y + z,
  data = diamonds
)
summary(model_full)


#Step 7: Business Recommendations

#Recommendation 1: Consider carat as a major pricing factor
#Carat has a very strong positive association with diamond price.
#Retailers should consider carat as an important input when developing
#pricing strategies and evaluating comparable diamonds.

#Recommendation 2: Use multiple diamond characteristics when evaluating price
#The multiple regression model explains approximately 92.1% of price variation
#in this dataset, suggesting that price analysis should consider several
#diamond characteristics rather than relying on carat alone.

#Recommendation 3: Avoid pricing decisions based on simple group averages
#Average prices differ across cut, color, and clarity categories.
#However, these differences may reflect differences in other characteristics
#such as carat, so category averages should be interpreted carefully. 

#Recommendation 4: Investigate unusual observations before making pricing decisions
#The analysis identified unusual dimension values during data cleaning. 
#Data-quality checks should therefore be part of the pricing analytics process.

#Recommendation 5: Use predictive analytics as a decision-support tool
#The regression model can provide estimated prices based on multiple
#diamond characteristics, but predictions should be treated as decision
#support rather than as an automatic pricing rule. 

