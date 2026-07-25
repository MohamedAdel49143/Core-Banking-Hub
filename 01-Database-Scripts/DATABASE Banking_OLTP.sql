CREATE DATABASE Banking_OLTP;
GO
USE Banking_OLTP;
GO

-- Branch Table
CREATE TABLE Branches (
    BranchID INT PRIMARY KEY,
    BranchName VARCHAR(50),
    City VARCHAR(50)
);

-- Customers Table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    Email VARCHAR(100),
    RiskRating VARCHAR(20), -- (Low, Medium, High)
    City VARCHAR(50)
);

-- Accounts Table
CREATE TABLE Accounts (
    AccountID INT PRIMARY KEY,
    CustomerID INT,
    AccountType VARCHAR(20), -- (Current, Saving, Credit)
    OpenDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- Pumping Raw Data
INSERT INTO Branches VALUES (1, 'Kuwait City Main', 'Kuwait City'), (2, 'Salmiya Branch', 'Hawalli');

INSERT INTO Customers VALUES 
(101, 'Ahmed Ali', 'ahmed@email.com', 'Low', 'Kuwait City'),
(102, 'Bader Mansour', 'bader@email.com', 'Medium', 'Salmiya');


-- Simulate real-time OLTP transaction: Update customer RiskRating to trigger SCD Type 2 in SSIS
UPDATE Customers
SET 
    RiskRating = 'High'
WHERE CustomerID = 101;


SELECT * FROM Customers

INSERT INTO Accounts VALUES 
(9001, 101, 'Current', '2023-01-15'),
(9002, 102, 'Saving', '2024-02-20');


SELECT * FROM Branches
SELECT * FROM Accounts