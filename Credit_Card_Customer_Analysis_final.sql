
-- =====================================================
-- CREDIT CARD CUSTOMER ANALYSIS
-- FINAL SQL PROJECT
-- =====================================================

-- 1. DATABASE CREATION

CREATE DATABASE credit_card_analysis;

USE credit_card_analysis;

SELECT DATABASE();

SHOW TABLES;

DESCRIBE sql_project;


-- 2. RAW DATA VALIDATION

SELECT CLIENTNUM, COUNT(*)
FROM sql_project
GROUP BY CLIENTNUM
HAVING COUNT(*) > 1;

SELECT COUNT(*) AS Total_Rows
FROM sql_project;

SELECT COUNT(*) AS Null_Customer_ID
FROM sql_project
WHERE CLIENTNUM IS NULL;


-- 3. CREATE CUSTOMERS TABLE

CREATE TABLE customers (
    CLIENTNUM BIGINT NOT NULL,
    Attrition_Flag VARCHAR(30),
    Customer_Age INT,
    Gender VARCHAR(10),
    Dependent_count INT,
    Education_Level VARCHAR(30),
    Marital_Status VARCHAR(20),
    Income_Category VARCHAR(30),
    PRIMARY KEY (CLIENTNUM)
);

INSERT INTO customers
SELECT
    CLIENTNUM,
    Attrition_Flag,
    Customer_Age,
    Gender,
    Dependent_count,
    Education_Level,
    Marital_Status,
    Income_Category
FROM sql_project;

SELECT COUNT(*) FROM customers;
DESCRIBE customers;


-- 4. CREATE CARD PROFILE TABLE

CREATE TABLE card_profile (
    CLIENTNUM BIGINT NOT NULL,
    Card_Category VARCHAR(20),
    Months_on_book INT,
    Total_Relationship_Count INT,
    Credit_Limit DECIMAL(12,2),
    Total_Revolving_Bal INT,
    Avg_Open_To_Buy DECIMAL(12,2),
    Avg_Utilization_Ratio DECIMAL(8,4),
    PRIMARY KEY (CLIENTNUM),
    FOREIGN KEY (CLIENTNUM) REFERENCES customers(CLIENTNUM)
);

INSERT INTO card_profile
SELECT
    CLIENTNUM,
    Card_Category,
    Months_on_book,
    Total_Relationship_Count,
    Credit_Limit,
    Total_Revolving_Bal,
    Avg_Open_To_Buy,
    Avg_Utilization_Ratio
FROM sql_project;

SELECT COUNT(*) FROM card_profile;
DESCRIBE card_profile;


-- 5. CREATE CUSTOMER TRANSACTION SUMMARY TABLE

CREATE TABLE customer_transaction_summary (
    CLIENTNUM BIGINT NOT NULL,
    Months_Inactive_12_mon INT,
    Contacts_Count_12_mon INT,
    Total_Amt_Chng_Q4_Q1 DOUBLE,
    Total_Trans_Amt DECIMAL(12,2),
    Total_Trans_Ct INT,
    Total_Ct_Chng_Q4_Q1 DOUBLE,
    PRIMARY KEY (CLIENTNUM),
    FOREIGN KEY (CLIENTNUM) REFERENCES customers(CLIENTNUM)
);

INSERT INTO customer_transaction_summary
SELECT
    CLIENTNUM,
    Months_Inactive_12_mon,
    Contacts_Count_12_mon,
    Total_Amt_Chng_Q4_Q1,
    Total_Trans_Amt,
    Total_Trans_Ct,
    Total_Ct_Chng_Q4_Q1
FROM sql_project;

SELECT COUNT(*) FROM customer_transaction_summary;
DESCRIBE customer_transaction_summary;


-- 6. DATA VALIDATION - NULL VALUES

SELECT
    COUNT(*) AS Total_Rows,
    SUM(CASE WHEN CLIENTNUM IS NULL THEN 1 ELSE 0 END) AS Null_Client_ID,
    SUM(CASE WHEN Attrition_Flag IS NULL THEN 1 ELSE 0 END) AS Null_Attrition,
    SUM(CASE WHEN Customer_Age IS NULL THEN 1 ELSE 0 END) AS Null_Age,
    SUM(CASE WHEN Gender IS NULL THEN 1 ELSE 0 END) AS Null_Gender,
    SUM(CASE WHEN Dependent_count IS NULL THEN 1 ELSE 0 END) AS Null_Dependents,
    SUM(CASE WHEN Education_Level IS NULL THEN 1 ELSE 0 END) AS Null_Education,
    SUM(CASE WHEN Marital_Status IS NULL THEN 1 ELSE 0 END) AS Null_Marital_Status,
    SUM(CASE WHEN Income_Category IS NULL THEN 1 ELSE 0 END) AS Null_Income
FROM customers;

SELECT
    COUNT(*) AS Total_Rows,
    SUM(CASE WHEN Card_Category IS NULL THEN 1 ELSE 0 END) AS Null_Card_Category,
    SUM(CASE WHEN Months_on_book IS NULL THEN 1 ELSE 0 END) AS Null_Months,
    SUM(CASE WHEN Total_Relationship_Count IS NULL THEN 1 ELSE 0 END) AS Null_Relationship,
    SUM(CASE WHEN Credit_Limit IS NULL THEN 1 ELSE 0 END) AS Null_Credit_Limit,
    SUM(CASE WHEN Total_Revolving_Bal IS NULL THEN 1 ELSE 0 END) AS Null_Revolving_Balance,
    SUM(CASE WHEN Avg_Open_To_Buy IS NULL THEN 1 ELSE 0 END) AS Null_Open_To_Buy,
    SUM(CASE WHEN Avg_Utilization_Ratio IS NULL THEN 1 ELSE 0 END) AS Null_Utilization
FROM card_profile;

SELECT
    COUNT(*) AS Total_Rows,
    SUM(CASE WHEN Months_Inactive_12_mon IS NULL THEN 1 ELSE 0 END) AS Null_Inactive_Months,
    SUM(CASE WHEN Contacts_Count_12_mon IS NULL THEN 1 ELSE 0 END) AS Null_Contacts,
    SUM(CASE WHEN Total_Amt_Chng_Q4_Q1 IS NULL THEN 1 ELSE 0 END) AS Null_Amount_Change,
    SUM(CASE WHEN Total_Trans_Amt IS NULL THEN 1 ELSE 0 END) AS Null_Transaction_Amount,
    SUM(CASE WHEN Total_Trans_Ct IS NULL THEN 1 ELSE 0 END) AS Null_Transaction_Count,
    SUM(CASE WHEN Total_Ct_Chng_Q4_Q1 IS NULL THEN 1 ELSE 0 END) AS Null_Count_Change
FROM customer_transaction_summary;


-- 7. ALTER TABLE - NOT NULL CONSTRAINTS

ALTER TABLE customers
MODIFY Attrition_Flag VARCHAR(30) NOT NULL,
MODIFY Customer_Age INT NOT NULL,
MODIFY Gender VARCHAR(10) NOT NULL,
MODIFY Dependent_count INT NOT NULL,
MODIFY Education_Level VARCHAR(30) NOT NULL,
MODIFY Marital_Status VARCHAR(20) NOT NULL,
MODIFY Income_Category VARCHAR(30) NOT NULL;

ALTER TABLE card_profile
MODIFY Card_Category VARCHAR(20) NOT NULL,
MODIFY Months_on_book INT NOT NULL,
MODIFY Total_Relationship_Count INT NOT NULL,
MODIFY Credit_Limit DECIMAL(12,2) NOT NULL,
MODIFY Total_Revolving_Bal INT NOT NULL,
MODIFY Avg_Open_To_Buy DECIMAL(12,2) NOT NULL,
MODIFY Avg_Utilization_Ratio DECIMAL(8,4) NOT NULL;

ALTER TABLE customer_transaction_summary
MODIFY Months_Inactive_12_mon INT NOT NULL,
MODIFY Contacts_Count_12_mon INT NOT NULL,
MODIFY Total_Amt_Chng_Q4_Q1 DOUBLE NOT NULL,
MODIFY Total_Trans_Amt DECIMAL(12,2) NOT NULL,
MODIFY Total_Trans_Ct INT NOT NULL,
MODIFY Total_Ct_Chng_Q4_Q1 DOUBLE NOT NULL;


-- 8. VERIFY TABLE STRUCTURE

SHOW CREATE TABLE customers;
SHOW CREATE TABLE card_profile;
SHOW CREATE TABLE customer_transaction_summary;

SHOW TABLES;


-- 9. ROW COUNT AND UNIQUE CUSTOMER VALIDATION

SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT CLIENTNUM) AS Unique_Customers
FROM customers;

SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT CLIENTNUM) AS Unique_Customers
FROM card_profile;

SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT CLIENTNUM) AS Unique_Customers
FROM customer_transaction_summary;


-- 10. DUPLICATE VALIDATION

SELECT CLIENTNUM, COUNT(*)
FROM customers
GROUP BY CLIENTNUM
HAVING COUNT(*) > 1;

SELECT CLIENTNUM, COUNT(*)
FROM card_profile
GROUP BY CLIENTNUM
HAVING COUNT(*) > 1;

SELECT CLIENTNUM, COUNT(*)
FROM customer_transaction_summary
GROUP BY CLIENTNUM
HAVING COUNT(*) > 1;


-- 11. NEGATIVE VALUE VALIDATION

SELECT
    COUNT(*) AS Total_Rows,
    SUM(CASE WHEN Credit_Limit < 0 THEN 1 ELSE 0 END) AS Negative_Credit_Limit,
    SUM(CASE WHEN Total_Revolving_Bal < 0 THEN 1 ELSE 0 END) AS Negative_Revolving_Balance,
    SUM(CASE WHEN Total_Trans_Amt < 0 THEN 1 ELSE 0 END) AS Negative_Transaction_Amount,
    SUM(CASE WHEN Total_Trans_Ct < 0 THEN 1 ELSE 0 END) AS Negative_Transaction_Count
FROM card_profile
JOIN customer_transaction_summary USING (CLIENTNUM);

SELECT *
FROM customer_transaction_summary
WHERE Months_Inactive_12_mon < 0
   OR Contacts_Count_12_mon < 0;


-- 12. AGE VALIDATION

SELECT
    MIN(Customer_Age) AS Minimum_Age,
    MAX(Customer_Age) AS Maximum_Age,
    SUM(
        CASE
            WHEN Customer_Age < 18 OR Customer_Age > 100
            THEN 1 ELSE 0
        END
    ) AS Invalid_Age_Count
FROM customers;


-- 13. ATTRITION STATUS COUNT

SELECT
    Attrition_Flag,
    COUNT(*) AS Customer_Count
FROM customers
GROUP BY Attrition_Flag;


-- 14. JOIN ANALYSIS

SELECT
    c.CLIENTNUM,
    c.Customer_Age,
    c.Gender,
    cp.Card_Category,
    cp.Credit_Limit,
    ts.Total_Trans_Amt,
    ts.Total_Trans_Ct
FROM customers c
INNER JOIN card_profile cp
    ON c.CLIENTNUM = cp.CLIENTNUM
INNER JOIN customer_transaction_summary ts
    ON c.CLIENTNUM = ts.CLIENTNUM
LIMIT 10;


-- =====================================================
-- BUSINESS ANALYSIS
-- =====================================================

-- 15. CUSTOMERS BY GENDER

SELECT
    Gender,
    COUNT(*) AS Total_Customers
FROM customers
GROUP BY Gender;


-- 16. AVERAGE CUSTOMER AGE

SELECT
    ROUND(AVG(Customer_Age), 2) AS Average_Age
FROM customers;


-- 17. CUSTOMERS BY EDUCATION LEVEL

SELECT
    Education_Level,
    COUNT(*) AS Total_Customers
FROM customers
GROUP BY Education_Level
ORDER BY Total_Customers DESC;


-- 18. CUSTOMERS BY INCOME CATEGORY

SELECT
    Income_Category,
    COUNT(*) AS Total_Customers
FROM customers
GROUP BY Income_Category
ORDER BY Total_Customers DESC;


-- 19. CUSTOMERS BY MARITAL STATUS

SELECT
    Marital_Status,
    COUNT(*) AS Total_Customers
FROM customers
GROUP BY Marital_Status
ORDER BY Total_Customers DESC;


-- 20. AVERAGE CREDIT LIMIT BY CARD CATEGORY

SELECT
    Card_Category,
    ROUND(AVG(Credit_Limit), 2) AS Average_Credit_Limit
FROM card_profile
GROUP BY Card_Category
ORDER BY Average_Credit_Limit DESC;


-- 21. CREDIT UTILIZATION BY CARD CATEGORY

SELECT
    Card_Category,
    ROUND(AVG(Avg_Utilization_Ratio) * 100, 2) AS Average_Utilization_Percentage
FROM card_profile
GROUP BY Card_Category
ORDER BY Average_Utilization_Percentage DESC;


-- 22. AVERAGE TRANSACTION AMOUNT BY CUSTOMER STATUS

SELECT
    c.Attrition_Flag,
    ROUND(AVG(t.Total_Trans_Amt), 2) AS Average_Transaction_Amount
FROM customers c
INNER JOIN customer_transaction_summary t
    ON c.CLIENTNUM = t.CLIENTNUM
GROUP BY c.Attrition_Flag;


-- 23. AVERAGE TRANSACTION COUNT BY CUSTOMER STATUS

SELECT
    c.Attrition_Flag,
    ROUND(AVG(t.Total_Trans_Ct), 2) AS Average_Transaction_Count
FROM customers c
INNER JOIN customer_transaction_summary t
    ON c.CLIENTNUM = t.CLIENTNUM
GROUP BY c.Attrition_Flag;


-- 24. CUSTOMER COUNT BY CARD CATEGORY

SELECT
    Card_Category,
    COUNT(*) AS Total_Customers
FROM card_profile
GROUP BY Card_Category
ORDER BY Total_Customers DESC;


-- 25. AVERAGE CUSTOMER AGE BY GENDER

SELECT
    Gender,
    ROUND(AVG(Customer_Age), 2) AS Average_Age
FROM customers
GROUP BY Gender;


-- 26. AVERAGE CREDIT LIMIT BY GENDER

SELECT
    c.Gender,
    ROUND(AVG(cp.Credit_Limit), 2) AS Average_Credit_Limit
FROM customers c
INNER JOIN card_profile cp
    ON c.CLIENTNUM = cp.CLIENTNUM
GROUP BY c.Gender;


-- 27. INACTIVE MONTHS BY CUSTOMER STATUS

SELECT
    c.Attrition_Flag,
    ROUND(AVG(t.Months_Inactive_12_mon), 2) AS Average_Inactive_Months
FROM customers c
INNER JOIN customer_transaction_summary t
    ON c.CLIENTNUM = t.CLIENTNUM
GROUP BY c.Attrition_Flag;


-- 28. CUSTOMER CREDIT SEGMENTATION

SELECT
    CLIENTNUM,
    Credit_Limit,
    CASE
        WHEN Credit_Limit >= 10000 THEN 'High Credit'
        WHEN Credit_Limit >= 5000 THEN 'Medium Credit'
        ELSE 'Low Credit'
    END AS Credit_Segment
FROM card_profile
LIMIT 20;


-- 29. CUSTOMER COUNT BY CREDIT SEGMENT

SELECT
    CASE
        WHEN Credit_Limit >= 10000 THEN 'High Credit'
        WHEN Credit_Limit >= 5000 THEN 'Medium Credit'
        ELSE 'Low Credit'
    END AS Credit_Segment,
    COUNT(*) AS Total_Customers
FROM card_profile
GROUP BY Credit_Segment
ORDER BY Total_Customers DESC;


-- 30. CUSTOMER CHURN BY GENDER

SELECT
    Gender,
    Attrition_Flag,
    COUNT(*) AS Total_Customers
FROM customers
GROUP BY Gender, Attrition_Flag
ORDER BY Gender, Attrition_Flag;


-- 31. CUSTOMERS WITH TRANSACTION AMOUNT ABOVE 10000

SELECT
    COUNT(*) AS Total_Customers
FROM customer_transaction_summary
WHERE Total_Trans_Amt > 10000;


-- 32. CUSTOMERS WITH ABOVE-AVERAGE CREDIT LIMIT

SELECT
    COUNT(*) AS Total_Customers
FROM card_profile
WHERE Credit_Limit > (
    SELECT AVG(Credit_Limit)
    FROM card_profile
);


-- 33. CARD CATEGORIES WITH MORE THAN 100 CUSTOMERS

SELECT
    Card_Category,
    COUNT(*) AS Total_Customers
FROM card_profile
GROUP BY Card_Category
HAVING COUNT(*) > 100
ORDER BY Total_Customers DESC;


-- 34. AVERAGE TRANSACTION AMOUNT BY CARD CATEGORY

SELECT
    cp.Card_Category,
    ROUND(AVG(ts.Total_Trans_Amt), 2) AS Average_Transaction_Amount
FROM card_profile cp
INNER JOIN customer_transaction_summary ts
    ON cp.CLIENTNUM = ts.CLIENTNUM
GROUP BY cp.Card_Category
ORDER BY Average_Transaction_Amount DESC;


-- 35. CUSTOMERS WITH FEWER THAN 40 TRANSACTIONS

SELECT
    COUNT(*) AS Total_Customers
FROM customer_transaction_summary
WHERE Total_Trans_Ct < 40;


-- 36. CUSTOMER ACTIVITY CLASSIFICATION

SELECT
    CLIENTNUM,
    Total_Trans_Ct,
    CASE
        WHEN Total_Trans_Ct >= 70 THEN 'High Activity'
        WHEN Total_Trans_Ct >= 40 THEN 'Medium Activity'
        ELSE 'Low Activity'
    END AS Activity_Level
FROM customer_transaction_summary
LIMIT 20;


-- 37. CUSTOMER COUNT BY ACTIVITY LEVEL

SELECT
    CASE
        WHEN Total_Trans_Ct >= 70 THEN 'High Activity'
        WHEN Total_Trans_Ct >= 40 THEN 'Medium Activity'
        ELSE 'Low Activity'
    END AS Activity_Level,
    COUNT(*) AS Total_Customers
FROM customer_transaction_summary
GROUP BY Activity_Level
ORDER BY Total_Customers DESC;


-- 38. ATTRITED CUSTOMERS BY CARD CATEGORY

SELECT
    cp.Card_Category,
    COUNT(*) AS Total_Customers,
    SUM(
        CASE
            WHEN c.Attrition_Flag = 'Attrited Customer'
            THEN 1 ELSE 0
        END
    ) AS Attrited_Customers
FROM customers c
INNER JOIN card_profile cp
    ON c.CLIENTNUM = cp.CLIENTNUM
GROUP BY cp.Card_Category
ORDER BY Attrited_Customers DESC;


-- 39. CHURN RATE BY CARD CATEGORY

SELECT
    cp.Card_Category,
    COUNT(*) AS Total_Customers,
    SUM(
        CASE
            WHEN c.Attrition_Flag = 'Attrited Customer'
            THEN 1 ELSE 0
        END
    ) AS Attrited_Customers,
    ROUND(
        SUM(
            CASE
                WHEN c.Attrition_Flag = 'Attrited Customer'
                THEN 1 ELSE 0
            END
        ) * 100.0 / COUNT(*), 2
    ) AS Churn_Rate_Percentage
FROM customers c
INNER JOIN card_profile cp
    ON c.CLIENTNUM = cp.CLIENTNUM
GROUP BY cp.Card_Category
ORDER BY Churn_Rate_Percentage DESC;


-- 40. AVERAGE CREDIT LIMIT BY CUSTOMER STATUS

SELECT
    c.Attrition_Flag,
    ROUND(AVG(cp.Credit_Limit), 2) AS Average_Credit_Limit
FROM customers c
INNER JOIN card_profile cp
    ON c.CLIENTNUM = cp.CLIENTNUM
GROUP BY c.Attrition_Flag;


-- 41. CUSTOMERS INACTIVE FOR 3 OR MORE MONTHS

SELECT
    COUNT(*) AS Total_Customers
FROM customer_transaction_summary
WHERE Months_Inactive_12_mon >= 3;


-- 42. AVERAGE TRANSACTIONS BY EDUCATION LEVEL

SELECT
    c.Education_Level,
    ROUND(AVG(t.Total_Trans_Ct), 2) AS Average_Transactions
FROM customers c
INNER JOIN customer_transaction_summary t
    ON c.CLIENTNUM = t.CLIENTNUM
GROUP BY c.Education_Level
ORDER BY Average_Transactions DESC;


-- 43. CUSTOMERS ABOVE AVERAGE TRANSACTION AMOUNT

SELECT
    CLIENTNUM,
    Total_Trans_Amt
FROM customer_transaction_summary
WHERE Total_Trans_Amt > (
    SELECT AVG(Total_Trans_Amt)
    FROM customer_transaction_summary
)
ORDER BY Total_Trans_Amt DESC
LIMIT 20;


-- =====================================================
-- SUBQUERY AND CTE ANALYSIS
-- =====================================================

-- 44. AVERAGE TRANSACTION AMOUNT

SELECT AVG(Total_Trans_Amt) AS Average_Transaction_Amount
FROM customer_transaction_summary;


-- 45. CTE - ABOVE AVERAGE TRANSACTION CUSTOMERS

WITH Average_Transaction AS (
    SELECT AVG(Total_Trans_Amt) AS Avg_Amount
    FROM customer_transaction_summary
)
SELECT
    CLIENTNUM,
    Total_Trans_Amt
FROM customer_transaction_summary
WHERE Total_Trans_Amt > (
    SELECT Avg_Amount
    FROM Average_Transaction
)
ORDER BY Total_Trans_Amt DESC
LIMIT 20;


-- 46. CTE - AVERAGE TRANSACTION BY CARD CATEGORY

WITH Card_Analysis AS (
    SELECT
        c.Card_Category,
        t.Total_Trans_Amt
    FROM card_profile c
    JOIN customer_transaction_summary t
        ON c.CLIENTNUM = t.CLIENTNUM
)
SELECT
    Card_Category,
    ROUND(AVG(Total_Trans_Amt), 2) AS Avg_Transaction
FROM Card_Analysis
GROUP BY Card_Category
ORDER BY Avg_Transaction DESC;


-- 47. HIGH-TRANSACTION CUSTOMERS BY CARD CATEGORY

SELECT
    c.Card_Category,
    COUNT(*) AS High_Transaction_Customers
FROM card_profile c
JOIN customer_transaction_summary t
    ON c.CLIENTNUM = t.CLIENTNUM
WHERE t.Total_Trans_Amt > (
    SELECT AVG(Total_Trans_Amt)
    FROM customer_transaction_summary
)
GROUP BY c.Card_Category
ORDER BY High_Transaction_Customers DESC;


-- =====================================================
-- WINDOW FUNCTIONS
-- =====================================================

-- 48. RANK CUSTOMERS BY TRANSACTION AMOUNT

SELECT
    CLIENTNUM,
    Total_Trans_Amt,
    RANK() OVER (
        ORDER BY Total_Trans_Amt DESC
    ) AS Transaction_Rank
FROM customer_transaction_summary
LIMIT 20;


-- 49. DENSE RANK

SELECT
    CLIENTNUM,
    Total_Trans_Amt,
    DENSE_RANK() OVER (
        ORDER BY Total_Trans_Amt DESC
    ) AS Customer_Position
FROM customer_transaction_summary
LIMIT 20;


-- 50. ROW NUMBER

SELECT
    CLIENTNUM,
    Total_Trans_Amt,
    ROW_NUMBER() OVER (
        ORDER BY Total_Trans_Amt DESC
    ) AS Customer_Rank
FROM customer_transaction_summary
LIMIT 20;


-- 51. LAG - PREVIOUS TRANSACTION AMOUNT

SELECT
    CLIENTNUM,
    Total_Trans_Amt,
    LAG(Total_Trans_Amt) OVER (
        ORDER BY Total_Trans_Amt DESC
    ) AS Previous_Transaction
FROM customer_transaction_summary
LIMIT 20;


-- 52. LEAD - NEXT TRANSACTION AMOUNT

SELECT
    CLIENTNUM,
    Total_Trans_Amt,
    LEAD(Total_Trans_Amt) OVER (
        ORDER BY Total_Trans_Amt DESC
    ) AS Next_Transaction
FROM customer_transaction_summary
LIMIT 20;


-- 53. RANK CUSTOMERS WITHIN EACH CARD CATEGORY

SELECT
    c.CLIENTNUM,
    c.Card_Category,
    t.Total_Trans_Amt,
    RANK() OVER (
        PARTITION BY c.Card_Category
        ORDER BY t.Total_Trans_Amt DESC
    ) AS Category_Rank
FROM card_profile c
JOIN customer_transaction_summary t
    ON c.CLIENTNUM = t.CLIENTNUM
LIMIT 20;


-- 54. CLASSIFY CUSTOMERS BY TRANSACTION AMOUNT

SELECT
    CLIENTNUM,
    Total_Trans_Amt,
    CASE
        WHEN Total_Trans_Amt >= 10000 THEN 'High'
        WHEN Total_Trans_Amt >= 5000 THEN 'Medium'
        ELSE 'Low'
    END AS Transaction_Level,
    COUNT(*) OVER (
        PARTITION BY
        CASE
            WHEN Total_Trans_Amt >= 10000 THEN 'High'
            WHEN Total_Trans_Amt >= 5000 THEN 'Medium'
            ELSE 'Low'
        END
    ) AS Customers_In_Level
FROM customer_transaction_summary
LIMIT 20;


-- 55. DIVIDE CUSTOMERS INTO 4 GROUPS

SELECT
    CLIENTNUM,
    Total_Trans_Amt,
    NTILE(4) OVER (
        ORDER BY Total_Trans_Amt DESC
    ) AS Transaction_Group
FROM customer_transaction_summary
LIMIT 20;


-- 56. HIGHEST TRANSACTION BY CARD CATEGORY

SELECT
    c.CLIENTNUM,
    c.Card_Category,
    t.Total_Trans_Amt,
    FIRST_VALUE(t.Total_Trans_Amt) OVER (
        PARTITION BY c.Card_Category
        ORDER BY t.Total_Trans_Amt DESC
    ) AS Highest_Transaction
FROM card_profile c
JOIN customer_transaction_summary t
    ON c.CLIENTNUM = t.CLIENTNUM
LIMIT 20;


-- 57. LOWEST TRANSACTION BY CARD CATEGORY

SELECT
    c.CLIENTNUM,
    c.Card_Category,
    t.Total_Trans_Amt,
    LAST_VALUE(t.Total_Trans_Amt) OVER (
        PARTITION BY c.Card_Category
        ORDER BY t.Total_Trans_Amt DESC
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND UNBOUNDED FOLLOWING
    ) AS Lowest_Transaction
FROM card_profile c
JOIN customer_transaction_summary t
    ON c.CLIENTNUM = t.CLIENTNUM
LIMIT 20;


-- 58. CUMULATIVE TRANSACTION AMOUNT

SELECT
    CLIENTNUM,
    Total_Trans_Amt,
    SUM(Total_Trans_Amt) OVER (
        ORDER BY CLIENTNUM
    ) AS Running_Total
FROM customer_transaction_summary
LIMIT 20;

-- =====================================================
-- END OF PROJECT
-- =====================================================
