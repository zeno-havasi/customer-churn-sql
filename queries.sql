-- Customer churn analysis queries (SQLite).
-- Run after schema.sql and loading the data.

-- 1. Overall churn rate
SELECT
    COUNT(*)                                              AS customers,
    SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END)        AS churned,
    ROUND(100.0 * AVG(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END), 1) AS churn_rate_pct
FROM customers;

-- 2. Churn rate by contract type
SELECT
    contract,
    COUNT(*) AS customers,
    ROUND(100.0 * AVG(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END), 1) AS churn_rate_pct
FROM customers
GROUP BY contract
ORDER BY churn_rate_pct DESC;

-- 3. Churn rate by tenure band
SELECT
    CASE
        WHEN tenure_months < 12 THEN '0-11 months'
        WHEN tenure_months < 24 THEN '12-23 months'
        WHEN tenure_months < 48 THEN '24-47 months'
        ELSE '48+ months'
    END AS tenure_band,
    COUNT(*) AS customers,
    ROUND(100.0 * AVG(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END), 1) AS churn_rate_pct
FROM customers
GROUP BY tenure_band
ORDER BY MIN(tenure_months);

-- 4. Average monthly charges: churned vs. stayed
SELECT
    churn,
    COUNT(*) AS customers,
    ROUND(AVG(monthly_charges), 2) AS avg_monthly_charges
FROM customers
GROUP BY churn;

-- 5. Churn by internet service and payment method (groups with at least 2 customers)
SELECT
    internet_service,
    payment_method,
    COUNT(*) AS customers,
    ROUND(100.0 * AVG(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END), 1) AS churn_rate_pct
FROM customers
GROUP BY internet_service, payment_method
HAVING COUNT(*) >= 2
ORDER BY churn_rate_pct DESC;

-- 6. Monthly revenue lost to churn
SELECT
    ROUND(SUM(monthly_charges), 2) AS lost_monthly_revenue
FROM customers
WHERE churn = 'Yes';

-- 7. Active high-risk customers: month-to-month, under 12 months, above-average charges
SELECT
    customer_id,
    tenure_months,
    monthly_charges
FROM customers
WHERE churn = 'No'
  AND contract = 'Month-to-month'
  AND tenure_months < 12
  AND monthly_charges > (SELECT AVG(monthly_charges) FROM customers)
ORDER BY monthly_charges DESC;
