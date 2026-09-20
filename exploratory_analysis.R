#Diamond Pricing Analytics
#Step 3: Exploratory Data Analysis

#Laod required package
library(readr)

#Import the diamonds dataset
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

#Remove clearly anomalous dimension values
diamonds <- diamonds[
  diamonds$y < 20 &
  diamonds$z < 20,
]

#Check the final dataset
dim(diamonds)

#Summary statistics for diamond price
mean(diamonds$price)
median(diamonds$price)
sd(diamonds$price)
min(diamonds$price)
max(diamonds$price)

#Calculate the correlation between carat and price
cor(diamonds$carat, diamonds$price)

#Count by cut
table(diamonds$cut)

#Count diamonds by color
table(diamonds$color)

#Count diamonds by clarity
table(diamonds$clarity)

#Average price by cut
tapply(diamonds$price, diamonds$cut, mean)

#Average price by color
tapply(diamonds$price, diamonds$color, mean)

#Average price by clarity
tapply(diamonds$price, diamonds$clarity, mean)

#Load ggplot2 for data visualization
library(ggplot2)

#Visualize the relationship between carat and price
ggplot(diamonds, aes(x = carat, y = price)) +
  geom_point(alpha = 0.2) +
  geom_smooth(method = "lm", se = FALSE) +
  labs(
    title = "Diamond Carat vs. Price",
    x = "Carat",
    y = "Price ($)"
  )

# Visualize diamond price by cut
ggplot(diamonds, aes(x = cut, y = price)) +
  geom_boxplot() +
  labs(
    title = "Diamond Price by Cut",
    x = "Cut",
    y = "Price ($)"
  )  

# Visualize diamond price by color
ggplot(diamonds, aes(x = color, y = price)) +
  geom_boxplot() +
  labs(
    title = "Diamond Price by Color",
    x = "Color",
    y = "Price ($)"
  ) 
 
# Visualize diamond price by clarity
ggplot(diamonds, aes(x = clarity, y = price)) +
  geom_boxplot() +
  labs(
    title = "Diamond Price by Clarity",
    x = "Clarity",
    y = "Price ($)"
  )

# Simple linear regression: price predicted by carat
model_carat <- lm(price ~ carat, data = diamonds)

# View the regression results
summary(model_carat)

# Multiple linear regression: price predicted by multiple diamond characteristics
model_full <- lm(
  price ~ carat + cut + color + clarity + depth + table + x + y + z,
  data = diamonds
)

# View the multiple regression results
summary(model_full)

# Compare the R-squared values of the two models
summary(model_carat)$r.squared
summary(model_full)$r.squared
 
# Compare the two regression models
anova(model_carat, model_full)

  