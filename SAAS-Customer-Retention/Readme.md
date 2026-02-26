# 📊 SaaS Customer Churn & Retention Analytics

## 📌 Project Overview

This project delivers an end-to-end SaaS customer churn analytics solution built to analyze customer behavior, identify churn drivers, segment users, and support data-driven retention strategies.

The workflow mirrors real-world analytics practices used by data and product teams — combining Python, SQL, machine learning, and business intelligence into a single analytical pipeline.

## 🎯 Business Objective

Subscription-based SaaS companies frequently face revenue loss due to customer churn.
The objective of this project is to:

- Understand why customers churn
- Identify high-risk customer segments
- Quantify revenue at risk
- Enable targeted retention strategies

## ❓ Key Business Questions

- Who are the customers most likely to churn?
- Which behavioral patterns signal churn risk?
- How does churn vary by tenure and plan tier?
- Which customer segments should be prioritized?
- What is the potential revenue impact of churn?

## 🧰 Tech Stack

- **Python** (Pandas, NumPy, Scikit-learn) — Data cleaning, feature engineering & modeling
- **PostgreSQL** — Analytical data store & KPI queries
- **SQLAlchemy** + **psycopg2** — Python–PostgreSQL connectivity
- **Power BI** — Interactive dashboard
- **Jupyter Notebook** — Analysis & modeling pipeline

## 📁 Project Structure

```
SAAS-Customer-Retention/
│
├── data/
│   ├── churn_data_raw.csv              # Raw dataset
│   └── saas_churn_clean.csv            # Cleaned analytics-ready data
│
├── notebooks/
│   ├── cleaning_And_Sql.ipynb          # Data cleaning & SQL loading
│   └── churn_model.ipynb               # Segmentation & churn modeling
│
├── sql/
│   └── sql_kpi.sql                     # KPI analytical queries
│
├── screenshots/
│   └── dashboard_saas.png              # Dashboard preview
│
├── Saas_Churn_dashboard.pbix           # Power BI dashboard file
├── requirements.txt                    # Python dependencies
├── .gitignore
└── README.md
```

## 📊 Dataset

The dataset is a synthetic SaaS customer dataset designed to reflect real-world usage patterns, including:

- Login activity
- Product usage metrics
- Engagement indicators
- Subscription plan details
- Churn outcome

The data simulates realistic SaaS behavior for analytical and modeling purposes.

> **Note:** CSV files are excluded from the repository due to size. See `requirements.txt` for Python dependencies.

## 🧹 Data Cleaning & Feature Engineering

Key preprocessing steps performed in Python:

- Handled missing and invalid values using business logic
- Corrected negative system-generated values
- Prevented data leakage using snapshot-based analysis
- Converted date features and calculated tenure
- Engineered analytical features:
  - `tenure_days`
  - `tenure_bucket`
  - `engagement_score`
  - `estimated_ltv`

These steps ensured the dataset was analytics-ready and suitable for modeling.

## 🗄️ SQL Analytics (PostgreSQL)

The cleaned dataset was loaded into PostgreSQL for analytical querying.

Key SQL analyses include:

- Total customers, churn rate, and retention rate
- Churn by subscription plan
- Churn by tenure bucket
- Revenue at risk
- Churn by engagement segment

All SQL queries are available in: `sql/sql_kpi.sql`

## 👥 Customer Segmentation

Customer behavior was segmented using K-Means clustering based on usage and engagement metrics.

Identified customer segments:

- **Power Users** — highly engaged with near-zero churn
- **Medium Engagement – At Risk** — strong retention opportunity
- **Low Engagement – High Churn** — early-life churn users
- **Dormant Users** — minimal activity and high churn likelihood

This segmentation supports targeted retention strategies.

## 🤖 Churn Prediction Model

A Logistic Regression model was trained to predict churn probability.

**Model Performance:**

- Accuracy: 84%
- ROC–AUC: 0.93

The model was intentionally kept interpretable, allowing stakeholders to understand why customers churn.

Key churn drivers identified:

- Low engagement score
- Low API usage
- Fewer active days and logins
- Short session duration

## 📈 Power BI Dashboard

An interactive Power BI dashboard was created using PostgreSQL as the data source.

Dashboard features:

- Executive KPI cards
- Churn rate by customer segment
- Churn by tenure bucket
- Engagement vs churn analysis
- Plan-tier churn distribution
- Revenue at risk visualization

The dashboard provides a clear, executive-level view of customer retention health.

![Dashboard Preview](screenshots/dashboard_saas.png)

## 💡 Key Insights

- Low-engagement users exhibit churn rates above 80%
- Power users show near-zero churn
- Early-tenure customers are at highest churn risk
- Engagement metrics outperform demographics as churn predictors
- Medium-engagement customers represent the largest retention opportunity

## 📌 Business Recommendations

- Improve onboarding and early activation experience
- Increase feature adoption among medium-engagement users
- Monitor engagement metrics as early churn signals
- Prioritize retention efforts for high-LTV customers

## 🚀 How to Use

1. Clone the repository
2. Install dependencies: `pip install -r requirements.txt`
3. Run `notebooks/cleaning_And_Sql.ipynb` for data cleaning and SQL loading
4. Set up PostgreSQL and load the cleaned data
5. Execute `sql/sql_kpi.sql` for KPI analysis
6. Run `notebooks/churn_model.ipynb` for segmentation and modeling
7. Open `Saas_Churn_dashboard.pbix` in Power BI to explore the dashboard

## 👤 Author

**Aditya Raj Varshney**
Data Analytics | Product Analytics | SQL | Python | Power BI