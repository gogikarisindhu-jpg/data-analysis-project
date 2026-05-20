CREATE DATABASE RetailData;
USE RetailData;
CREATE TABLE Sales_Transactions (
customer_id VARCHAR(255),
trans_date VARCHAR(255),
tran_amount INT);

CREATE TABLE Sales_Response (
customer_id VARCHAR(255) PRIMARY KEY,
response INT);

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Retail_Data_Transactions.csv'
INTO TABLE Sales_Transactions
FIELDS terminated by ','
LINES terminated by '\n'
IGNORE 1 ROWS;

SELECT * FROM Sales_Transactions LIMIT 10;

EXPLAIN SELECT * FROM Sales_Transactions WHERE CUSTOMER_ID = 'CS5295';

CREATE INDEX idx_id ON Sales_Transactions (CUSTOMER_ID);

EXPLAIN SELECT * FROM Sales_Transactions WHERE CUSTOMER_ID = 'CS5295';




