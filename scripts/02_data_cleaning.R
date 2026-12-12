# Diamond Pricing Analytics
# Step 2: Data Cleaning (shows each check; the same steps live in 00_load_and_clean.R)

library(readr)

diamonds <- read_csv("../data/diamonds.csv", show_col_types = FALSE)

# Remove the unnecessary index column
diamonds <- diamonds[, -1]
print(names(diamonds))

# Duplicates: count, remove, confirm
print(sum(duplicated(diamonds)))
diamonds <- diamonds[!duplicated(diamonds), ]
print(dim(diamonds))
print(sum(duplicated(diamonds)))

# Missing values
print(colSums(is.na(diamonds)))

# Zero dimensions: count, view, remove, confirm
print(sum(diamonds$x == 0 | diamonds$y == 0 | diamonds$z == 0))
print(diamonds[diamonds$x == 0 | diamonds$y == 0 | diamonds$z == 0, ])
diamonds <- diamonds[diamonds$x > 0 & diamonds$y > 0 & diamonds$z > 0, ]
print(dim(diamonds))

# Suspiciously large dimension values
print(diamonds[diamonds$y == max(diamonds$y), ])
print(diamonds[diamonds$z == max(diamonds$z), ])

# Remove clearly anomalous dimension values
diamonds <- diamonds[diamonds$y < 20 & diamonds$z < 20, ]

# Final checks
print(dim(diamonds))
print(sum(duplicated(diamonds)))
print(colSums(is.na(diamonds)))
