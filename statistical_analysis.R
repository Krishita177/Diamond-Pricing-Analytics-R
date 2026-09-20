# Diamond Pricing Analytics
# Step 4: Statistical Analysis

# Load required package
library(readr)

# Import the diamonds dataset
diamonds <- read_csv("../data/diamonds.csv")

# Remove unnecessary index column
diamonds <- diamonds[, -1]

# Remove duplicate records
diamonds <- diamonds[!duplicated(diamonds), ]

# Remove records with invalid zero dimensions
diamonds <- diamonds[
  diamonds$x > 0 &
    diamonds$y > 0 &
    diamonds$z > 0,
]

# Remove clearly anomalous dimension values
diamonds <- diamonds[
  diamonds$y < 20 &
    diamonds$z < 20,
]

# Check the final dataset
dim(diamonds)

# Simple linear regression: price predicted by carat
model_carat <- lm(price ~ carat, data = diamonds)

# View the regression results
summary(model_carat)

# Multiple linear regression: price predicted by multiple diamond characteristics
model_full <- lm(
  price ~ carat + cut + color + clarity + depth + table + x + y + z,
  data = diamonds
)

# View the regression results
summary(model_full)

# Compare the R-squared values of the two models
summary(model_carat)$r.squared
summary(model_full)$r.squared

# Compare the two regression models statistically
anova(model_carat, model_full)

# Generate predicted prices from the multiple regression model
predicted_price <- predict(model_full)

# Create a data frame comparing actual and predicted prices
prediction_data <- data.frame(
  Actual = diamonds$price,
  Predicted = predicted_price
)

# View the first six predictions
head(prediction_data)

# Check the number of predictions
nrow(prediction_data)

# Calculate the prediction error
prediction_data$Error <- prediction_data$Actual - prediction_data$Predicted

# View the first six prediction errors
head(prediction_data)

# Calculate Mean Absolute Error (MAE)
mae <- mean(abs(prediction_data$Error))

# Calculate Root Mean Squared Error (RMSE)
rmse <- sqrt(mean(prediction_data$Error^2))

# Display MAE
mae

# Display RMSE
rmse

# Regression diagnostic plots
par(mfrow = c(2, 2))

plot(model_full)



