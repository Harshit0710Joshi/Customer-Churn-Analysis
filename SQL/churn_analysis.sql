SELECT COUNT(*) AS total_customers
FROM clean_churn_data;

SELECT COUNT(*) AS churned_customers
FROM clean_churn_data
WHERE churn_label = 'Yes';

SELECT
    ROUND(
        (SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END)::NUMERIC
        / COUNT(*)) * 100, 2
    ) AS churn_rate_percentage
FROM clean_churn_data;

SELECT
    contract,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        (SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END)::NUMERIC
        / COUNT(*)) * 100, 2
    ) AS churn_rate_percentage
FROM clean_churn_data
GROUP BY contract
ORDER BY churn_rate_percentage DESC;

SELECT
    payment_method,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        (SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END)::NUMERIC
        / COUNT(*)) * 100, 2
    ) AS churn_rate_percentage
FROM clean_churn_data
GROUP BY payment_method
ORDER BY churn_rate_percentage DESC;

SELECT
    senior_citizen,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        (SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END)::NUMERIC
        / COUNT(*)) * 100, 2
    ) AS churn_rate_percentage
FROM clean_churn_data
GROUP BY senior_citizen;

SELECT
    churn_label,
    ROUND(AVG(tenure_months), 1) AS avg_tenure_months
FROM clean_churn_data
GROUP BY churn_label;

SELECT
    churn_label,
    ROUND(AVG(monthly_charges), 2) AS avg_monthly_charges
FROM clean_churn_data
GROUP BY churn_label;

SELECT
    ROUND(SUM(total_charges), 2) AS revenue_at_risk
FROM clean_churn_data
WHERE churn_label = 'Yes';

SELECT
    churn_label,
    ROUND(AVG(cltv), 2) AS avg_cltv
FROM clean_churn_data
GROUP BY churn_label;

SELECT
    contract,
    payment_method,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        (SUM(CASE WHEN churn_label = 'Yes' THEN 1 ELSE 0 END)::NUMERIC
        / COUNT(*)) * 100, 2
    ) AS churn_rate_percentage
FROM clean_churn_data
GROUP BY contract, payment_method
HAVING COUNT(*) > 50
ORDER BY churn_rate_percentage DESC;
