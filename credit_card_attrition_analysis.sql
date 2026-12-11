SELECT
    COUNT(*) AS total_customers,
    SUM(CASE
        WHEN Attrition_Flag = 'Attrited Customer'
        THEN 1 ELSE 0
    END) AS churned_customers,
    SUM(CASE
        WHEN Attrition_Flag = 'Existing Customer'
        THEN 1 ELSE 0
    END) AS existing_customers,
    ROUND(AVG(Customer_Age), 1) AS avg_customer_age,
    ROUND(AVG(Credit_Limit), 2) AS avg_credit_limit,
    ROUND(AVG(Avg_Utilization_Ratio), 3) AS avg_utilization
FROM bank_churn;