# Banking Loan Analysis using Python, SQL & Power BI

## Project Overview

This project focuses on analyzing banking loan applicant data to understand loan approval and rejection patterns. Python is used for data cleaning and exploratory data analysis, PostgreSQL for SQL-based analysis, and Power BI for creating an interactive dashboard.

## Objectives

- Clean and prepare loan applicant data.
- Analyze loan approval and rejection trends.
- Identify patterns based on applicant demographics and financial information.
- Create an interactive dashboard to visualize key insights.

## Tools & Technologies

- Python:Pandas, NumPy, Matplotlib, Seaborn
- Jupyter Notebook: Data analysis
- PostgreSQL: SQL queries and analysis
- Power BI: Interactive dashboard
- Microsoft Excel: Dataset viewing

## Dataset Information

- Total Records: 614
- Total Columns: 13 (after removing 3 empty columns)
- Target Variable: Loan_Status
- Approved: 422
- Rejected: 192

## Project Workflow

### 1. Python – Data Cleaning & EDA

- Loaded and explored the loan dataset.
- Removed unnecessary empty columns.
- Handled missing values using mode and median imputation.
- Performed exploratory data analysis.
- Created visualizations to understand applicant and loan characteristics.

### 2. PostgreSQL – SQL Analysis

- Created a database and imported the cleaned dataset.
- Performed SQL queries to analyze:
  - Overall loan approval and rejection.
  - Gender-wise loan status.
  - Education-wise loan status.
  - Marital status and dependents analysis.
  - Property area and credit history analysis.
  - Applicant income and loan amount analysis.

### 3. Power BI – Dashboard

- Created KPI cards for total applicants, approved loans, rejected loans, and approval percentage.
- Created charts for loan status, gender, education, property area, credit history, and marital status.
- Added interactive slicers for Gender, Education, and Property Area.

## Key Insights

- Total applicants: 614.
- Approved loans: 422.
- Rejected loans: 192.
- Overall loan approval rate: 68.73%.
- Semiurban applicants had the highest approval rate at 76.82%.
- Applicants with Credit History = 1 had an approval rate of 79.05%.

## Project Files

- `Python/` – Jupyter Notebook and analysis files.
- `Dataset/` – Raw and cleaned datasets.
- `SQL/` – PostgreSQL SQL analysis queries.
- `PowerBI/` – Power BI dashboard file.

## Conclusion

This project demonstrates the use of Python, PostgreSQL, and Power BI to perform end-to-end banking loan data analysis. It helps identify patterns associated with loan approval and rejection through data cleaning, SQL analysis, and interactive visualizations.

## Author

## Nikhil Shirse

Skills: Python | SQL | PostgreSQL | Power BI | Data Analysis
