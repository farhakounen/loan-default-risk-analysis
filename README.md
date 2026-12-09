# *LOAN DEFAULT RISK ANALYSIS*

## Project Overview

The Loan Default Risk Analysis project focuses on analysing historical loan application and borrower data to identify patterns and factors associated with loan defaults.

The project uses PostgreSQL for data analysis and Power BI for interactive dashboard development. It explores borrower characteristics, loan attributes, repayment behaviour, and default patterns to identify borrower segments that may require closer risk monitoring.

## Problem Statement

Loan defaults can affect the performance and risk exposure of a lending portfolio. Understanding the borrower and loan characteristics associated with higher default rates can help financial institutions identify areas that require closer monitoring.

This project analyses historical loan application and borrower data to identify patterns associated with loan defaults and generate meaningful insights that can support better-informed lending and credit-risk decisions.

## Project Objectives

- Analyse overall loan portfolio performance and default rates.
- Identify borrower characteristics associated with higher default rates.
- Examine the relationship between credit score, DTI ratio, income, and loan defaults.
- Analyse how loan purpose, interest rates, and loan terms relate to default behaviour.
- Compare repayment patterns between single-loan and repeat borrowers.
- Present key findings through an interactive Power BI dashboard.

## Tools & Technologies

- SQL (PostgreSQL): Data validation, querying, and analysis.
- pgAdmin 4: SQL query execution and database management.
- Power BI: Interactive dashboard development and visualisation.
- CSV: Source datasets.

Dataset Description

The project uses two datasets connected through the "Borrower ID" column.

1. Loan Applications Dataset

- 601 loan records
- 12 columns
- Contains loan amount, term, interest rate, monthly payment, DTI ratio, loan status, days delinquent, and default status.

2. Borrower Profiles Dataset

- 500 borrower records
- 11 columns
- Contains age, state, education, employment status, years employed, annual income, credit score, home ownership, dependents, and existing monthly debt.

## Methodology

1. Data Understanding

- Examined both datasets and their column structures.
- Reviewed data types and important fields.
- Understood the relationship between loan applications and borrower profiles.

2. Data Validation

- Checked for missing values.
- Checked for duplicate records.
- Verified unique loan IDs.
- Checked whether all loan records matched borrower profiles.
- Validated consistency between loan status and the default flag.

3. Data Preparation

- Connected both datasets using "Borrower ID".
- Prepared the datasets for SQL-based analysis.
- Reviewed numerical and categorical fields for meaningful segmentation.

4. SQL Analysis

- Developed SQL queries to answer 22 business questions.
- Analysed default rates across borrower and loan characteristics.
- Compared different borrower segments and repayment patterns.

5. Power BI Dashboard Development

- Developed a three-page interactive dashboard.
- Presented portfolio-level performance and borrower risk patterns.
- Visualised loan characteristics and borrower behaviour.

Data Validation Results

The following validation checks were performed using SQL:

- No missing values were identified.
- No exact duplicate records were identified.
- All 601 loan IDs were unique.
- All loan records successfully matched borrower profiles.
- The default flag was consistent with loan status.

SQL Analysis

The analysis covered 22 business questions across four major areas.

1. Portfolio Performance

- Overall loan portfolio performance and default rate.
- Percentage of recorded loan amount associated with defaulted loans.
- Quarterly default-rate variations.

2. Borrower Risk Analysis

- Default patterns across credit score and DTI ratio groups.
- Default rates by annual income and loan amount.
- Payment-to-income patterns.
- Employment status and employment duration.
- Age groups and home ownership.
- Combined borrower risk segments.

3. Loan Characteristics

- Loan purpose and default rates.
- Interest rate and default rates.
- Repayment term analysis.
- Combined loan purpose, term, and interest-rate analysis.
- State-wise default patterns.

4. Borrower Behaviour

- Single-loan versus repeat-borrower analysis.
- Default-rate comparison between borrower groups.
- Repayment consistency among repeat borrowers.

## Key Insights

1. Overall Portfolio Performance

- Total Loans: 601
- Defaulted Loans: 146
- Non-Defaulted Loans: 455
- Overall Observed Default Rate: 24.29%
- Total Recorded Loan Amount: 13,311,100
- Recorded Loan Amount Associated with Defaults: 3,295,300

2. Borrower Risk Findings

- Borrowers aged 50 and above showed an observed default rate of 34.32%.
- Borrowers with less than two years of employment had an observed default rate of 34.52%.
- Renters showed a higher default rate of 30.95%, compared with mortgage holders at 21.76% and homeowners at 18.60%.
- Borrowers with credit scores below 580, DTI ratios of 36 or above, and annual income between 30,000 and 59,999 had a default rate of 60.71% (17 out of 28 loans).

3. Loan Characteristics

- Wedding loans had the highest observed default rate among loan purposes at 32.14%.
- Home improvement loans followed with a default rate of 28.57%.
- Loans with a 12-month term showed a default rate of 31.36%, compared with 18.64% for 36-month loans.
- Loans with interest rates between 15% and 19.99% had a default rate of 38.46%, based on only 13 loans.

4. Repeat Borrower Analysis

- Total Unique Borrowers: 500
- Single-Loan Borrowers: 399
- Repeat Borrowers: 101
- Single-loan borrower loan-level default rate: 26.07%.
- Repeat borrower loan-level default rate: 20.79%.
- Among repeat borrowers, 67 had no defaulted loans, 26 had mixed outcomes, and 8 had all loans defaulted.

5. Quarterly Analysis

- Q2 2024 recorded the highest observed default rate at 30.30%.
- Q2 2025 recorded the lowest observed default rate at 19.42%.

Quarterly analysis is based on loan application dates, not actual default dates.

## Business Recommendations

- Monitor borrowers with lower credit scores and higher DTI ratios.
- Review employment duration as one of the indicators in borrower risk assessment.
- Evaluate loan purpose and repayment patterns when reviewing loan applications.
- Examine interest-rate patterns carefully, considering the number of records in each segment.
- Assess repeat borrowers individually rather than assuming previous repayment behaviour guarantees future repayment.
- Monitor geographical variations while considering differences in sample sizes.
- Use multiple borrower and loan characteristics together when evaluating potential risk.

These findings are descriptive and do not establish causation.

## Dashboard and Outputs


1. Portfolio Overview

"Portfolio Overview" (https://github.com/farhakounen/loan-default-risk-analysis/blob/main/Dashboard%20Screenshots/loan-dashboard-overview.png?raw=true)

2. Borrower Risk Analysis

"Borrower Risk Analysis" (https://github.com/farhakounen/loan-default-risk-analysis/blob/main/Dashboard%20Screenshots/borrower-risk-analysis.png?raw=true)

3. Loan Characteristics Analysis

"Loan Characteristics Analysis" (https://github.com/farhakounen/loan-default-risk-analysis/blob/main/Dashboard%20Screenshots/loan-characteristics-analysis.png?raw=true)

## Dashboard Screenshots

## **Dashboard Screenshots**

### **1. Portfolio Overview**

![Portfolio Overview](https://raw.githubusercontent.com/farhakounen/loan-default-risk-analysis/main/Dashboard%20Screenshots/loan-dashboard-overview.png)

### **2. Borrower Risk Analysis**

![Borrower Risk Analysis](https://raw.githubusercontent.com/farhakounen/loan-default-risk-analysis/main/Dashboard%20Screenshots/borrower-risk-analysis.png)

### **3. Loan Characteristics Analysis**

![Loan Characteristics Analysis](https://raw.githubusercontent.com/farhakounen/loan-default-risk-analysis/main/Dashboard%20Screenshots/loan-characteristics-analysis.png)

## Dataset Limitations

- The analysis is based on 601 loan records and 500 borrower profiles.
- Some borrower and loan segments have relatively small sample sizes.
- Actual default dates and loan maturity dates were not available.
- The amount associated with defaulted loans represents recorded loan amounts, not confirmed financial losses.
- Quarterly analysis is based on application dates rather than actual default dates.
- The project focuses on SQL-based descriptive analysis and does not include a machine learning prediction model.

## How to Run This Project

1. Download both CSV datasets from the repository.
2. Open PostgreSQL using pgAdmin 4.
3. Create a database and import both CSV datasets.
4. Connect the loan applications and borrower profiles using "Borrower ID".
5. Open the "final loan.sql" file in pgAdmin 4.
6. Execute the SQL queries to reproduce the analysis.
7. Open the Power BI dashboard file to explore the three analytical pages.

## Project Structure

loan-default-risk-analysis/
│
├── Dashboard Screenshots/
│   ├── loan-dashboard-overview.png
│   ├── borrower-risk-analysis.png
│   └── loan-characteristics-analysis.png
│
├── loan_applications.csv
├── borrower_profiles.csv
├── final loan.sql
├── LOAN DEFAUALT RISK ANALYSIS.pbix
├── Power BI dashboard.md
└── README.md

## Results and Conclusion

The analysis identified an overall observed loan default rate of 24.29% across 601 loan records and highlighted borrower and loan segments with comparatively higher default rates.

The project demonstrates how SQL can be used to validate datasets, analyse borrower and loan characteristics, compare repayment behaviour, and generate meaningful business insights.

The Power BI dashboard provides an interactive way to explore these findings and communicate loan portfolio performance.

Overall, this project demonstrates an end-to-end data analysis workflow, from understanding a business problem and validating data to performing SQL analysis, interpreting findings, and presenting actionable recommendations.

## Future Work

- Include larger datasets to improve the reliability of segment-level analysis.
- Incorporate confirmed default dates and loan maturity information.
- Include additional repayment history to understand loan performance in greater detail.
- Explore predictive modelling in a separate future phase.
- Extend the dashboard with additional risk-monitoring metrics when more relevant data becomes available.

## Project Files


Project Files

1. Datasets

- "Loan Applications Dataset" (https://github.com/farhakounen/loan-default-risk-analysis/blob/main/loan_applications.csv)
- "Borrower Profiles Dataset" (https://github.com/farhakounen/loan-default-risk-analysis/blob/main/borrower_profiles.csv)

2. SQL Analysis

- "Final Loan SQL Queries" (https://github.com/farhakounen/loan-default-risk-analysis/blob/main/final%20loan.sql)

3. Power BI Dashboard

- "Power BI Dashboard (.pbix)" (https://github.com/farhakounen/loan-default-risk-analysis/blob/main/LOAN%20DEFAULT%20RISK%20ANALYSIS.pbix)
- "Power BI Dashboard Documentation" (https://github.com/farhakounen/loan-default-risk-analysis/blob/main/Power%20BI%20dashboard.md)


## Author and Contact
Farha Kounen
Aspiring Data Analyst

- GitHub: "farhakounen" (https://github.com/farhakounen)
- LinkedIn: linkedin:www.linkedin.com/in/farha-kounen-9a1711420

