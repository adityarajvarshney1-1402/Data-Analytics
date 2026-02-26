# 📊 Superstore KPI Dashboard

## 📌 Project Overview

This project delivers an end-to-end retail analytics solution built on the **Global Superstore 2016** dataset. It covers data cleaning, star-schema design, SQL-based KPI analysis, and an interactive Power BI dashboard — following a real-world analytics workflow.

## 🎯 Business Objective

Retail businesses need visibility into sales performance, profitability, and regional trends to drive strategic decisions. This project aims to:

- Identify top-performing and loss-making products
- Analyze regional sales and profit distribution
- Track monthly and yearly sales trends
- Deliver executive KPI cards for quick decision-making

## 🧰 Tech Stack

- **Python** (Pandas, NumPy) — Data cleaning & transformation
- **PostgreSQL** — Star-schema data warehouse & KPI queries
- **SQLAlchemy** + **psycopg2** — Python–PostgreSQL connectivity
- **Power BI** — Interactive dashboard & KPI cards
- **Jupyter Notebook** — Data cleaning & SQL loading pipeline

## 📁 Project Structure

```
Superstore-KPI-Dashboard/
│
├── dashborad_visuals/          # Dashboard & schema screenshots
│   ├── kpi_visuals.png
│   ├── retail_Schema.png
│   └── retail_analytics_dashboard.png
│
├── kpi_results/                # Exported KPI query results (CSV)
│   ├── kpi_r1.csv ... kpi_r7.csv
│
├── data_Cleaning.ipynb         # Data cleaning notebook
├── load_to._sql.ipynb          # Load cleaned data into PostgreSQL
│
├── schema.sql                  # Star-schema DDL (dim + fact tables)
├── load.sql                    # Data loading SQL
├── kpi.sql                     # KPI analytical queries
├── validation.sql              # Data validation checks
│
├── kpi_Cards.pbix              # Power BI dashboard file
├── requirements.txt            # Python dependencies
├── .gitignore
└── README.md
```

## 🗄️ Data Warehouse Design

A **star schema** was designed in PostgreSQL with:

- `dim_customer` — Customer ID, name, segment
- `dim_product` — Product ID, name, category, sub-category
- `dim_location` — Postal code, city, state, country, region, market
- `dim_date` — Date, year, month, quarter
- `fact_sales` — Sales, profit, quantity, discount, shipping cost

## 📈 KPI Queries

Key analytical queries implemented in SQL:

1. **Total Sales & Profit** — Overall revenue and profit
2. **Profit Margin %** — Profitability ratio
3. **Sales by Year** — Year-over-year trend
4. **Monthly Sales Trend** — Granular time-series analysis
5. **Top 10 Products** — Best-selling products by revenue
6. **Regional Performance** — Sales and profit by region
7. **Loss-Making Products** — Products with negative profit

## 📊 Dashboard Preview

The Power BI dashboard includes:

- Executive KPI cards (total sales, profit, margin)
- Monthly and yearly sales trends
- Regional performance breakdown
- Top and bottom product analysis

![Dashboard Preview](dashborad_visuals/retail_analytics_dashboard.png)

## 📂 Dataset

The dataset used is the **Global Superstore 2016** dataset, containing international retail sales records with product, customer, and geographic details.

> **Note:** Raw CSV files are excluded from the repository due to size. The dataset can be downloaded from [Kaggle — Global Superstore](https://www.kaggle.com/datasets).

## 🚀 How to Use

1. Clone the repository
2. Install dependencies: `pip install -r requirements.txt`
3. Run `data_Cleaning.ipynb` to clean the raw data
4. Set up PostgreSQL and run `schema.sql` to create tables
5. Run `load_to._sql.ipynb` or `load.sql` to load data
6. Execute `kpi.sql` to generate KPI results
7. Open `kpi_Cards.pbix` in Power BI to explore the dashboard

## 👤 Author

**Aditya Raj Varshney**
Data Analytics | SQL | Python | Power BI
