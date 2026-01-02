UPDATE telco_churn
SET total_charges = NULL
WHERE total_charges IS NULL;

UPDATE telco_churn
SET total_charges = monthly_charge * tenure_in_months
WHERE total_charges IS NULL;

UPDATE telco_churn
SET
    churn_label = TRIM(churn_label),
    contract = TRIM(contract),
    payment_method = TRIM(payment_method);

UPDATE telco_churn
SET churn_label = INITCAP(churn_label);

SELECT DISTINCT churn_label FROM telco_churn;