
# 1. Install and Load Necessary Libraries
install.packages("readxl")
install.packages("tidyverse")
install.packages("corrplot")
install.packages("car")
install.packages("lmtest")


library(readxl)
library(tidyverse)
library(corrplot)
library(car)
library(lmtest)

# 2. Load the Dataset
df <- read_excel("DAMO_520-Assignment 2.xlsx")

#*********************************************************************************************
# Step A2: Inspect the data   # identify the dependent and independent variables
str(df)          # variable types
summary(df)      # variable summaries
head(df)         # sample of the data
colSums(is.na(df))  # missing values check
colnames(df)
#*********************************************************************************************

# --- Step 1: Exploratory Analysis ---

# 1. Variable Selection (Logic)
# Dependent Variable (DV): PurchaseAmount
# Independent Variables (IVs): Income, PromoUsed, PagesViewed, WebsiteVisits

# 2. Correlation Matrix
# we isolated numeric columns to see how they relate to PurchaseAmount.
numeric_df <- df %>% select_if(is.numeric)
cor_matrix <- cor(numeric_df, use = "complete.obs")

# Plotting the Correlation Matrix

corrplot(cor_matrix, method = "color", type = "upper", 
         addCoef.col = "black", # Show the numbers
         tl.col = "black", tl.srt = 45, 
         title = "\n\nCorrelation Matrix of Marketing Drivers",
         mar = c(0,0,1,0))

# 3. Visualizing Key Relationships
# We use a Scatterplot for continuous data (Income) and a Boxplot for categorical data (PromoUsed).

# Scatterplot: Income vs PurchaseAmount
ggplot(df, aes(x = Income, y = PurchaseAmount)) +
  geom_point(alpha = 0.4, color = "steelblue") +
  geom_smooth(method = "lm", color = "darkred") + # Adds a linear trend line
  theme_minimal() +
  labs(title = "Scatterplot: Income vs. Purchase Amount",
       x = "Annual Income ($)",
       y = "Spending ($)")

# Boxplot: Impact of Promotions

ggplot(df, aes(x = as.factor(PromoUsed), y = PurchaseAmount, fill = as.factor(PromoUsed))) +
  geom_boxplot() +
  scale_x_discrete(labels = c("No Promo", "Promo Used")) +
  theme_minimal() +
  guides(fill = "none") +
  labs(title = "Boxplot: Promotion Impact on Spending",
       x = "Promotion Status",
       y = "Purchase Amount")

# Density Plot: Engagement (Pages Viewed)
ggplot(df, aes(x = PurchaseAmount, fill = as.factor(PagesViewed > 10))) +
  geom_density(alpha = 0.5) +
  theme_minimal() +
  labs(title = "Density Plot: Spending by High vs. Low Page Views",
       fill = "Viewed > 10 Pages",
       x = "Purchase Amount")

# --- STEP 2: MODEL DEVELOPMENT ---

# 1. MODEL 1: Baseline (Simple Linear Regression)
model_1 <- lm(PurchaseAmount ~ Income, data = df)

# 2. MODEL 2: Multiple Linear Regression
model_2 <- lm(PurchaseAmount ~ Income + PromoUsed + PagesViewed + WebsiteVisits, data = df)

# 3. MODEL 3: Improved Model (Log-Transformation)
model_3 <- lm(PurchaseAmount ~ log(Income) + PromoUsed + PagesViewed + WebsiteVisits, data = df)

# summary for each model (Coefficients, P-values, R-squared) 
# and the Confidence Intervals.
summary(model_1)
confint(model_1)

summary(model_2)
confint(model_2)

summary(model_3)
confint(model_3)

# Comparison Metric (AIC) - Lower is better
AIC(model_1, model_2, model_3)

# --- STEP 3: DIAGNOSTIC TESTS ---

# 1. Linearity (Residuals vs Fitted)
plot(model_2, which = 1)
# Component + Residual Plots
crPlots(model_2)

# 2. Normality of Residuals (Normal Q-Q)
plot(model_2, which = 2)
# Shapiro
shapiro.test(residuals(model_2))

# 3. Homoscedasticity Test (Breusch-Pagan)
bptest(model_2)

# 4. Multicollinearity (VIF - Variance Inflation Factor)
vif(model_2)

# 5. Influential Observations (Cook's Distance)
plot(model_2, which = 4)