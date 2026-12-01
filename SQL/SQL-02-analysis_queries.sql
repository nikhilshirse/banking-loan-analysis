-- Banking Loan Application Analysis | PostgreSQL

-- 1. Data verify 
SELECT * FROM loan_data
LIMIT 10;


-- 2. Total Loan Applicants
SELECT COUNT(*) AS total_applicants
FROM loan_data;


-- 3. Loan Approval Count
SELECT Loan_Status, COUNT(*) AS total_applicants
FROM loan_data
GROUP BY Loan_Status;

-- 4. Loan Approval Percentage
SELECT Loan_Status,
    COUNT(*) AS total_applicants,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2) AS percentage
FROM loan_data
GROUP BY Loan_Status;


-- 5. Gender-wise Loan Status
SELECT Gender, Loan_Status, COUNT(*) AS total_applicants
FROM loan_data
GROUP BY Gender, Loan_Status
ORDER BY Gender, Loan_Status;


-- 6. Gender-wise Loan Approval Percentage
SELECT Gender,
    COUNT(*) AS total_applicants,
    SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) AS approved_loans,
    ROUND( SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2 ) AS approval_percentage
FROM loan_data
GROUP BY Gender;


-- 7. Education-wise Loan Approval Analysis
SELECT Education,
    COUNT(*) AS total_applicants,
    SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) AS approved_loans,
    ROUND( SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2 ) AS approval_percentage
FROM loan_data
GROUP BY Education;


-- 8. Married-wise Loan Approval Analysis
SELECT Married,
    COUNT(*) AS total_applicants,
    SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) AS approved_loans,
    ROUND( SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2 ) AS approval_percentage
FROM loan_data
GROUP BY Married;



-- 9. Dependents-wise Loan Approval Analysis
SELECT Dependents,
    COUNT(*) AS total_applicants,
    SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) AS approved_loans,
    ROUND( SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS approval_percentage
FROM loan_data
GROUP BY Dependents
ORDER BY Dependents;


-- 10. Self Employed-wise Loan Approval Analysis
SELECT Self_Employed,
    COUNT(*) AS total_applicants,
    SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) AS approved_loans,
    ROUND( SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),2) AS approval_percentage
FROM loan_data
GROUP BY Self_Employed;


-- 11. Property Area-wise Loan Approval Analysis
SELECT Property_Area,
    COUNT(*) AS total_applicants,
    SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) AS approved_loans,
    ROUND( SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),2) AS approval_percentage
FROM loan_data
GROUP BY Property_Area
ORDER BY approval_percentage DESC;


-- 12. Credit History-wise Loan Approval Analysis
SELECT Credit_History,
    COUNT(*) AS total_applicants,
    SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) AS approved_loans,
    ROUND( SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),2 ) AS approval_percentage
FROM loan_data
GROUP BY Credit_History
ORDER BY Credit_History;


-- 13. Average Applicant Income by Loan Status
SELECT Loan_Status,
    ROUND(AVG(ApplicantIncome), 2) AS average_income,
    MIN(ApplicantIncome) AS minimum_income,
    MAX(ApplicantIncome) AS maximum_income
FROM loan_data
GROUP BY Loan_Status;



-- 14. Average Coapplicant Income by Loan Status
SELECT Loan_Status,
    ROUND(AVG(CoapplicantIncome), 2) AS average_income,
    MIN(CoapplicantIncome) AS minimum_income,
    MAX(CoapplicantIncome) AS maximum_income
FROM loan_data
GROUP BY Loan_Status;


-- 15. Average Loan Amount by Loan Status
SELECT Loan_Status,
    ROUND(AVG(LoanAmount), 2) AS average_loan_amount,
    MIN(LoanAmount) AS minimum_loan_amount,
    MAX(LoanAmount) AS maximum_loan_amount
FROM loan_data
GROUP BY Loan_Status;


-- 16. Loan Amount Term Analysis
SELECT Loan_Amount_Term,
    COUNT(*) AS total_applicants,
    SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) AS approved_loans,
    ROUND( SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),2) AS approval_percentage
FROM loan_data
GROUP BY Loan_Amount_Term
ORDER BY Loan_Amount_Term;


-- 17. Overall Banking Loan Analysis Summary
SELECT COUNT(*) AS total_applicants,
    SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) AS approved_loans,
    SUM(CASE WHEN Loan_Status = 'N' THEN 1 ELSE 0 END) AS rejected_loans,
    ROUND( SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS approval_percentage
FROM loan_data;