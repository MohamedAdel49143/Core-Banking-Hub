CREATE DATABASE Banking_DWH;
GO
USE Banking_DWH;
GO

-- Create Dimension Table (Dim_Customer) With SCD Type 2 Columns
IF OBJECT_ID('Dim_Customer', 'U') IS NOT NULL
    DROP TABLE Dim_Customer;
GO
CREATE TABLE Dim_Customer (
    CustomerKey INT IDENTITY(1,1) PRIMARY KEY, -- Surrogate Key
    CustomerID INT,                           -- Business Key
    CustomerName VARCHAR(100),
    RiskRating VARCHAR(20),
    ValidFrom DATETIME,
    ValidTo DATETIME,
    IsCurrent BIT
);


-- SSIS Compatibility & Unicode (Arabic Language) Data Type Tuning
ALTER TABLE Dim_Customer ALTER COLUMN CustomerName NVARCHAR(100);

ALTER TABLE Dim_Customer ALTER COLUMN RiskRating NVARCHAR(20);



SELECT * FROM Dim_Customer
DELETE FROM Dim_Customer ;


-- Error Handling Infrastructure (Isolating faulty data and preventing packet crashes)

IF OBJECT_ID('Error_Log_Table', 'U') IS NOT NULL
    DROP TABLE Error_Log_Table;
GO

CREATE TABLE Error_Log_Table (
    CustomerID INT,
    CustomerName VARCHAR(100),
    Email VARCHAR(MAX), 
    RiskRating VARCHAR(20),
    ErrorCode INT,
    ErrorColumn INT,
    ErrorDescription VARCHAR(MAX),
    LogDate DATETIME DEFAULT GETDATE()
);


-- A fact table was created inside the Partition & Index
-- Because:
   --Step 1 (Scissors): We create the PF_TransactionDate hash function so the server knows how to hash the dates (2024, 2025, 2026).
   --Step 2 (Boxes): We create the PS_TransactionDate hash schema, which takes the rules from the function and prepares the physical spaces on the hard disk (files and boxes).
   --Step 3 (Table): Now that the schema is ready and in server memory, we create the Fact_Transactions table and tell it to safely: "Pour your data into the ready-made PS_TransactionDate schema."



