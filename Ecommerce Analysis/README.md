# 📊 E-Commerce Revenue Analytics & Forecasting

## 📌 Project Overview

This project delivers an end-to-end **business intelligence and forecasting platform** for an online retail business. It combines data ingestion, star-schema warehousing, SQL-based KPI analysis, time-series revenue forecasting, and an interactive Power BI dashboard — enabling leadership to move from reactive reporting to proactive, scenario-driven decision-making.

## 🎯 Business Objective

E-commerce businesses need to understand revenue trends, geographic performance, and future revenue outlook. This project aims to:

- Analyze total revenue, order volume, and average order value
- Identify top-performing countries and products
- Track month-over-month revenue growth
- Forecast future revenue with confidence intervals
- Deliver actionable business recommendations

## 🧰 Tech Stack

- **Python** (Pandas, NumPy, Matplotlib, Prophet) — Data cleaning, validation & forecasting
- **PostgreSQL** — Star-schema data warehouse & KPI queries
- **SQLAlchemy** + **psycopg2** — Python–PostgreSQL connectivity
- **Power BI** — Multi-page interactive dashboard
- **Jupyter Notebook** — Analysis & modeling pipeline

## 📁 Project Structure

```
Ecommerce-Analysis/
│
├── data/                               # Raw and staged data
│   ├── online_retail_II_raw.csv
│   └── retail_staging.csv
│
├── notebooks/
│   ├── ingestion_validation.ipynb      # Data ingestion & validation
│   └── 02_revenue_forecasting.ipynb    # Time-series revenue forecasting
│
├── sql/
│   └── kpi_ecommerce.sql              # KPI analytical queries
│
├── screenshots/                        # Dashboard page screenshots
│   ├── e-commerce-page-1.png
│   ├── e-commerce-page-2.png
│   ├── e-commerce-page-3.png
│   └── e-commerce-page-4.png
│
├── business_report.md                  # Executive business decision report
├── E-commerce-analysis.pbix            # Power BI dashboard file
├── requirements.txt                    # Python dependencies
├── .gitignore
└── README.md
```

## 🗄️ Data Warehouse Design

A star-schema was designed in PostgreSQL (`retail_dw` schema) with:

- `dim_product` — Stock code, description
- `dim_country` — Country name
- `dim_date` — Date, year, month, quarter
- `fact_sales` — Revenue, quantity, invoice details

## 📈 KPI Queries

Key analytical queries implemented in SQL:

1. **Total Revenue, Orders & AOV** — Overall business performance
2. **Month-over-Month Revenue Growth** — Trend analysis with growth %
3. **Revenue by Country** — Geographic performance ranking
4. **Top 10 Products** — Best-selling products by revenue
5. **Revenue by Month** — Seasonal demand patterns

## 📉 Revenue Forecasting

Time-series forecasting was performed using statistical models to project future revenue:

- **Next Month Expected Revenue:** ~$0.81M
- **Best-Case Scenario:** Upside driven by seasonal demand
- **Worst-Case Scenario:** Moderate downside from demand softening
- Confidence intervals indicate manageable uncertainty over the next 6 months

## 📊 Dashboard Preview

The Power BI dashboard spans 4 pages covering executive KPIs, geographic analysis, product performance, and revenue forecasting.

![Dashboard Page 1](screenshots/e-commerce-page-1.png)

## 📄 Business Report

A detailed executive business decision report is available in [business_report.md](business_report.md), covering:

- Current business performance assessment
- Revenue forecast insights with scenario analysis
- Risk & uncertainty assessment
- Recommended business actions

## 📂 Dataset

The dataset used is the **Online Retail II** dataset, containing international e-commerce transactions.

> **Note:** Raw CSV files are excluded from the repository due to size (~95–101 MB). The dataset can be downloaded from [UCI Machine Learning Repository](https://archive.ics.uci.edu/dataset/502/online+retail+ii).

## 🚀 How to Use

1. Clone the repository
2. Install dependencies: `pip install -r requirements.txt`
3. Download the dataset and place it in `data/`
4. Run `notebooks/ingestion_validation.ipynb` to clean and validate data
5. Set up PostgreSQL and load data into the star schema
6. Execute `sql/kpi_ecommerce.sql` for KPI analysis
7. Run `notebooks/02_revenue_forecasting.ipynb` for forecasting
8. Open `E-commerce-analysis.pbix` in Power BI to explore the dashboard

## 👤 Author

**Aditya Raj Varshney**
Data Analytics | SQL | Python | Power BI
