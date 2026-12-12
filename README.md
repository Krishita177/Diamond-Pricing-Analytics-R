# Diamond Pricing Analytics | R & Regression Modeling

## Project Overview

This pricing analytics project explores what drives diamond prices using a dataset of 53,940 diamonds. The project examines how carat weight, cut, color, and clarity relate to price, and builds regression models that estimate the price of a diamond from its characteristics.

The objective is to turn raw product data into pricing insights through data cleaning, exploratory data analysis, statistical modeling, and model evaluation in R.

## Tools & Technologies

![R](https://img.shields.io/badge/R-276DC3?style=for-the-badge&logo=r&logoColor=white) ![RStudio](https://img.shields.io/badge/RStudio-75AADB?style=for-the-badge&logo=rstudioide&logoColor=white) ![ggplot2](https://img.shields.io/badge/ggplot2-1F6F8B?style=for-the-badge)

* R and RStudio
* readr (data import)
* ggplot2 (data visualization)
* Linear and multiple regression
* Log transformation
* Train/test split (out-of-sample evaluation)
* Exploratory Data Analysis (EDA)

## Project Objectives

* Measure how strongly carat weight is associated with price.
* Compare prices across cut, color, and clarity grades.
* Test whether several characteristics explain price better than carat alone.
* Build a model that predicts prices accurately for diamonds it has not seen.
* Estimate the price premium of each quality grade at the same carat weight.

## Dataset Overview

**Source:** [Diamonds Dataset — Kaggle](https://www.kaggle.com/datasets/shivam2503/diamonds)

* **Total records:** 53,940 (53,772 after cleaning)
* **Variables:** 10, plus an index column
* **Target variable:** Price (U.S. dollars)

| Variable | Description |
|---|---|
| carat | Diamond weight |
| cut | Cut quality (Fair, Good, Very Good, Premium, Ideal) |
| color | Color grade (J = lowest to D = best) |
| clarity | Clarity grade (I1 = lowest to IF = best) |
| depth | Total depth percentage |
| table | Width of the top relative to the widest point |
| price | Price in U.S. dollars |
| x | Length in millimeters |
| y | Width in millimeters |
| z | Depth in millimeters |

The raw dataset is not included in this repository. Download it from Kaggle and place it in a `data` folder to run the scripts.

## Project Workflow

1. Data import and initial exploration
2. Data quality assessment
3. Data cleaning
4. Exploratory data analysis
5. Linear regression modeling
6. Log-price regression with a train/test split
7. Visualization
8. Business insights and recommendations

## Data Cleaning & Transformation

* Removed the unnecessary index column.
* Checked for missing values (none found).
* Removed **146** duplicate records.
* Removed **19** records with impossible zero dimensions.
* Removed **3** data-entry errors with impossible sizes (for example, a 0.51-carat diamond recorded as 31.8 mm deep).
* Ordered cut, color, and clarity from lowest to highest quality.

**Result:** 53,772 clean records.

## Visualizations

### Carat vs. Price

![Carat vs. price](visualizations/01_carat_vs_price.png)

Price rises faster than carat, so a straight line fits poorly. This curve is the reason for the log model.

### Linear Model vs. Log Model

| Linear model | Log-price model |
|---|---|
| ![Linear model](visualizations/05_actual_vs_predicted.png) | ![Log model](visualizations/07_log_model_actual_vs_predicted.png) |

The linear model predicts negative prices for small diamonds. The log model follows the dashed "perfect prediction" line much more closely.

### Clarity Premium at the Same Carat Weight

![Clarity premium](visualizations/06_clarity_premium.png)

## Key Findings

### 1. Carat is the main price driver

Carat and price have a correlation of **0.922**. In the log model, a 1% increase in carat is associated with about a **1.9%** increase in price.

### 2. The log model predicts much better

Both models were trained on 80% of the diamonds and tested on the other 20%.

| Model | Average error (MAE) | Average % error (MAPE) | Negative price predictions |
|---|---:|---:|---:|
| Linear regression | $723 | 37.8% | 734 |
| **Log-price regression** | **$398** | **10.4%** | **0** |

### 3. Higher grades look cheaper, but only because they are smaller

In simple averages, IF-clarity diamonds cost less than I1 diamonds ($2,871 vs. $3,927). But the average IF diamond weighs 0.51 carat, while the average I1 diamond weighs 1.28 carats. When carat is held constant, every higher grade carries a clear premium:

| Clarity (vs. I1) | Premium | Color (vs. J) | Premium | Cut (vs. Fair) | Premium |
|---|---:|---|---:|---|---:|
| SI2 | +54% | I | +15% | Good | +8% |
| SI1 | +81% | H | +30% | Very Good | +12% |
| VS2 | +110% | G | +42% | Premium | +15% |
| VS1 | +126% | F | +52% | Ideal | +17% |
| VVS2 | +158% | E | +58% | | |
| VVS1 | +177% | D | +67% | | |
| IF | **+205%** | | | | |

After carat, **clarity has the largest effect on price**, followed by color. Cut matters least.

## Business Implications

This analysis shows how pricing analytics can help a diamond retailer:

* Use carat as the starting point when pricing and comparing diamonds.
* Compare quality grades only at the same carat weight, not with simple averages.
* Use the log-price model as a decision-support tool for price estimates.
* Keep data-quality checks in the pricing process.

## Project Limitations

* The dataset is a historical benchmark dataset, not current market prices.
* Regression results show associations, not causation.
* The model does not include demand, inventory, brand, margins, or location.
* The model was tested with a single 80/20 split rather than cross-validation.
* Carat and the x, y, z dimensions all measure size, so their individual coefficients in the linear model are hard to interpret (multicollinearity).

## Skills Demonstrated

* Data Cleaning and Validation
* Exploratory Data Analysis
* Regression Modeling
* Log Transformation
* Model Evaluation (train/test split, MAE, MAPE)
* Data Visualization with ggplot2
* Pricing Analytics
* Business Interpretation and Recommendations

## Repository Structure

```text
scripts/          R scripts (00 to 07), run in numerical order
visualizations/   Charts created by the scripts
Diamond_Pricing_Analytics.Rproj
README.md
```

To run: open the `.Rproj` file in RStudio, place `diamonds.csv` in a `data` folder, set the working directory to `scripts` (**Session → Set Working Directory → To Source File Location**), and run the scripts in order.

## Future Improvements

* Use cross-validation instead of a single train/test split.
* Test interaction effects (for example, whether the clarity premium grows with carat).
* Compare with a tree-based model such as random forest.
* Build an interactive price estimator in Shiny or Power BI.

## Author

**Krishita Patel**

Business Analytics Student
The University of Texas at San Antonio (UTSA)
Expected Graduation: May 2027

Aspiring Data Analyst | Business Analyst | Healthcare Analyst | Business Intelligence Analyst

[LinkedIn](https://www.linkedin.com/in/krishitapatel17/) | [GitHub](https://github.com/Krishita177)

*This project was developed for educational and portfolio purposes.*
