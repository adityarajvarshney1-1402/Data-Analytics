-- =====================================
-- RETAIL ANALYTICS STAR SCHEMA
-- PostgreSQL
-- =====================================

-- ---------- DIM CUSTOMER ----------
CREATE TABLE dim_customer (
    customer_id TEXT PRIMARY KEY,
    customer_name TEXT,
    segment TEXT
);

-- ---------- DIM PRODUCT ----------
CREATE TABLE dim_product (
    product_id TEXT PRIMARY KEY,
    product_name TEXT,
    category TEXT,
    sub_category TEXT
);

-- ---------- DIM LOCATION ----------
CREATE TABLE dim_location (
    location_id SERIAL PRIMARY KEY,
    postal_code TEXT,
    city TEXT,
    state TEXT,
    country TEXT,
    region TEXT,
    market TEXT
);

-- ---------- DIM DATE ----------
CREATE TABLE dim_date (
    date_id INT PRIMARY KEY,
    date DATE,
    year INT,
    month INT,
    month_name TEXT,
    quarter TEXT
);

-- ---------- FACT SALES ----------
CREATE TABLE fact_sales (
    order_id TEXT,
    product_id TEXT,
    customer_id TEXT,
    date_id INT,
    location_id INT,
    ship_mode TEXT,
    order_priority TEXT,
    sales NUMERIC,
    profit NUMERIC,
    quantity INT,
    discount NUMERIC,
    shipping_cost NUMERIC
);
