/*
===============================================================================
BANK LOAN DATA ANALYSIS
SQL Query Script | MySQL 8.0

Dataset table: fin_data
Analysis period: 2021

This script contains:
A. Bank Loan Report - Summary KPIs
B. Bank Loan Report - Overview Analysis
C. 15 Business Questions

Notes:
- The MTD and PMTD queries below use December (12) and November (11),
  respectively, as in the accompanying analysis documentation.
- issue_date is assumed to be a DATE or DATETIME column.
- Run each SELECT statement independently to inspect its result.
===============================================================================
*/


/*=============================================================================
  A. BANK LOAN REPORT | SUMMARY
=============================================================================*/


/*-------------------------------
  1. KEY PERFORMANCE INDICATORS
--------------------------------*/

/* Total Loan Applications */
SELECT
    COUNT(id) AS Total_Loan_Applications
FROM fin_data;


/* MTD Loan Applications - December */
SELECT
    COUNT(id) AS MTD_Total_Applications
FROM fin_data
WHERE MONTH(issue_date) = 12;


/* PMTD Loan Applications - November */
SELECT
    COUNT(id) AS PMTD_Total_Applications
FROM fin_data
WHERE MONTH(issue_date) = 11;


/* Total Funded Amount */
SELECT
    SUM(loan_amount) AS Total_Funded_Amount
FROM fin_data;


/* MTD Total Funded Amount - December */
SELECT
    SUM(loan_amount) AS MTD_Total_Funded_Amount
FROM fin_data
WHERE MONTH(issue_date) = 12;


/* PMTD Total Funded Amount - November */
SELECT
    SUM(loan_amount) AS PMTD_Total_Funded_Amount
FROM fin_data
WHERE MONTH(issue_date) = 11;


/* Total Amount Received */
SELECT
    SUM(total_payment) AS Total_Amount_Received
FROM fin_data;


/* MTD Total Amount Received - December */
SELECT
    SUM(total_payment) AS MTD_Total_Amount_Received
FROM fin_data
WHERE MONTH(issue_date) = 12;


/* PMTD Total Amount Received - November */
SELECT
    SUM(total_payment) AS PMTD_Total_Amount_Received
FROM fin_data
WHERE MONTH(issue_date) = 11;


/* Average Interest Rate */
SELECT
    AVG(int_rate) * 100 AS Avg_Interest_Rate
FROM fin_data;


/* MTD Average Interest Rate - December */
SELECT
    AVG(int_rate) * 100 AS MTD_Avg_Interest_Rate
FROM fin_data
WHERE MONTH(issue_date) = 12;


/* PMTD Average Interest Rate - November */
SELECT
    AVG(int_rate) * 100 AS PMTD_Avg_Interest_Rate
FROM fin_data
WHERE MONTH(issue_date) = 11;


/* Average Debt-to-Income Ratio (DTI) */
SELECT
    AVG(dti) * 100 AS Avg_DTI
FROM fin_data;


/* MTD Average DTI - December */
SELECT
    AVG(dti) * 100 AS MTD_Avg_DTI
FROM fin_data
WHERE MONTH(issue_date) = 12;


/* PMTD Average DTI - November */
SELECT
    AVG(dti) * 100 AS PMTD_Avg_DTI
FROM fin_data
WHERE MONTH(issue_date) = 11;


/*-------------------------------
  2. GOOD LOAN ISSUED
--------------------------------*/

/* Good Loan Percentage */
SELECT
    COUNT(CASE
              WHEN loan_status IN ('Fully Paid', 'Current') THEN id
          END) * 100.0
        / COUNT(id) AS Good_Loan_Percentage
FROM fin_data;


/* Good Loan Applications */
SELECT
    COUNT(id) AS Good_Loan_Applications
FROM fin_data
WHERE loan_status IN ('Fully Paid', 'Current');


/* Good Loan Funded Amount */
SELECT
    SUM(loan_amount) AS Good_Loan_Funded_Amount
FROM fin_data
WHERE loan_status IN ('Fully Paid', 'Current');


/* Good Loan Amount Received */
SELECT
    SUM(total_payment) AS Good_Loan_Amount_Received
FROM fin_data
WHERE loan_status IN ('Fully Paid', 'Current');


/*-------------------------------
  3. BAD LOAN ISSUED
--------------------------------*/

/* Bad Loan Percentage */
SELECT
    COUNT(CASE
              WHEN loan_status = 'Charged Off' THEN id
          END) * 100.0
        / COUNT(id) AS Bad_Loan_Percentage
FROM fin_data;


/* Bad Loan Applications */
SELECT
    COUNT(id) AS Bad_Loan_Applications
FROM fin_data
WHERE loan_status = 'Charged Off';


/* Bad Loan Funded Amount */
SELECT
    SUM(loan_amount) AS Bad_Loan_Funded_Amount
FROM fin_data
WHERE loan_status = 'Charged Off';


/* Bad Loan Amount Received */
SELECT
    SUM(total_payment) AS Bad_Loan_Amount_Received
FROM fin_data
WHERE loan_status = 'Charged Off';


/*-------------------------------
  4. LOAN STATUS ANALYSIS
--------------------------------*/

/* Overall Loan Status */
SELECT
    loan_status,
    COUNT(id) AS Loan_Count,
    SUM(total_payment) AS Total_Amount_Received,
    SUM(loan_amount) AS Total_Funded_Amount,
    AVG(int_rate) * 100 AS Interest_Rate,
    AVG(dti) * 100 AS DTI
FROM fin_data
GROUP BY loan_status;


/* MTD Loan Status - December */
SELECT
    loan_status,
    SUM(total_payment) AS MTD_Total_Amount_Received,
    SUM(loan_amount) AS MTD_Total_Funded_Amount
FROM fin_data
WHERE MONTH(issue_date) = 12
GROUP BY loan_status;


/*=============================================================================
  B. BANK LOAN REPORT | OVERVIEW
=============================================================================*/


/*-------------------------------
  1. MONTHLY ANALYSIS
--------------------------------*/

SELECT
    MONTH(issue_date) AS Month_Number,
    MONTHNAME(issue_date) AS Month_Name,
    COUNT(id) AS Total_Loan_Applications,
    SUM(loan_amount) AS Total_Funded_Amount,
    SUM(total_payment) AS Total_Amount_Received
FROM fin_data
GROUP BY
    MONTH(issue_date),
    MONTHNAME(issue_date)
ORDER BY
    MONTH(issue_date);


/*-------------------------------
  2. STATE-WISE ANALYSIS
--------------------------------*/

SELECT
    address_state AS State,
    COUNT(id) AS Total_Loan_Applications,
    SUM(loan_amount) AS Total_Funded_Amount,
    SUM(total_payment) AS Total_Amount_Received
FROM fin_data
GROUP BY address_state
ORDER BY address_state;


/*-------------------------------
  3. LOAN TERM ANALYSIS
--------------------------------*/

SELECT
    term AS Term,
    COUNT(id) AS Total_Loan_Applications,
    SUM(loan_amount) AS Total_Funded_Amount,
    SUM(total_payment) AS Total_Amount_Received
FROM fin_data
GROUP BY term
ORDER BY term;


/*-------------------------------
  4. EMPLOYEE LENGTH ANALYSIS
--------------------------------*/

SELECT
    emp_length AS Employee_Length,
    COUNT(id) AS Total_Loan_Applications,
    SUM(loan_amount) AS Total_Funded_Amount,
    SUM(total_payment) AS Total_Amount_Received
FROM fin_data
GROUP BY emp_length
ORDER BY emp_length;


/*-------------------------------
  5. LOAN PURPOSE ANALYSIS
--------------------------------*/

SELECT
    purpose AS Loan_Purpose,
    COUNT(id) AS Total_Loan_Applications,
    SUM(loan_amount) AS Total_Funded_Amount,
    SUM(total_payment) AS Total_Amount_Received
FROM fin_data
GROUP BY purpose
ORDER BY purpose;


/*-------------------------------
  6. HOME OWNERSHIP ANALYSIS
--------------------------------*/

SELECT
    home_ownership AS Home_Ownership,
    COUNT(id) AS Total_Loan_Applications,
    SUM(loan_amount) AS Total_Funded_Amount,
    SUM(total_payment) AS Total_Amount_Received
FROM fin_data
GROUP BY home_ownership
ORDER BY home_ownership;


/*=============================================================================
  C. TOP 15 BUSINESS QUESTIONS | ANALYSIS
=============================================================================*/


/* 1. How many total loans have been issued? */

SELECT
    COUNT(id) AS Total_Loan_Applications
FROM fin_data;


/* 2. What is the total amount of money we have lent? */

SELECT
    SUM(loan_amount) AS Total_Money_Lent
FROM fin_data;


/* 3. What is the average loan amount issued? */

SELECT
    AVG(loan_amount) AS Avg_Loan_Amount
FROM fin_data;


/* 4. Which loan purpose has the highest number of applications? */

SELECT
    purpose,
    COUNT(id) AS Loan_Count
FROM fin_data
GROUP BY purpose
ORDER BY Loan_Count DESC
LIMIT 1;


/* 5. Which loan grade has the highest average interest rate? */

SELECT
    grade,
    ROUND(AVG(int_rate) * 100, 2) AS Avg_Interest_Rate
FROM fin_data
GROUP BY grade
ORDER BY Avg_Interest_Rate DESC
LIMIT 1;


/* 6. Which states have the highest number of borrowers? */

SELECT
    address_state,
    COUNT(DISTINCT member_id) AS Total_Borrowers
FROM fin_data
GROUP BY address_state
ORDER BY Total_Borrowers DESC;


/* 7. How many loans are Fully Paid, Current and Charged Off? */

SELECT
    loan_status,
    COUNT(id) AS Count_Of_Loans_Issued
FROM fin_data
GROUP BY loan_status
ORDER BY Count_Of_Loans_Issued DESC;


/* 8. What percentage of total loans have been Charged Off? */

SELECT
    ROUND(
        SUM(CASE
                WHEN loan_status = 'Charged Off' THEN 1
                ELSE 0
            END) * 100.0 / COUNT(id),
        2
    ) AS Percentage_Of_Loans_Charged_Off
FROM fin_data;


/* 9. Which loan purpose has the highest default rate? */

SELECT
    purpose,
    ROUND(
        SUM(CASE
                WHEN loan_status = 'Charged Off' THEN 1
                ELSE 0
            END) * 100.0 / COUNT(id),
        2
    ) AS Default_Rate_Percentage
FROM fin_data
GROUP BY purpose
ORDER BY Default_Rate_Percentage DESC
LIMIT 1;


/* 10. Which employment category has the highest average loan amount? */

SELECT
    emp_length,
    ROUND(AVG(loan_amount), 2) AS Avg_Loan_Amount
FROM fin_data
GROUP BY emp_length
ORDER BY Avg_Loan_Amount DESC
LIMIT 1;


/* 11. How much money have we received in total from borrowers? */

SELECT
    SUM(total_payment) AS Total_Payment_Received
FROM fin_data;


/* 12. Which loan term (36 or 60 months) has the highest total lending amount? */

SELECT
    term,
    SUM(loan_amount) AS Total_Amount
FROM fin_data
GROUP BY term
ORDER BY Total_Amount DESC;


/* 13. What are the top 10 largest loans issued, along with their repayment status? */

SELECT
    id,
    purpose,
    loan_amount,
    loan_status
FROM fin_data
ORDER BY loan_amount DESC
LIMIT 10;


/* 14. Which loan grades have the highest default rates? */

SELECT
    grade,
    ROUND(
        SUM(CASE
                WHEN loan_status = 'Charged Off' THEN 1
                ELSE 0
            END) * 100.0 / COUNT(id),
        2
    ) AS Default_Rate
FROM fin_data
GROUP BY grade
ORDER BY Default_Rate DESC;


/* 15. How has the total amount of loans issued changed month by month? */

SELECT
    DATE_FORMAT(issue_date, '%Y-%m') AS Loan_Month,
    MONTHNAME(issue_date) AS Month_Name,
    SUM(loan_amount) AS Total_Funded_Amount
FROM fin_data
GROUP BY
    Loan_Month,
    Month_Name
ORDER BY
    Loan_Month;


/*=============================================================================
  END OF BANK LOAN DATA ANALYSIS
=============================================================================*/
