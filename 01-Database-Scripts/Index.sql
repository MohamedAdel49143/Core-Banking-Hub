--Performance Tuning: Clustered & Non-Clustered Covering Indexes with Partition Alignment
CREATE DATABASE Banking_DWH;
GO
USE Banking_DWH;
GO

-- Step 1: Create an Aligned Clustered Index directly mapped to the partition scheme
CREATE CLUSTERED INDEX IX_Fact_Transactions_Partitioned 
ON Fact_Transactions (TransactionDate, CustomerKey)
ON PS_TransactionDate(TransactionDate);
GO

-- Step 2: Flush the Cache to force a cold buffer pool read (Ensuring clean performance benchmarking)
CHECKPOINT;
DBCC DROPCLEANBUFFERS;
GO

-- Step 3: Execute target analytical query to test Clustered Index Scan & Partition Elimination
SELECT CustomerKey, SUM(Amount) 
FROM Fact_Transactions 
WHERE TransactionDate BETWEEN '2024-01-01' AND '2024-12-31'
GROUP BY CustomerKey;
GO

-- Step 4: Create an Aligned Non-Clustered Covering Index to fully satisfy the query architecture
CREATE NONCLUSTERED INDEX IX_Fact_Transactions_Covering
ON Fact_Transactions (TransactionDate, CustomerKey)
INCLUDE (Amount) -- Including the aggregate payload to eliminate the need for Key/RID Lookups
ON PS_TransactionDate(TransactionDate); -- Ensuring Index Alignment with the physical partition scheme
GO

-- Step 5: Clear Data Cache again to compare performance fairly under the same hardware conditions
CHECKPOINT;
DBCC DROPCLEANBUFFERS;
GO

-- Step 6: Execute target query to verify optimized Index Seek/Scan within the targeted partition boundaries
SELECT CustomerKey, SUM(Amount) 
FROM Fact_Transactions 
WHERE TransactionDate >= '2024-01-01' AND TransactionDate < '2024-12-31'
GROUP BY CustomerKey
OPTION (MAXDOP 1); -- Restricting execution to a single thread to accurately measure sequential partition metrics

