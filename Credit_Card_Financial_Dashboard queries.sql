CREATE DATABASE CreditCardDB;
USE CreditCardDB;
SHOW TABLES;

SELECT * FROM customer LIMIT 5;

SELECT * FROM credit_card LIMIT 5;

SELECT COUNT(*) FROM customer;

SELECT COUNT(*) FROM credit_card;

DESCRIBE customer;

DESCRIBE credit_card;

SELECT *
FROM customer
WHERE Client_Num IS NULL
   OR Customer_Age IS NULL
   OR Gender IS NULL;
   
   SELECT *
FROM credit_card
WHERE Client_Num IS NULL
   OR Total_Trans_Amt IS NULL;
   
   SELECT Client_Num,
       COUNT(*) AS Duplicate_Count
FROM customer
GROUP BY Client_Num
HAVING COUNT(*) > 1;
SELECT Client_Num,
       Week_Num,
       COUNT(*) AS Duplicate_Count
FROM credit_card
GROUP BY Client_Num, Week_Num
HAVING COUNT(*) > 1;

SELECT SUM(Total_Trans_Amt) AS Total_Revenue
FROM credit_card;

SELECT Card_Category,
       SUM(Total_Trans_Amt) AS Revenue
FROM credit_card
GROUP BY Card_Category
ORDER BY Revenue DESC;

SELECT Exp_Type,
       SUM(Total_Trans_Amt) AS Revenue
FROM credit_card
GROUP BY Exp_Type
ORDER BY Revenue DESC;

SELECT Qtr,
       SUM(Total_Trans_Amt) AS Revenue
FROM credit_card
GROUP BY Qtr
ORDER BY Qtr;

SELECT Use_Chip,
       SUM(Total_Trans_Amt) AS Revenue
FROM credit_card
GROUP BY Use_Chip;

SELECT COUNT(DISTINCT Client_Num) AS Total_Customers
FROM customer;
SELECT Gender,
       COUNT(*) AS Customer_Count
FROM customer
GROUP BY Gender;

SELECT Education_Level,
       COUNT(*) AS Customer_Count
FROM customer
GROUP BY Education_Level
ORDER BY Customer_Count DESC;

SELECT Marital_Status,
       COUNT(*) AS Customer_Count
FROM customer
GROUP BY Marital_Status;

SELECT Customer_Job,
       COUNT(*) AS Customer_Count
FROM customer
GROUP BY Customer_Job
ORDER BY Customer_Count DESC;

SELECT c.Gender,
       SUM(cc.Total_Trans_Amt) AS Revenue
FROM customer c
JOIN credit_card cc
ON c.Client_Num = cc.Client_Num
GROUP BY c.Gender;

SELECT c.Customer_Job,
       SUM(cc.Total_Trans_Amt) AS Revenue
FROM customer c
JOIN credit_card cc
ON c.Client_Num = cc.Client_Num
GROUP BY c.Customer_Job
ORDER BY Revenue DESC;

SELECT SUM(Total_Trans_Amt) AS Total_Revenue
FROM credit_card;

SELECT SUM(Total_Trans_Vol) AS Total_Transactions
FROM credit_card;

SELECT AVG(Total_Trans_Amt) AS Avg_Transaction_Amount
FROM credit_card;

SELECT AVG(Credit_Limit) AS Avg_Credit_Limit
FROM credit_card;

SELECT SUM(Annual_Fees) AS Total_Annual_Fees
FROM credit_card;

SELECT SUM(Customer_Acq_Cost) AS Total_Acquisition_Cost
FROM credit_card;

SELECT Client_Num,
       SUM(Total_Trans_Amt) AS Total_Spending
FROM credit_card
GROUP BY Client_Num
ORDER BY Total_Spending DESC
LIMIT 10;

SELECT AVG(Avg_Utilization_Ratio) AS Avg_Utilization
FROM credit_card;


