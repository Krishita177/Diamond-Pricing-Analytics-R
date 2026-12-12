# Diamond Pricing Analytics
# Step 7: Business Insights and Recommendations

source("00_load_and_clean.R")

# Final price statistics
print(summary(diamonds$price))
print(sd(diamonds$price))

# Relationship between carat and price
print(cor(diamonds$carat, diamonds$price))

# Average price by category
print(aggregate(price ~ cut, data = diamonds, FUN = mean))
print(aggregate(price ~ color, data = diamonds, FUN = mean))
print(aggregate(price ~ clarity, data = diamonds, FUN = mean))

# Recommendations (results from 04_statistical_analysis.R and 06_log_model.R)

# 1. Carat is the main price driver.
#    Use carat as the starting point when pricing and comparing diamonds.

# 2. Compare grades only at the same carat weight.
#    Higher grades often look cheaper on average because they tend to be smaller.
#    The log model separates the two effects and shows the real premium of each grade.

# 3. Use the log-price model, not the linear model, for price estimates.
#    It is more accurate on unseen diamonds and never predicts a negative price.

# 4. Keep data-quality checks in the pricing process.
#    Duplicates, zero dimensions and extreme values were found and removed.

# 5. Treat model estimates as decision support, not automatic prices.
#    The data has no information on demand, inventory, brand or margins.
