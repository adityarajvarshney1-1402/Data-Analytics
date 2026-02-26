-- ============================
-- RETAIL ANALYTICS KPI QUERIES
-- ============================

-- 1. Total Sales and Profit
SELECT
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM fact_sales;

-- 2. Profit Margin
SELECT
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) AS profit_margin_percent
FROM fact_sales;

-- 3. Sales by Year
SELECT
    d.year,
    ROUND(SUM(f.sales), 2) AS total_sales
FROM fact_sales f
JOIN dim_date d
    ON f.date_id = d.date_id
GROUP BY d.year
ORDER BY d.year;

-- 4. Monthly Sales Trend
SELECT
    d.year,
    d.month,
    d.month_name,
    ROUND(SUM(f.sales), 2) AS monthly_sales
FROM fact_sales f
JOIN dim_date d
    ON f.date_id = d.date_id
GROUP BY d.year, d.month, d.month_name
ORDER BY d.year, d.month;

-- 5. Top 10 Products
SELECT
    p.product_name,
    ROUND(SUM(f.sales), 2) AS total_sales
FROM fact_sales f
JOIN dim_product p
    ON f.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_sales DESC
LIMIT 10;

-- 6. Regional Performance
SELECT
    l.region,
    ROUND(SUM(f.sales), 2) AS total_sales,
    ROUND(SUM(f.profit), 2) AS total_profit
FROM fact_sales f
JOIN dim_location l
    ON f.location_id = l.location_id
GROUP BY l.region
ORDER BY total_sales DESC;

-- 7. Loss-Making Products
SELECT
    p.product_name,
    ROUND(SUM(f.profit), 2) AS total_profit
FROM fact_sales f
JOIN dim_product p
    ON f.product_id = p.product_id
GROUP BY p.product_name
HAVING SUM(f.profit) < 0
ORDER BY total_profit;
