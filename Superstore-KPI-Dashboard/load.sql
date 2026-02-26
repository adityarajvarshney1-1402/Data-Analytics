-- =====================================
-- DATA LOADING & TRANSFORMATION
-- =====================================

-- ---------- POPULATE DIM CUSTOMER ----------
INSERT INTO dim_customer
SELECT DISTINCT
    customer_id,
    customer_name,
    segment
FROM staging_sales;

-- ---------- POPULATE DIM PRODUCT ----------
INSERT INTO dim_product
SELECT DISTINCT
    product_id,
    product_name,
    category,
    sub_category
FROM staging_sales;

-- ---------- POPULATE DIM LOCATION ----------
INSERT INTO dim_location (
    postal_code,
    city,
    state,
    country,
    region,
    market
)
SELECT DISTINCT
    postal_code,
    city,
    state,
    country,
    region,
    market
FROM staging_sales;

-- ---------- POPULATE DIM DATE ----------
INSERT INTO dim_date
SELECT DISTINCT
    (EXTRACT(YEAR FROM order_date::DATE)::INT * 10000 +
     EXTRACT(MONTH FROM order_date::DATE)::INT * 100 +
     EXTRACT(DAY FROM order_date::DATE)::INT),
    order_date::DATE,
    EXTRACT(YEAR FROM order_date::DATE)::INT,
    EXTRACT(MONTH FROM order_date::DATE)::INT,
    TO_CHAR(order_date::DATE, 'Month'),
    CONCAT('Q', EXTRACT(QUARTER FROM order_date::DATE))
FROM staging_sales;

-- ---------- POPULATE FACT SALES ----------
INSERT INTO fact_sales
SELECT
    s.order_id,
    s.product_id,
    s.customer_id,
    d.date_id,
    l.location_id,
    s.ship_mode,
    s.order_priority,
    s.sales::NUMERIC,
    s.profit::NUMERIC,
    s.quantity::INT,
    s.discount::NUMERIC,
    s.shipping_cost::NUMERIC
FROM staging_sales s
JOIN dim_date d
    ON s.order_date::DATE = d.date
JOIN dim_location l
    ON s.postal_code = l.postal_code
   AND s.city = l.city
   AND s.state = l.state
   AND s.country = l.country;
