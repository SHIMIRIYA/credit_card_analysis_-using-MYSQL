# credit_card_analysis_using-MYSQL
# Credit Card Customer Analysis

## Project Overview
This project focuses on analysing credit card customer behaviour, transaction patterns, and customer attrition using SQL and MySQL Workbench.

The main objective is to identify customer behaviour patterns and generate meaningful business insights to support customer retention.

## Dataset
- Dataset: BankChurners
- Total Records: 10,127
- Database: credit_card_analysis
- Tool: MySQL Workbench

## Database Structure
The dataset was divided into three related tables:

1. customers – Customer demographic and attrition details.
2. card_profile – Credit card category and credit limit details.
3. customer_transaction_summary – Customer transaction and activity details.

## SQL Concepts Used
- Data validation and cleaning
- Aggregate functions
- GROUP BY and HAVING
- INNER JOIN
- CASE WHEN
- Subqueries
- CTEs
- Window functions
- RANK, DENSE_RANK and ROW_NUMBER
- LAG and LEAD
- NTILE, FIRST_VALUE and LAST_VALUE

## Key Insights
- Out of 10,127 customers, 1,627 customers were attrited.
- The overall customer attrition rate was 16.07%.
- Existing customers had higher average transaction amounts.
- Existing customers made more transactions than attrited customers.
- Attrited customers showed higher average inactivity.
- Platinum had the highest card-category churn rate, while Silver had the lowest.
- Blue had the highest number of attrited customers.

## Recommendations
- Monitor customer inactivity and declining transaction frequency.
- Encourage card usage through rewards and cashback offers.
- Develop card-category-specific retention campaigns.
- Focus on retaining Blue card customers.
- Provide personalized offers based on customer behaviour.
- Regularly monitor customer attrition and transaction patterns.

## Tools Used
- MySQL Workbench
- SQL
- GitHub

## Project Outcome
Completed 58 SQL queries using basic, intermediate, and advanced SQL concepts to analyse customer behaviour and identify business insights.

## Dataset Source
BankChurners dataset – Kaggle.
https://www.kaggle.com/datasets/sakshigoyal7/credit-card-customers
