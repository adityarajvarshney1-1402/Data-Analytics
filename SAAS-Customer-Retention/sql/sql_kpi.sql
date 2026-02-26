SELECT
    COUNT(*) AS total_customers,
    SUM(churn) AS churned_customers,
    ROUND(
        100.0 * SUM(churn)::NUMERIC / COUNT(*),
        2
    ) AS churn_rate_pct,
    ROUND(
        100.0 * (1 - SUM(churn)::NUMERIC / COUNT(*)),
        2
    ) AS retention_rate_pct
FROM staging_saas_churn;
SELECT
    plan_tier,
    COUNT(*) AS customers,
    SUM(churn) AS churned,
    ROUND(100.0 * SUM(churn) / COUNT(*), 2) AS churn_rate_pct
FROM staging_saas_churn
GROUP BY plan_tier
ORDER BY churn_rate_pct DESC;

SELECT
    tenure_bucket,
    COUNT(*) AS customers,
    SUM(churn) AS churned,
    ROUND(100.0 * SUM(churn) / COUNT(*), 2) AS churn_rate_pct
FROM staging_saas_churn
GROUP BY tenure_bucket
ORDER BY tenure_bucket;
SELECT
    ROUND(SUM(estimated_ltv)) AS revenue_at_risk
FROM staging_saas_churn
WHERE churn = 1;
SELECT
    CASE
        WHEN engagement_score < 200 THEN 'Low Engagement'
        WHEN engagement_score BETWEEN 200 AND 600 THEN 'Medium Engagement'
        ELSE 'High Engagement'
    END AS engagement_segment,
    COUNT(*) AS customers,
    SUM(churn) AS churned,
    ROUND(100.0 * SUM(churn) / COUNT(*), 2) AS churn_rate_pct
FROM staging_saas_churn
GROUP BY engagement_segment
ORDER BY churn_rate_pct DESC;


