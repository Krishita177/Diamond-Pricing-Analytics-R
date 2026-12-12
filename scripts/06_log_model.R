# Diamond Pricing Analytics
# Step 6: Log-Price Model with Train/Test Split

source("00_load_and_clean.R")
library(ggplot2)

# 1. Split the data: 80% to train the models, 20% to test them
set.seed(42)
train_rows <- sample(nrow(diamonds), size = round(0.8 * nrow(diamonds)))
train <- diamonds[train_rows, ]
test  <- diamonds[-train_rows, ]

# 2. Model A: the original linear model
model_linear <- lm(price ~ carat + cut + color + clarity + depth + table + x + y + z,
                   data = train)

# 3. Model B: log-price model (price grows faster than carat, so model the logs)
model_log <- lm(log(price) ~ log(carat) + cut + color + clarity, data = train)

# 4. Predict prices for the test diamonds (never seen during training)
pred_linear <- predict(model_linear, newdata = test)
pred_log    <- exp(predict(model_log, newdata = test))

# 5. Compare the two models on the test data
evaluate <- function(actual, predicted) {
  c(MAE      = mean(abs(actual - predicted)),
    MAPE     = mean(abs(actual - predicted) / actual) * 100,
    Negative = sum(predicted < 0))
}
results <- rbind(Linear = evaluate(test$price, pred_linear),
                 Log    = evaluate(test$price, pred_log))
print(round(results, 1))

# R-squared of the log model (on the log scale)
print(summary(model_log)$r.squared)

# 6. Carat effect: a 1% increase in carat raises price by about this many %
print(coef(model_log)["log(carat)"])

# 7. Price premium of each grade at the SAME carat weight (vs. the lowest grade), in %
premiums <- round((exp(coef(model_log)) - 1) * 100, 1)
print(premiums[grep("clarity", names(premiums))])
print(premiums[grep("color", names(premiums))])
print(premiums[grep("cut", names(premiums))])

# 8. Chart: clarity premium at equal carat weight
clarity_levels <- levels(diamonds$clarity)[-1]
clarity_df <- data.frame(
  clarity = factor(clarity_levels, levels = clarity_levels),
  premium = premiums[paste0("clarity", clarity_levels)]
)
plot6 <- ggplot(clarity_df, aes(x = clarity, y = premium)) +
  geom_col() +
  geom_text(aes(label = paste0(premium, "%")), vjust = -0.4) +
  labs(title = "Price Premium by Clarity at the Same Carat Weight (vs. I1)",
       x = "Clarity (lowest to highest)", y = "Price premium (%)")
print(plot6)
ggsave("../visualizations/06_clarity_premium.png", plot6, width = 8, height = 6, dpi = 300)

# 9. Chart: actual vs. predicted prices on the test data (log model)
plot7 <- ggplot(data.frame(Actual = test$price, Predicted = pred_log),
                aes(x = Actual, y = Predicted)) +
  geom_point(alpha = 0.2) +
  geom_abline(slope = 1, intercept = 0, linetype = "dashed") +
  labs(title = "Actual vs. Predicted Prices on Test Data (Log Model)",
       x = "Actual Price ($)", y = "Predicted Price ($)")
print(plot7)
ggsave("../visualizations/07_log_model_actual_vs_predicted.png", plot7, width = 8, height = 6, dpi = 300)
