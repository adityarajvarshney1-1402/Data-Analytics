SELECT
    ROUND(SUM(revenue), 2) AS total_revenue,
    COUNT(DISTINCT invoice_no) AS total_orders,
    ROUND(SUM(revenue) / COUNT(DISTINCT invoice_no), 2) AS avg_order_value
FROM retail_dw.fact_sales;
--------------------------------------------------------------------
WITH monthly_revenue AS (
    SELECT
        d.year,
        d.month,
        SUM(f.revenue) AS monthly_revenue
    FROM retail_dw.fact_sales f
    JOIN retail_dw.dim_date d
        ON f.date_id = d.date_id
    GROUP BY d.year, d.month
)
SELECT
    year,
    month,
    ROUND(monthly_revenue, 2) AS monthly_revenue,
    ROUND(
        100.0 * (monthly_revenue - LAG(monthly_revenue) OVER (ORDER BY year, month))
        / LAG(monthly_revenue) OVER (ORDER BY year, month),
        2
    ) AS mom_growth_pct
FROM monthly_revenue
ORDER BY year, month;
-----------------------------------------------------
SELECT
    c.country_name,
    ROUND(SUM(f.revenue), 2) AS revenue
FROM retail_dw.fact_sales f
JOIN retail_dw.dim_country c
    ON f.country_id = c.country_id
GROUP BY c.country_name
ORDER BY revenue DESC;
--------------------------
SELECT
    p.stock_code,
    p.description,
    ROUND(SUM(f.revenue), 2) AS revenue
FROM retail_dw.fact_sales f
JOIN retail_dw.dim_product p
    ON f.product_id = p.product_id
GROUP BY p.stock_code, p.description
ORDER BY revenue DESC
LIMIT 10;
---------------
SELECT
    d.month_name,
    ROUND(SUM(f.revenue), 2) AS revenue
FROM retail_dw.fact_sales f
JOIN retail_dw.dim_date d
    ON f.date_id = d.date_id
GROUP BY d.month, d.month_name
ORDER BY d.month;
-----------------------------