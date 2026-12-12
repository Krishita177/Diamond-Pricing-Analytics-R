# Diamond Pricing Analytics
# Step 3: Exploratory Data Analysis

source("00_load_and_clean.R")
library(ggplot2)

# Price summary statistics
print(summary(diamonds$price))
print(sd(diamonds$price))

# Correlation between carat and price
print(cor(diamonds$carat, diamonds$price))

# Counts by category
print(table(diamonds$cut))
print(table(diamonds$color))
print(table(diamonds$clarity))

# Average price and average carat by category
# (higher grades are often smaller, which explains their lower average prices)
print(aggregate(cbind(price, carat) ~ cut, data = diamonds, FUN = mean))
print(aggregate(cbind(price, carat) ~ color, data = diamonds, FUN = mean))
print(aggregate(cbind(price, carat) ~ clarity, data = diamonds, FUN = mean))
