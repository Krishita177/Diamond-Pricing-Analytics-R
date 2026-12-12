# Diamond Pricing Analytics
# Step 5: Final Visualizations

source("00_load_and_clean.R")
library(ggplot2)

save_plot <- function(plot, file) {
  print(plot)
  ggsave(file.path("../visualizations", file), plot, width = 8, height = 6, dpi = 300)
}

# 1. Carat vs. price
save_plot(
  ggplot(diamonds, aes(x = carat, y = price)) +
    geom_point(alpha = 0.2) +
    geom_smooth(method = "lm", formula = y ~ x, se = FALSE) +
    labs(title = "Diamond Carat vs. Price", x = "Carat", y = "Price ($)"),
  "01_carat_vs_price.png")

# 2. Price by cut
save_plot(
  ggplot(diamonds, aes(x = cut, y = price)) +
    geom_boxplot() +
    labs(title = "Diamond Price by Cut (lowest to highest quality)", x = "Cut", y = "Price ($)"),
  "02_price_by_cut.png")

# 3. Price by color
save_plot(
  ggplot(diamonds, aes(x = color, y = price)) +
    geom_boxplot() +
    labs(title = "Diamond Price by Color (lowest to highest quality)", x = "Color", y = "Price ($)"),
  "03_price_by_color.png")

# 4. Price by clarity
save_plot(
  ggplot(diamonds, aes(x = clarity, y = price)) +
    geom_boxplot() +
    labs(title = "Diamond Price by Clarity (lowest to highest quality)", x = "Clarity", y = "Price ($)"),
  "04_price_by_clarity.png")

# 5. Actual vs. predicted price (linear model, in-sample)
model_full <- lm(price ~ carat + cut + color + clarity + depth + table + x + y + z,
                 data = diamonds)
save_plot(
  ggplot(data.frame(Actual = diamonds$price, Predicted = predict(model_full)),
         aes(x = Actual, y = Predicted)) +
    geom_point(alpha = 0.2) +
    geom_abline(slope = 1, intercept = 0, linetype = "dashed") +
    labs(title = "Actual vs. Predicted Prices (Linear Model)",
         x = "Actual Price ($)", y = "Predicted Price ($)"),
  "05_actual_vs_predicted.png")
