# Diamond Pricing Analytics Using R

## Project Overview

This project analyzes diamond pricing data to identify which diamond characteristics are associated with differences in price and to demonstrate how statistical analysis can support pricing decisions.

The project follows an end-to-end Business Analytics workflow:

**Business Question → Data Cleaning → Exploratory Data Analysis → Statistical Analysis → Visualization → Business Insights → Recommendations**

The analysis uses R to examine the relationship between diamond characteristics such as carat, cut, color, clarity, depth, table, and physical dimensions and diamond price.

## Key Results

| Model (tested on 20% of diamonds it never saw) | Average error (MAE) | Average % error (MAPE) | Negative price predictions |
|---|---:|---:|---:|
| Linear regression | $723 | 37.8% | 734 |
| **Log-price regression** | **$398** | **10.4%** | **0** |

- **Carat drives price:** a 1% increase in carat is associated with about a **1.9% increase** in price.
- **Higher grades look cheaper, but only because they are smaller.** At the **same carat weight**, IF clarity diamonds are priced about **205% higher (about 3x)** than I1, D color about **67% higher** than J, and Ideal cut about **17% higher** than Fair.

![Clarity premium at the same carat weight](visualizations/06_clarity_premium.png)

---

### Business Question

**What factors are associated with diamond prices, and how can the analysis help inform diamond pricing decisions?**

---

## Dataset

The project uses the **Diamonds dataset** obtained from Kaggle.

**Data source:** Kaggle — Diamonds Dataset
https://www.kaggle.com/datasets/shivam2503/diamonds

The original downloaded dataset contains **53,940 records and 10 meaningful variables**, along with an additional index-like column.

### Main Variables

| Variable  | Description                                             |
| --------- | ------------------------------------------------------- |
| `carat`   | Diamond weight                                          |
| `cut`     | Quality of the diamond's cut                            |
| `color`   | Diamond color grade                                     |
| `clarity` | Diamond clarity grade                                   |
| `depth`   | Total depth percentage                                  |
| `table`   | Width of the diamond's top relative to its widest point |
| `price`   | Diamond price in U.S. dollars                           |
| `x`       | Diamond length in millimeters                           |
| `y`       | Diamond width in millimeters                            |
| `z`       | Diamond depth in millimeters                            |

### Data Preparation

The following data-cleaning steps were performed:

* Removed the unnecessary index column.
* Checked for missing values.
* Removed duplicate records.
* Removed records with zero values in the `x`, `y`, or `z` dimensions.
* Investigated unusually large dimension values.
* Removed two clearly anomalous dimension records identified during data-quality investigation.

After cleaning, the final analytical dataset contained **53,772 records and 10 variables**.

---

## Exploratory Data Analysis

Exploratory Data Analysis (EDA) was performed to understand the distribution of diamond prices and examine relationships between price and key diamond characteristics.

### Price Statistics

The final dataset showed the following price statistics:

* **Mean price:** $3,931.14
* **Median price:** $2,401
* **Standard deviation:** $3,985.85
* **Minimum price:** $326
* **Maximum price:** $18,823

The mean price is higher than the median price, indicating that the price distribution is right-skewed. Higher-priced diamonds have a strong influence on the average price.

### Carat and Price

The correlation between carat and price was approximately **0.922**, indicating a very strong positive linear association between the two variables.

Diamonds with higher carat weights tend to have higher prices in this dataset. However, correlation describes an association and does not establish causation.

### Categorical Analysis

Price distributions were also examined across:

* Cut
* Color
* Clarity

Boxplots were created to examine differences in price distributions across these categories and identify variation and potential outliers.

---

## Statistical Analysis

Two linear regression models were developed to examine factors associated with diamond price.

### Model 1: Carat-Only Regression

The first model used carat as the only predictor of price.

* **R²:** 0.8492
* **Adjusted R²:** 0.8492

The estimated coefficient for carat was approximately **$7,763 per additional carat** in this simple model.

### Model 2: Multiple Linear Regression

The second model included:

* Carat
* Cut
* Color
* Clarity
* Depth
* Table
* X dimension
* Y dimension
* Z dimension

The multiple regression model produced:

* **R²:** 0.9207
* **Adjusted R²:** 0.9206

Approximately **92.1% of the variation in price within this dataset** was explained by the predictors included in the model.

### Model Comparison

The multiple regression model explained substantially more variation in price than the carat-only model.

An ANOVA comparison between the two models produced a statistically significant result, indicating that the additional predictors contributed explanatory information beyond carat alone.

### Prediction Performance

The multiple regression model was also used to generate predicted prices.

* **Mean Absolute Error (MAE):** approximately $732
* **Root Mean Squared Error (RMSE):** approximately $1,123

These error measures were calculated on the same dataset used to fit the model. Therefore, they represent **in-sample performance** and should not be interpreted as out-of-sample predictive accuracy.

### Model 3: Log-Price Regression with Train/Test Split

The scatter plot of carat vs. price curves upward: price grows faster than carat, so a straight-line model underestimates large diamonds and even predicts **negative prices** for some small ones.

To fix this, a third model uses **log(price)** and **log(carat)**, plus cut, color and clarity. Both the linear model and the log model were trained on **80%** of the data and evaluated on the remaining **20%** (`set.seed(42)`).

* **Log model R² (log scale):** 0.983
* **Test-set MAE:** $398 (linear model: $723)
* **Test-set MAPE:** 10.4% (linear model: 37.8%)
* **Negative price predictions:** 0 (linear model: 734)

![Actual vs. predicted prices on test data](visualizations/07_log_model_actual_vs_predicted.png)

### Model Limitations

Regression diagnostic plots indicated deviations from some classical linear regression assumptions, including patterns in residuals, non-constant variance, deviations in the normal Q-Q plot, and observations with relatively high leverage.

Therefore, the regression results should be interpreted as evidence of associations within this dataset rather than as proof of causal relationships.

---

## Key Business Insights & Recommendations

The analysis produced several insights that can help inform diamond pricing and retail decision-making.

### Key Insights

**1. Carat is strongly associated with diamond price**

Carat showed a very strong positive association with price, with a correlation of approximately **0.922**. The regression analysis also identified carat as an important predictor of price.

**2. Multiple diamond characteristics should be considered**

The multiple regression model explained approximately **92.1% of the variation in price within the dataset**, compared with approximately **84.9% for the carat-only model**.

This suggests that pricing analysis can benefit from considering multiple diamond characteristics rather than relying on carat alone.

**3. Price distributions vary across diamond categories**

In simple averages, higher grades look *cheaper* (for example, IF clarity has a lower median price than I1). This is because higher-grade diamonds tend to be smaller. When carat weight is held constant in the log model, every higher grade carries a clear premium: IF clarity is priced about 205% higher than I1, D color about 67% higher than J, and Ideal cut about 17% higher than Fair.

**4. Data quality is important for pricing analysis**

The data-cleaning process identified duplicate records, zero-valued physical dimensions, and two clearly anomalous dimension records. This demonstrates the importance of validating data before using it for pricing analysis or predictive modeling.

**5. Predictive analytics can support pricing decisions**

The regression model can be used as a decision-support tool to estimate diamond prices based on multiple characteristics. However, predictions should not automatically determine final prices because business factors such as market conditions, inventory, customer demand, brand positioning, and operating costs are not included in this dataset.

### Business Recommendations

**Recommendation 1: Incorporate carat into pricing analysis**

Retailers can use carat as an important input when evaluating comparable diamonds and developing pricing models.

**Recommendation 2: Use a multi-factor pricing approach**

Pricing analysis should consider multiple characteristics, including carat, cut, color, clarity, and physical dimensions, rather than relying on a single variable.

**Recommendation 3: Use the log-price model as a decision-support tool**

The log-price model estimated prices for unseen diamonds with about 10% average error and never predicted a negative price, compared with about 38% error for the linear model. Its estimates can be considered alongside business judgment.

**Recommendation 4: Establish data-quality checks**

Automated checks should identify missing values, duplicates, invalid measurements, and unusual observations before pricing models are developed.

**Recommendation 5: Combine analytical results with business context**

The dataset does not contain information about factors such as customer demand, inventory levels, brand, retailer margins, geographic market, or transaction timing. Future pricing analysis should incorporate these factors when available.

---

## Tools & Technologies

### Programming Language

* **R** — Data cleaning, exploratory data analysis, statistical analysis, regression modeling, and visualization.

### R Packages

* **readr** — Importing and reading CSV data.
* **ggplot2** — Creating data visualizations and charts.

### Statistical Techniques

* Descriptive statistics
* Correlation analysis
* Linear regression
* Multiple linear regression
* Model comparison
* Prediction error analysis
* Log transformation
* Train/test split (out-of-sample evaluation)
* Regression diagnostics

### Business Analytics Skills Demonstrated

* Data cleaning
* Exploratory data analysis
* Data visualization
* Statistical modeling
* Predictive analytics
* Data-quality validation
* Business interpretation
* Data-driven recommendations

### Project Workflow

**Data Import → Data Cleaning → Exploratory Analysis → Statistical Modeling → Model Evaluation → Visualization → Business Insights → Recommendations**

---

## Project Structure

```text
Diamond_Pricing_Analytics/
│
├── data/
│   └── diamonds.csv              (not included; download from Kaggle)
│
├── scripts/
│   ├── 00_load_and_clean.R          (shared cleaning steps, used by scripts 03–07)
│   ├── 01_data_import_and_exploration.R
│   ├── 02_data_cleaning.R
│   ├── 03_exploratory_analysis.R
│   ├── 04_statistical_analysis.R
│   ├── 05_final_visualization.R
│   ├── 06_log_model.R
│   └── 07_business_insights.R
│
├── visualizations/
│   ├── 01_carat_vs_price.png
│   ├── 02_price_by_cut.png
│   ├── 03_price_by_color.png
│   ├── 04_price_by_clarity.png
│   ├── 05_actual_vs_predicted.png
│   ├── 06_clarity_premium.png
│   └── 07_log_model_actual_vs_predicted.png
│
├── Diamond_Pricing_Analytics.Rproj
└── README.md
```

---

## How to Run the Project

1. Open the `Diamond_Pricing_Analytics` project in RStudio.

2. Download `diamonds.csv` from the Kaggle link above and place it inside the `data` folder (the raw dataset is not included in this repository).

3. Open the R scripts in the `scripts` folder.

4. Set the working directory to the `scripts` folder (**Session → Set Working Directory → To Source File Location**).

5. Run the scripts in numerical order:

   * `01_data_import_and_exploration.R`
   * `02_data_cleaning.R`
   * `03_exploratory_analysis.R`
   * `04_statistical_analysis.R`
   * `05_final_visualization.R`
   * `06_log_model.R`
   * `07_business_insights.R`

   Each script runs on its own from a clean R session.

6. The final visualizations will be saved in the `visualizations` folder.

---

## Project Outcome

This project demonstrates an end-to-end Business Analytics workflow using R, from raw data preparation through statistical analysis, visualization, and business recommendations.

The project demonstrates practical skills in **R, data cleaning, exploratory data analysis, statistical modeling, visualization, predictive analytics, and business decision support**.


