# Diamond Pricing Analytics
# Step 4: Statistical Analysis (linear regression, in-sample)

source("00_load_and_clean.R")

# Simple linear regression: price predicted by carat
model_carat <- lm(price ~ carat, data = diamonds)
print(summary(model_carat))

# Multiple linear regression
model_full <- lm(price ~ carat + cut + color + clarity + depth + table + x + y + z,
                 data = diamonds)
print(summary(model_full))

# Compare R-squared values and test the models against each other
print(c(carat_only = summary(model_carat)$r.squared,
        full       = summary(model_full)$r.squared))
print(anova(model_carat, model_full))

# In-sample prediction error
predicted_price <- predict(model_full)
errors <- diamonds$price - predicted_price
print(c(MAE  = mean(abs(errors)),
        RMSE = sqrt(mean(errors^2)),
        negative_predictions = sum(predicted_price < 0)))

# Regression diagnostic plots
par(mfrow = c(2, 2))
plot(model_full)
par(mfrow = c(1, 1))
