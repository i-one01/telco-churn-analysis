
SELECT * FROM customers LIMIT 10;

SELECT COUNT(*) AS total_customers FROM customers;

SELECT COUNT(*) AS empty_total_charges
FROM customers
WHERE TRIM(TotalCharges) = '';

SELECT customerID, COUNT(*) AS cnt
FROM customers
GROUP BY customerID
HAVING cnt > 1;

--2 main KPI


SELECT
    COUNT(*) AS total_customers,
    SUM(Churn = 'Yes') AS churned_customers,
    ROUND(100.0 * SUM(Churn = 'Yes') / COUNT(*), 1) AS churn_rate_pct
FROM customers;

SELECT
    Churn,
    ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charge
FROM customers
GROUP BY Churn;

-- 33 churn segment

SELECT
    Contract,
    COUNT(*) AS customers,
    ROUND(100.0 * SUM(Churn = 'Yes') / COUNT(*), 1) AS churn_rate_pct
FROM customers
GROUP BY Contract
ORDER BY churn_rate_pct DESC;

SELECT
    PaymentMethod,
    COUNT(*) AS customers,
    ROUND(100.0 * SUM(Churn = 'Yes') / COUNT(*), 1) AS churn_rate_pct
FROM customers
GROUP BY PaymentMethod
ORDER BY churn_rate_pct DESC;

SELECT
    InternetService,
    COUNT(*) AS customers,
    ROUND(100.0 * SUM(Churn = 'Yes') / COUNT(*), 1) AS churn_rate_pct
FROM customers
GROUP BY InternetService
ORDER BY churn_rate_pct DESC;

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

SELECT
    SeniorCitizen,
    COUNT(*) AS customers,
    ROUND(100.0 * SUM(Churn = 'Yes') / COUNT(*), 1) AS churn_rate_pct
FROM customers
GROUP BY SeniorCitizen;

-- 4 export dashb (telco_clear)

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
