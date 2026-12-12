# Diamond Pricing Analytics
# Step 1: Data Import and Initial Exploration (raw data, before cleaning)

library(readr)

# Import the raw diamonds dataset
raw <- read_csv("../data/diamonds.csv", show_col_types = FALSE)

# Number of rows and columns
print(dim(raw))

# Column names and structure
print(names(raw))
str(raw)

# First six rows
print(head(raw))

# Missing values per column
print(colSums(is.na(raw)))

# Duplicate rows (the index column makes every row unique here)
print(sum(duplicated(raw)))

# Summary statistics
print(summary(raw))
