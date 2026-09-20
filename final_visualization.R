#Diamond Pricing Analytics

library(ggplot2)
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


# Final Visualization 1: Carat vs. Price

plot1 <- ggplot(diamonds, aes(x = carat, y = price)) +
  geom_point(alpha = 0.2) +
  geom_smooth(method = "lm", se = FALSE) +
  labs(
    title = "Diamond Carat vs. Price",
    x = "Carat",
    y = "Price ($)"
  )

plot1

ggsave(
  "../visualizations/01_carat_vs_price.png",
  plot = plot1,
  width = 8,
  height = 6,
  dpi = 300
)


#Final Visualization 2: Price by Cut
plot2 <- ggplot(diamonds, aes(x = cut, y = price)) +
  geom_boxplot() +
  labs(
    title = "Diamond Price by Cut",
    x = "Cut",
    y = "Price ($)"
  )

plot2

ggsave(
  "../visualizations/02_price_by_cut.png",
  plot = plot2,
  width = 8,
  height = 6,
  dpi = 300
)


# Final Visualization 3: Price by Color
plot3 <- ggplot(diamonds, aes(x = color, y = price)) +
  geom_boxplot() +
  labs(
    title = "Diamond Price by Color",
    x = "Color",
    y = "Price ($)"
  )

plot3

ggsave(
  "../visualizations/03_price_by_color.png",
  plot = plot3,
  width = 8,
  height = 6,
  dpi = 300
)


#Final Visualization 4: Price by Clarity
plot4 <- ggplot(diamonds, aes(x = clarity, y = price)) +
  geom_boxplot() +
  labs(
    title = "Diamond Price by Clarity",
    x = "Clarity",
    y = "Price ($)"
  )

plot4

ggsave(
  "../visualizations/04_price_by_clarity.png",
  plot = plot4,
  width = 8,
  height = 6,
  dpi = 300
)

model_full


#Final Visualization 5: Actual vs. Predicted Price
predicted_price <- predict(model_full)

prediction_data <- data.frame(
  Actual = diamonds$price,
  Predicted = predicted_price
)

plot5 <- ggplot(prediction_data, aes(x = Actual, y = Predicted)) +
  geom_point(alpha = 0.2) +
  geom_abline(
    slope = 1,
    intercept = 0,
    linetype = "dashed"
  ) +
  labs(
    title = "Actual vs. Predicted Diamond Prices",
    x = "Actual Price ($)",
    y = "Predicted Price ($)"
  )

plot5

ggsave(
  "../visualizations/05_actual_vs_predicted.png",
  plot = plot5,
  width = 8,
  height = 6,
  dpi = 300
)






