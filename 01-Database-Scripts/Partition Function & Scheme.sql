USE Banking_DWH;
GO

---- Step 1: Drop existing partition scheme and function if they already exist to avoid duplication errors
IF EXISTS (SELECT * FROM sys.partition_schemes WHERE name = 'PS_TransactionDate')
    DROP PARTITION SCHEME PS_TransactionDate;
GO

IF EXISTS (SELECT * FROM sys.partition_functions WHERE name = 'PF_TransactionDate')
    DROP PARTITION FUNCTION PF_TransactionDate;
GO


-- Step 2: Create the Partition Function to define boundary rules for slicing data by year
CREATE PARTITION FUNCTION PF_TransactionDate (DATETIME)
AS RANGE RIGHT FOR VALUES ('2024-01-01', '2025-01-01', '2026-01-01');
GO

-- Step 3: Create the Partition Scheme to map logic rules to physical storage filegroups
CREATE PARTITION SCHEME PS_TransactionDate
AS PARTITION PF_TransactionDate
ALL TO ([PRIMARY]);
GO

-- Step 4: create the Fact Table and bind it directly to the partition scheme
IF OBJECT_ID('Fact_Transactions', 'U') IS NOT NULL
    DROP TABLE Fact_Transactions;
GO

CREATE TABLE Fact_Transactions (
    TransactionID BIGINT,
    AccountKey INT,
    CustomerKey INT,
    TransactionDate DATETIME,
    Amount DECIMAL(18,2),
    TransactionType VARCHAR(10)
) ON PS_TransactionDate(TransactionDate); -- Successfully mapped the table physically to the scheme
GO


-- Data Seeding Script: Generate 1 million sample records quickly for performance testing
SET NOCOUNT ON;
DECLARE @i INT = 1;
WHILE @i <= 1000000
BEGIN
    INSERT INTO Fact_Transactions (TransactionID, AccountKey, CustomerKey, TransactionDate, Amount, TransactionType)
    VALUES (
        @i, 
        ROUND(RAND()*10,0)+9001, 
        1, 
        DATEADD(minute, @i / 10, '2024-01-01'), -- ÓíæÒÚ ÇáÊæÇÑíÎ Úáì ÓäæÇÊ ãÎÊáÝÉ
        RAND()*5000, 
        CASE WHEN RAND() > 0.5 THEN 'Deposit' ELSE 'Withdrawal' END
    );
    SET @i = @i + 1;
END;


-- Verify data insertion
SELECT * FROM Fact_Transactions