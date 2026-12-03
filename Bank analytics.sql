CREATE DATABASE analytics;
USE analytics;


DROP TABLE IF EXISTS bank_analytics;

CREATE TABLE bank_analytics (
    Transaction_ID VARCHAR(20) PRIMARY KEY,
    Customer_ID VARCHAR(20),
    Account_ID VARCHAR(20),
    Transaction_Date VARCHAR(12),
    Transaction_Time VARCHAR(10),
    Transaction_Type VARCHAR(20),
    Debit_Credit VARCHAR(10),
    Transaction_Amount_INR DECIMAL(14,2),
    Account_Balance_INR DECIMAL(14,2),
    Account_Type VARCHAR(20),
    Customer_Segment VARCHAR(20),
    Customer_Age INT,
    Customer_Gender VARCHAR(20),
    Occupation VARCHAR(30),
    Monthly_Income_INR DECIMAL(14,2),
    Credit_Score INT,
    Loan_Flag VARCHAR(3),
    Loan_Amount_INR DECIMAL(14,2),
    Loan_Type VARCHAR(30),
    Branch_Name VARCHAR(50),
    Branch_City VARCHAR(30),
    Branch_State VARCHAR(30),
    Channel VARCHAR(30),
    Payment_Method VARCHAR(30),
    Merchant_Category VARCHAR(30),
    Transaction_Status VARCHAR(20),
    Fraud_Flag VARCHAR(3),
    Device_Type VARCHAR(30),
    IP_Risk_Score DECIMAL(5,1),
    Customer_Tenure_Years DECIMAL(5,1),
    Products_Held_Count INT,
    Complaint_Count_12M INT,
    Last_Login_Date VARCHAR(12),
    KYC_Status VARCHAR(20),
    Relationship_Manager_Assigned VARCHAR(3));
USE analytics;
SELECT COUNT(*) FROM bank_analytics;
USE analytics;
SET SQL_SAFE_UPDATES = 0;
ALTER TABLE bank_analytics ADD COLUMN Txn_Date DATE;
UPDATE bank_analytics
SET Txn_Date = STR_TO_DATE(Transaction_Date, '%m/%d/%Y');
ALTER TABLE bank_analytics DROP COLUMN Transaction_Date;
ALTER TABLE bank_analytics CHANGE COLUMN Txn_Date Transaction_Date DATE;
SELECT MIN(Transaction_Date), MAX(Transaction_Date) FROM bank_analytics;
SELECT
    COUNT(*) AS total_transactions,
    ROUND(SUM(Transaction_Amount_INR), 2) AS total_value_inr,
    ROUND(100 * AVG(Fraud_Flag = 'Yes'), 2) AS fraud_rate_pct,
    ROUND(100 * AVG(Transaction_Status = 'Failed'), 2) AS failure_rate_pct,
    ROUND(AVG(IP_Risk_Score), 1) AS avg_ip_risk
FROM bank_analytics;
