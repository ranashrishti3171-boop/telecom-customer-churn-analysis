USE telecom_project;
USE telecom_project;

-- 1. Executive KPI Summary (Overall Churn Rate & MRR Lost)
SELECT 
    COUNT(*) AS total_customers,
    SUM(Churn_Flag) AS churned_customers,
    ROUND(AVG(Churn_Flag) * 100, 2) AS churn_rate_pct,
    ROUND(SUM(MonthlyCharges), 2) AS total_monthly_revenue,
    ROUND(SUM(CASE WHEN Churn_Flag = 1 THEN MonthlyCharges ELSE 0 END), 2) AS monthly_revenue_lost
FROM telco_churn;

-- 2. Churn Rate by Contract Type & Tenure Cohort
SELECT 
    Contract,
    Tenure_Group,
    COUNT(*) AS total_customers,
    SUM(Churn_Flag) AS churned_customers,
    ROUND(AVG(Churn_Flag) * 100, 2) AS churn_rate_pct,
    ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charges
FROM telco_churn
GROUP BY Contract, Tenure_Group
ORDER BY Contract, churn_rate_pct DESC;

-- 3. Internet Service & Tech Support Impact on Retention
SELECT 
    InternetService,
    TechSupport,
    COUNT(*) AS total_users,
    ROUND(AVG(Churn_Flag) * 100, 2) AS churn_rate_pct,
    ROUND(SUM(CASE WHEN Churn_Flag = 1 THEN MonthlyCharges ELSE 0 END), 2) AS mrr_lost
FROM telco_churn
WHERE InternetService != 'No'
GROUP BY InternetService, TechSupport
ORDER BY churn_rate_pct DESC;

-- 4. Payment Method & Paperless Billing Friction Analysis
SELECT 
    PaymentMethod,
    PaperlessBilling,
    COUNT(*) AS total_customers,
    ROUND(AVG(Churn_Flag) * 100, 2) AS churn_rate_pct
FROM telco_churn
GROUP BY PaymentMethod, PaperlessBilling
ORDER BY churn_rate_pct DESC;

-- 5. CTE + Window Functions: Top High-Value At-Risk Customers (Retention List)
WITH HighRiskPool AS (
    SELECT 
        customerID,
        Contract,
        InternetService,
        PaymentMethod,
        tenure,
        MonthlyCharges,
        Total_Services,
        NTILE(4) OVER (ORDER BY MonthlyCharges DESC) AS spend_quartile,
        RANK() OVER (ORDER BY MonthlyCharges DESC) AS spend_rank
    FROM telco_churn
    WHERE Churn_Flag = 0
      AND Contract = 'Month-to-month'
      AND tenure <= 12
)
SELECT 
    spend_rank,
    customerID,
    Contract,
    InternetService,
    tenure,
    MonthlyCharges,
    Total_Services
FROM HighRiskPool
WHERE spend_quartile = 1
LIMIT 25;

-- 6. Analytical View for Executive Reporting
CREATE OR REPLACE VIEW vw_telecom_churn_summary AS
SELECT 
    Contract,
    InternetService,
    PaymentMethod,
    Tenure_Group,
    COUNT(*) AS total_customers,
    SUM(Churn_Flag) AS churned_customers,
    ROUND(AVG(Churn_Flag) * 100, 2) AS churn_rate_pct,
    ROUND(SUM(CASE WHEN Churn_Flag = 1 THEN MonthlyCharges ELSE 0 END), 2) AS monthly_revenue_lost
FROM telco_churn
GROUP BY Contract, InternetService, PaymentMethod, Tenure_Group;
