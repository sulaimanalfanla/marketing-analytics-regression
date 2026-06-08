# Marketing Analytics: Model Selection & Regression Analysis

## Project Overview
This project applies statistical modeling frameworks to decode and predict the underlying drivers of customer spending (`PurchaseAmount`). Utilizing a 5,000-row e-commerce dataset, three competing regression models were developed, cross-evaluated, and vetted through comprehensive econometric diagnostic testing to isolate high-impact marketing levers and provide evidence-based optimization strategies.

## Key Features & Analytical Workflow
* **Exploratory Data Analysis:** Built multivariate correlation matrices and visual distributions in R (`ggplot2`) to validate linear assumptions between customer demographics, web engagement metrics, and spending habits.
* **Model Selection Framework:** Formulated and compared three distinct structures (Simple Linear, Multiple Linear, and Log-Transformed) utilizing **Akaike Information Criterion (AIC)** and **Adjusted $R^2$** metrics to establish a statistically optimal champion framework.
* **Rigorous Econometric Diagnostics:** Conducted five core diagnostic tests to ensure statistical integrity:
  * **Linearity:** Component + Residual plots.
  * **Normality:** Normal Q-Q plots paired with a **Shapiro-Wilk** test.
  * **Homoscedasticity:** Verified constant variance via a studentized **Breusch-Pagan** test.
  * **Multicollinearity:** Screened predictor stability using **Variance Inflation Factor (VIF)** thresholds.
  * **Outlier Influence:** Controlled for leverage distortions using **Cook's Distance**.
* **Strategic Business Translations:** Converted abstract model coefficients into dollar-value programmatic recommendations (e.g., UI/UX page-depth investment ROI and retargeting thresholds).

## Technical Toolkit
* **Language:** R
* **Core Packages:** `tidyverse`, `readxl`, `corrplot`, `car` (Companion to Applied Regression), `lmtest`

## Core Statistical Results
* **Champion Model Structure:** The Multiple Linear Regression framework outperformed log-transformations, proving a naturally linear spending pattern.
  $$\text{Purchase Amount} = \beta_0 + \beta_1(\text{Income}) + \beta_2(\text{PromoUsed}) + \beta_3(\text{PagesViewed}) + \beta_4(\text{WebsiteVisits}) + \epsilon$$
* **Explanatory Power:** The final model successfully accounts for **77.7% of the total variance** in customer spending (Adjusted $R^2 = 0.7767$).
* **Feature Significance:** All selected independent features yielded highly reliable signatures ($p < 2\times10^{-16}$). 

### Coefficient Impact Breakdown
| Variable | Estimate Coefficient | Practical Business Interpretation |
| :--- | :--- | :--- |
| **PromoUsed** | +\$20.01 | Applying a promotion acts as a highly efficient immediate basket elevator. |
| **WebsiteVisits** | +\$2.00 | Quantifies incremental value per visit; validates focusing spend on high-intent retargeting over cold leads. |
| **PagesViewed** | +\$1.48 | Proves site 'stickiness' directly yields revenue; mathematically justifies UX features like infinite scroll. |
| **Income** | +0.0005 | Establishes the baseline capacity to spend across segments. |

## Limitations & Future Roadmap
* **Variance Nuances:** While visual assessments confirmed a robust fit, formal Shapiro-Wilk and Breusch-Pagan diagnostics indicated minor variance inflation at higher luxury-tier spending brackets.
* **Proposed Scalability:** Future iterations plan to transition from parametric constraints toward non-parametric **Tree-Based Models (Random Forest / XGBoost)** to automatically capture complex multi-variable interactions without manual interaction engineering.
