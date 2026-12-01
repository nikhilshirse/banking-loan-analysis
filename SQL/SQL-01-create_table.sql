-- PostgreSQL table for the cleaned dataset.

CREATE TABLE IF NOT EXISTS loan_data (
    loan_id VARCHAR(30) PRIMARY KEY,
    gender VARCHAR(20),
    married VARCHAR(10),
    dependents VARCHAR(10),
    education VARCHAR(30),
    self_employed VARCHAR(10),
    applicantincome NUMERIC(14,2),
    coapplicantincome NUMERIC(14,2),
    loanamount NUMERIC(14,2),
    loan_amount_term NUMERIC(10,2),
    credit_history NUMERIC(3,1),
    property_area VARCHAR(30),
    loan_status VARCHAR(5),
    total_income NUMERIC(14,2),
    loan_income_ratio NUMERIC(12,6),
    approval_flag INTEGER,
    income_category VARCHAR(30)
);

