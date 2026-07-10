CREATE DATABASE CustomersData;
USE CustomersData;
CREATE TABLE Customer_RFM (
    CustomerID INT PRIMARY KEY,
    Recency INT,
    Frequency INT,
    Monetary DECIMAL(10, 2)
);

USE CustomersData;
-- it shows 10 customers data
SELECT * FROM Customer_RFM LIMIT 10;
-- it shows company vip customers kitni bar  shopping ki h or kitne kharcha kiya h
SELECT * FROM Customer_RFM 
WHERE Frequency > 15 AND Monetary > 5000
ORDER BY Monetary DESC;
-- ye batata h ki vo purane customers jo 90 din se nahi aaye h but phle bhot aate the
SELECT * FROM Customer_RFM 
WHERE Recency >= 90 AND Frequency > 5
ORDER BY Recency DESC;
SELECT * FROM Customer_RFM ;
