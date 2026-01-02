-- =========================================================
-- Project: Customer Churn Analysis
-- Database: customer_churn
-- Table: telco_churn
-- Description: Stores telecom customer churn data
-- =========================================================

DROP TABLE IF EXISTS telco_churn;

CREATE TABLE telco_churn (

    -- Primary Identifier
    customer_id TEXT PRIMARY KEY,

    -- Demographics
    gender TEXT CHECK (gender IN ('Male', 'Female')),
    senior_citizen INTEGER CHECK (senior_citizen IN (0, 1)),
    partner TEXT CHECK (partner IN ('Yes', 'No')),
    dependents TEXT CHECK (dependents IN ('Yes', 'No')),

    -- Tenure
    tenure_months INTEGER CHECK (tenure_months >= 0),

    -- Services
    phone_service TEXT,
    internet_service TEXT,
    online_security TEXT,
    online_backup TEXT,
    device_protection TEXT,
    tech_support TEXT,
    streaming_tv TEXT,
    streaming_movies TEXT,

    -- Contract & Billing
    contract TEXT CHECK (contract IN ('Month-to-month', 'One year', 'Two year')),
    paperless_billing TEXT CHECK (paperless_billing IN ('Yes', 'No')),
    payment_method TEXT,

    -- Charges
    monthly_charges NUMERIC(10,2) CHECK (monthly_charges >= 0),
    total_charges NUMERIC(12,2),

    -- Churn Information
    churn_label TEXT CHECK (churn_label IN ('Yes', 'No')),
    churn_value INTEGER CHECK (churn_value IN (0, 1)),
    churn_score INTEGER CHECK (churn_score BETWEEN 0 AND 100),
    churn_reason TEXT,

    -- Customer Value
    cltv NUMERIC(12,2) CHECK (cltv >= 0)
);

-- =========================================================
-- Indexes for Performance Optimization
-- =========================================================

CREATE INDEX idx_churn_label ON telco_churn(churn_label);
CREATE INDEX idx_contract ON telco_churn(contract);
CREATE INDEX idx_payment_method ON telco_churn(payment_method);
CREATE INDEX idx_tenure_months ON telco_churn(tenure_months);

-- =========================================================
-- Table & Column Documentation
-- =========================================================

COMMENT ON TABLE telco_churn IS 'Telecom customer churn dataset used for churn analysis';

COMMENT ON COLUMN telco_churn.customer_id IS 'Unique customer identifier';
COMMENT ON COLUMN telco_churn.tenure_months IS 'Customer tenure in months';
COMMENT ON COLUMN telco_churn.contract IS 'Type of customer contract';
COMMENT ON COLUMN telco_churn.monthly_charges IS 'Monthly subscription charges';
COMMENT ON COLUMN telco_churn.total_charges IS 'Total revenue generated from customer';
COMMENT ON COLUMN telco_churn.churn_label IS 'Indicates whether the customer churned';
COMMENT ON COLUMN telco_churn.churn_reason IS 'Reason provided for churn';
COMMENT ON COLUMN telco_churn.cltv IS 'Customer lifetime value';
