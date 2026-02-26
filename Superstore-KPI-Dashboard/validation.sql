-- Row count validation
SELECT
    (SELECT COUNT(*) FROM staging_sales) AS staging_count,
    (SELECT COUNT(*) FROM fact_sales) AS fact_count;

-- Null checks
SELECT COUNT(*) AS null_sales
FROM fact_sales
WHERE sales IS NULL;

-- Negative profit check
SELECT COUNT(*) AS negative_profit_rows
FROM fact_sales
WHERE profit < 0;
