# Diamond Pricing Analytics
# Shared step: load and clean the data
# Every other script runs this file first, so the cleaning steps live in one place.

library(readr)

# Import the diamonds dataset
diamonds <- read_csv("../data/diamonds.csv", show_col_types = FALSE)

# Remove the unnecessary index column
diamonds <- diamonds[, -1]

# Remove duplicate records
diamonds <- diamonds[!duplicated(diamonds), ]

# Remove records with invalid zero dimensions
diamonds <- diamonds[diamonds$x > 0 & diamonds$y > 0 & diamonds$z > 0, ]

# Remove clearly anomalous dimension values identified during data cleaning
diamonds <- diamonds[diamonds$y < 20 & diamonds$z < 20, ]

# Order categories from lowest to highest quality
diamonds$cut <- factor(diamonds$cut,
  levels = c("Fair", "Good", "Very Good", "Premium", "Ideal"))
diamonds$color <- factor(diamonds$color,
  levels = c("J", "I", "H", "G", "F", "E", "D"))
diamonds$clarity <- factor(diamonds$clarity,
  levels = c("I1", "SI2", "SI1", "VS2", "VS1", "VVS2", "VVS1", "IF"))
