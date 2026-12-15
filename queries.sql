-- Telco Customer Churn Analysis (SQLite)
-- Table name: customers
-- Write your own short comment under each query after you see the result.

-- ============================================
-- 1. DATA CHECK
-- ============================================

-- 1.1 First rows
SELECT * FROM customers LIMIT 10;

-- 1.2 Number of customers
SELECT COUNT(*) AS total_customers FROM customers;

-- 1.3 Empty values in TotalCharges (known problem in this dataset)
SELECT COUNT(*) AS empty_total_charges
FROM customers
WHERE TRIM(TotalCharges) = '';

-- 1.4 Duplicate customer IDs (should be 0)
SELECT customerID, COUNT(*) AS cnt
FROM customers
GROUP BY customerID
HAVING cnt > 1;

-- ============================================
-- 2. MAIN KPIs
-- ============================================

-- 2.1 Overall churn rate (%)
SELECT
    COUNT(*) AS total_customers,
    SUM(Churn = 'Yes') AS churned_customers,
    ROUND(100.0 * SUM(Churn = 'Yes') / COUNT(*), 1) AS churn_rate_pct
FROM customers;

-- 2.2 Average monthly charge: churned vs. not churned
SELECT
    Churn,
    ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charge
FROM customers
GROUP BY Churn;

-- ============================================
-- 3. CHURN BY SEGMENT
-- ============================================

-- 3.1 By contract type
SELECT
    Contract,
    COUNT(*) AS customers,
    ROUND(100.0 * SUM(Churn = 'Yes') / COUNT(*), 1) AS churn_rate_pct
FROM customers
GROUP BY Contract
ORDER BY churn_rate_pct DESC;

-- 3.2 By payment method
SELECT
    PaymentMethod,
    COUNT(*) AS customers,
    ROUND(100.0 * SUM(Churn = 'Yes') / COUNT(*), 1) AS churn_rate_pct
FROM customers
GROUP BY PaymentMethod
ORDER BY churn_rate_pct DESC;

-- 3.3 By internet service
SELECT
    InternetService,
    COUNT(*) AS customers,
    ROUND(100.0 * SUM(Churn = 'Yes') / COUNT(*), 1) AS churn_rate_pct
FROM customers
GROUP BY InternetService
ORDER BY churn_rate_pct DESC;

-- 3.4 By tenure group (how long the customer stays)
SELECT
    CASE
        WHEN tenure <= 12 THEN '0-12 months'
        WHEN tenure <= 24 THEN '13-24 months'
        WHEN tenure <= 48 THEN '25-48 months'
        ELSE '49+ months'
    END AS tenure_group,
    COUNT(*) AS customers,
    ROUND(100.0 * SUM(Churn = 'Yes') / COUNT(*), 1) AS churn_rate_pct
FROM customers
GROUP BY tenure_group
ORDER BY MIN(tenure);

-- 3.5 By senior citizen (0 = no, 1 = yes)
SELECT
    SeniorCitizen,
    COUNT(*) AS customers,
    ROUND(100.0 * SUM(Churn = 'Yes') / COUNT(*), 1) AS churn_rate_pct
FROM customers
GROUP BY SeniorCitizen;

-- ============================================
-- 4. EXPORT FOR DASHBOARD
-- ============================================

-- Clean table for Tableau / Looker Studio / Power BI
-- (in DB Browser: run this query, then "Save the results view" > "Export to CSV")
SELECT
    customerID,
    gender,
    SeniorCitizen,
    tenure,
    Contract,
    PaymentMethod,
    InternetService,
    MonthlyCharges,
    CAST(NULLIF(TRIM(TotalCharges), '') AS REAL) AS TotalCharges,
    Churn
FROM customers;
