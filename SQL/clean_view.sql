CREATE OR REPLACE VIEW clean_churn_data AS
SELECT
    customer_id,
    gender,
    senior_citizen,
    quarter,
    dependents,
    tenure_in_months,
    contract,
    payment_method,
    monthly_charge,
    total_charges,
    churn_label,
    churn_reason,
    cltv
FROM telco_churn;

SELECT * FROM clean_churn_data LIMIT 5;
