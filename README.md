# Bank Loan Data Analysis | SQL & Excel

## Project Overview

An end-to-end Bank Loan Data Analysis project using **MySQL and Microsoft Excel** to evaluate lending performance, analyse loan portfolio quality, identify repayment trends, and derive meaningful business insights from loan application data.

The project combines SQL-based data analysis with interactive Excel dashboards to explore key financial KPIs and borrower segments.

## Project Objectives

- Monitor overall loan application and funding performance.
- Analyse good loans, bad loans and repayment patterns.
- Identify trends in lending activity across different borrower segments.
- Evaluate loan distribution based on state, loan purpose, employment length and loan term.
- Generate actionable insights to support data-driven lending decisions.

## Tools & Technologies

- **SQL:** MySQL 8.0
- **Spreadsheet Analysis:** Microsoft Excel
- **Excel Features:** Pivot Tables, Pivot Charts, Slicers and Filters
- **Analysis Techniques:** Data Aggregation, KPI Analysis, Business Analysis and Data Visualization

## Project Components

### 1. SQL Analysis

Performed SQL-based analysis using MySQL 8.0 to examine loan portfolio performance and answer business-oriented questions.

**Key Analysis Areas:**

- Summary KPIs: Total Loan Applications, Funded Amount, Amount Received, Average Interest Rate and DTI.
- Good Loan and Bad Loan Analysis.
- Loan Status Analysis.
- Monthly Lending Performance.
- State-wise Loan Distribution.
- Loan Term and Employment Length Analysis.
- Loan Purpose and Home Ownership Analysis.

**Business Questions:**

Developed and answered 15 business-oriented questions using SQL, covering:

1. Total loan applications.
2. Total amount of money lent.
3. Average loan amount.
4. Loan purpose with the highest application volume.
5. Loan grade with the highest average interest rate.
6. State-wise borrower distribution.
7. Loan status distribution.
8. Percentage of loans charged off.
9. Loan purpose with the highest default rate.
10. Employment category with the highest average loan amount.
11. Total amount received from borrowers.
12. Lending amount by loan term.
13. Top 10 largest loans and their repayment status.
14. Default rates across loan grades.
15. Monthly changes in total loan funding.

**SQL Resources:**

- [MySQL Query Script](SQL/Bank_Loan_Analysis.sql)
- [SQL Query Documentation (PDF)](SQL/Query_Documentation.pdf)

### 2. Excel Dashboard Analysis

Developed two interactive dashboards to monitor and visualize loan performance.

#### Summary Dashboard

![Summary Dashboard](Images/Summary_Dashboard.PNG)

**Key Metrics and Analysis:**

- Total Loan Applications, Funded Amount and Amount Received.
- Average Interest Rate and Debt-to-Income Ratio (DTI).
- Month-to-Date (MTD) and Month-over-Month (MoM) performance comparisons.
- Good Loan vs. Bad Loan analysis.
- Loan status performance breakdown.

#### Overview Dashboard

![Overview Dashboard](Images/Overview_Dashboard.PNG)

**Key Analysis Areas:**

- Monthly lending trends.
- State-wise loan distribution.
- Loan term analysis.
- Employee length analysis.
- Loan purpose breakdown.
- Home ownership analysis.

## Key Business Insights

- Analysed **38,576 loan applications**.
- Good loans accounted for **86.18%** of total applications.
- Bad loans accounted for **13.82%** of total applications.
- Debt consolidation was the leading loan purpose by application volume.
- 36-month loan terms accounted for a larger share of applications than 60-month terms.

## Dataset Information

- **Source:** Data Tutorials
- **Domain:** Banking & Financial Services
- **Analysis Period:** 2021
- **Total Records:** 38,576 loan applications

## Repository Structure

```text
Bank-Loan-Analysis-SQL-Excel/
│
├── Dataset/
│   └── financial_loan_data.xlsx
│
├── Excel/
│   └── Bank_Loan_Analysis.xlsx
│
├── SQL/
│   ├── Bank_Loan_Analysis.sql
│   └── Query_Documentation.pdf
│
├── Images/
│   ├── Summary_Dashboard.PNG
│   └── Overview_Dashboard.PNG
│
└── README.md
```

## How to Use

### SQL Analysis

1. Set up MySQL 8.0 and create the required database.
2. Import the loan dataset into a table named `fin_data`.
3. Open `Bank_Loan_Analysis.sql` in MySQL Workbench.
4. Execute the queries to explore loan performance and answer business questions.
5. Refer to the SQL documentation for query explanations and output screenshots.

### Excel Dashboard

1. Download the Excel workbook from the repository.
2. Open it in Microsoft Excel.
3. Navigate through the Summary and Overview dashboards.
4. Use interactive slicers and filters to explore loan data.

## Project Attribution

Developed as a hands-on data analytics project using learning resources and project guidance from **Data Tutorials**.

## Author

**Sarthak Pant**

- [GitHub](https://github.com/sarthakpant-data)
- [LinkedIn](https://www.linkedin.com/in/sarthak-pant)
