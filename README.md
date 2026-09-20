# Diamond Pricing Analytics Using R

## Project Overview

This project analyzes diamond characteristics and their relationship with diamond prices using R.

The goal is to answer the following business question:

> **What factors are associated with diamond prices, and how can data analysis help inform pricing decisions?**

The project follows an end-to-end Business Analytics workflow including data cleaning, exploratory data analysis, statistical analysis, regression modeling, visualization, and business recommendations.

---

## Business Question

Diamond prices can vary substantially based on characteristics such as carat, cut, color, clarity, and physical dimensions.

This project investigates:

* How strongly is carat associated with price?
* How do prices differ across cut, color, and clarity categories?
* Can multiple diamond characteristics explain price variation better than carat alone?
* How can statistical analysis support pricing decisions?
* What data-quality issues should be considered before modeling?

---

## Dataset

**Source:** Kaggle Diamonds Dataset

The dataset contains 53,940 original observations and includes information about diamond characteristics and prices.

The original variables include:

* `carat` — diamond weight
* `cut` — quality of the cut
* `color` — diamond color grade
* `clarity` — diamond clarity grade
* `depth` — total depth percentage
* `table` — width of the top of the diamond relative to the widest point
* `price` — diamond price in USD
* `x` — length in millimeters
* `y` — width in millimeters
* `z` — depth in millimeters

Dataset source:

https://www.kaggle.com/datasets/shivam2503/diamonds

---

## Data Preparation

The original dataset contained 53,940 records and 11 columns, including an unnecessary index column.

The data preparation process included:

1. Removing the unnecessary index column.
2. Identifying duplicate records.
3. Removing 146 duplicate observations.
4. Identifying 19 records with zero diamond dimensions.
5. Removing observations with invalid zero dimensions.
6. Investigating unusually large dimension values.
7. Removing two clearly anomalous observations identified during data-quality investigation.

The final analytical dataset contains:

**53,772 observations and 10 variables.**

No missing values or duplicate records remained in the final dataset.

---

## Exploratory Data Analysis

The analysis examined:

* Diamond price distribution
* Carat and price relationship
* Price differences across cut categories
* Price differences across color categories
* Price differences across clarity categories
* Correlation between carat and price

### Key Finding

The correlation between carat and price was:

**0.922**

This indicates a very strong positive linear association between carat and price in this dataset.

Correlation does not establish causation.

---

## Statistical Analysis

Two linear regression models were developed.

### Model 1 — Carat Only

The first model estimated price using carat alone.

**R² = 0.8492**

This means carat alone explains approximately 84.9% of the in-sample variation in diamond price.

### Model 2 — Multiple Regression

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

**R² = 0.9207**

The multiple regression model explains approximately 92.1% of the in-sample variation in diamond price.

A model comparison indicated that the additional predictors substantially improved in-sample model fit compared with the carat-only model.

---

## Prediction Analysis

The multiple regression model was also used to generate predicted prices.

The resulting in-sample prediction metrics were:

| Metric | Result |
| ------ | -----: |
| MAE    |   $732 |
| RMSE   | $1,123 |

These metrics are **in-sample** measures because the model was evaluated on the same observations used to estimate the model. They should not be interpreted as expected prediction error on new, unseen diamonds.

---

## Visualizations

The project includes five final visualizations:

### 1. Carat vs. Price

Shows the strong positive relationship between diamond carat and price.

### 2. Price by Cut

Compares the distribution of diamond prices across cut categories.

### 3. Price by Color

Compares price distributions across diamond color categories.

### 4. Price by Clarity

Compares price distributions across clarity categories.

### 5. Actual vs. Predicted Price

Compares observed diamond prices with prices predicted by the multiple regression model.

---

## Business Insights

### 1. Carat is strongly associated with price

Carat has a very strong positive association with diamond price and should be considered an important input when evaluating comparable diamonds.

### 2. Multiple characteristics provide additional information

The multiple regression model explains substantially more in-sample price variation than the carat-only model, indicating that pricing analysis can benefit from considering several diamond characteristics simultaneously.

### 3. Category averages should be interpreted carefully

Average prices differ across cut, color, and clarity categories. However, these differences can also reflect differences in other characteristics, particularly carat.

Therefore, simple group averages should not automatically be interpreted as causal pricing effects.

### 4. Data quality matters

The analysis identified invalid zero dimensions and clearly anomalous dimension values.

Data-quality checks should therefore be incorporated into an analytics workflow before using data for modeling or decision-making.

### 5. Predictive models should support—not replace—business judgment

Regression predictions can provide decision support, but they should not automatically become a pricing rule without further validation using appropriate out-of-sample testing and business context.

---

## Tools & Technologies

* R
* RStudio
* readr
* ggplot2
* Statistical Analysis
* Exploratory Data Analysis
* Data Cleaning
* Data Visualization
* Linear Regression
* Predictive Analytics
* Business Analytics

---

## Project Structure

```text
Diamond-Pricing-Analytics-R/
│
├── scripts/
│   ├── 01_data_import_and_exploration.R
│   ├── 02_data_cleaning.R
│   ├── 03_exploratory_analysis.R
│   ├── 04_statistical_analysis.R
│   ├── 05_final_visualization.R
│   └── 06_business_insights.R
│
├── visualizations/
│   ├── 01_carat_vs_price.png
│   ├── 02_price_by_cut.png
│   ├── 03_price_by_color.png
│   ├── 04_price_by_clarity.png
│   └── 05_actual_vs_predicted.png
│
├── outputs/
│
└── README.md
```

The raw dataset is not included in this repository. Please obtain the dataset from the Kaggle source listed above and place it in the project's `data/` folder before running the scripts.

---

## How to Run the Project

1. Download the dataset from Kaggle.
2. Place `diamonds.csv` inside the project's `data/` folder.
3. Open the project in RStudio.
4. Run the scripts in numerical order:

   * `01_data_import_and_exploration.R`
   * `02_data_cleaning.R`
   * `03_exploratory_analysis.R`
   * `04_statistical_analysis.R`
   * `05_final_visualization.R`
   * `06_business_insights.R`
5. The final visualizations will be saved in the `visualizations/` folder.

---

## Limitations

This project is intended as a portfolio Business Analytics project.

Important limitations include:

* The dataset is a classic/historical diamond dataset rather than a current market-pricing dataset.
* The regression results describe associations rather than causal relationships.
* MAE and RMSE reported in this project are in-sample metrics.
* Regression diagnostics indicate that some classical linear-model assumptions are not perfectly satisfied.
* The physical-dimension predictors may have multicollinearity because they describe related aspects of diamond size.
* Further analysis using train/test splits or cross-validation would be appropriate before using the model for real-world price prediction.

---

## Project Outcome

This project demonstrates an end-to-end Business Analytics workflow using R, from raw data preparation through statistical modeling, visualization, and business interpretation.

The project strengthened practical skills in data cleaning, exploratory analysis, statistical modeling, visualization, and communicating analytical findings in a business context.
