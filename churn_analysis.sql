-- ====================================================================
-- CUSTOMER CHURN & RETENTION ANALYSIS
-- Author: Shanmitha
-- Dataset: Telecom Customer Churn (7,043 records)
-- Purpose: Quantify churn rate, lost revenue (MRR), and segment risk
-- ====================================================================

-- --------------------------------------------------------------------
-- 1. OVERALL CHURN KPI BASELINE
-- --------------------------------------------------------------------
SELECT 
    COUNT(customerID) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS total_churned,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(customerID), 
        2
    ) AS churn_rate_pct,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN MonthlyCharges ELSE 0 END), 2) AS monthly_revenue_lost,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN MonthlyCharges ELSE 0 END) * 12, 2) AS annual_revenue_lost
FROM customers;


-- --------------------------------------------------------------------
-- 2. CHURN RATE & REVENUE LOSS BY CONTRACT TYPE
-- Finding: Month-to-month contracts represent >88% of lost revenue.
-- --------------------------------------------------------------------
SELECT 
    Contract,
    COUNT(customerID) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(customerID), 
        2
    ) AS churn_rate_pct,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN MonthlyCharges ELSE 0 END), 2) AS lost_monthly_charges
FROM customers
GROUP BY Contract
ORDER BY lost_monthly_charges DESC;


-- --------------------------------------------------------------------
-- 3. CHURN BY TENURE COHORTS (THE ONBOARDING CLIFF)
-- Finding: 47% churn rate within the first 12 months.
-- --------------------------------------------------------------------
SELECT 
    CASE 
        WHEN tenure <= 12 THEN '01. 0 - 12 Months (Onboarding)'
        WHEN tenure <= 24 THEN '02. 13 - 24 Months'
        WHEN tenure <= 48 THEN '03. 25 - 48 Months'
        ELSE '04. 49 - 72 Months (Loyal)'
    END AS tenure_cohort,
    COUNT(customerID) AS customer_count,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(customerID), 
        2
    ) AS churn_rate_pct
FROM customers
GROUP BY tenure_cohort
ORDER BY tenure_cohort;


-- --------------------------------------------------------------------
-- 4. PROACTIVE RETENTION: ACTIVE CUSTOMER RISK SCORING (CTE)
-- Identifies active customers currently at highest risk of leaving.
-- --------------------------------------------------------------------
WITH Customer_Risk_Profiles AS (
    SELECT 
        customerID,
        tenure,
        Contract,
        MonthlyCharges,
        TechSupport,
        PaymentMethod,
        CASE 
            WHEN Contract = 'Month-to-month' AND tenure <= 12 AND TechSupport = 'No' THEN 'High Risk'
            WHEN Contract = 'Month-to-month' OR tenure <= 12 THEN 'Medium Risk'
            ELSE 'Low Risk'
        END AS risk_category
    FROM customers
    WHERE Churn = 'No' -- Targeting ACTIVE accounts for intervention
)
SELECT 
    risk_category,
    COUNT(*) AS active_customers,
    ROUND(SUM(MonthlyCharges), 2) AS mrr_at_risk
FROM Customer_Risk_Profiles
GROUP BY risk_category
ORDER BY mrr_at_risk DESC;
